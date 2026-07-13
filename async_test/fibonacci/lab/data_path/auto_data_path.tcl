# ================================================================
# auto_data_path.tcl
# 기능: report_data_paths.tcl 결과를 기반으로 XDC 딜레이를 자동 업데이트하고,
#       에러가 없어질 때까지 (Slack >= 0) 빌드를 반복.
# ================================================================

set MAX_ITER 5      ;# 무한 루프 방지를 위한 최대 반복 횟수
set MARGIN   0.05   ;# 라우팅 변동성 대비 여유 마진 (ns)
set XDC_FILE "auto_generated.xdc"

for {set iter 1} {$iter <= $MAX_ITER} {incr iter} {
    puts "\n================================================================="
    puts " Optimization Iteration $iter / $MAX_ITER"
    puts "================================================================="

    # 1. 데이터 패스 분석 스크립트 실행 (summary 변수 갱신)
    # (이미 impl_1이 열려 있다고 가정)
    source report_data_paths.tcl

    # 2. 결과(summary) 분석 및 업데이트할 딜레이 수집
    set nng 0
    array set new_delays {}

    foreach item $summary {
        set pid  [lindex $item 0]
        set maxd [lindex $item 1]
        set actd [lindex $item 2]

        # Actual Delay가 Max Delay보다 크면 (Violation 발생)
        if {$actd ne "N/A" && $actd > $maxd} {
            incr nng
            # 실제 딜레이에 약간의 마진을 더해서 새로운 MaxDelay 계산
            set updated_d [expr {$actd + $MARGIN}]
            set new_delays($pid) [format "%.3f" $updated_d]
        }
    }

    # 3. Violation이 없으면 루프 종료
    if {$nng == 0} {
        puts "\n 모든 데이터 패스가 타이밍을 만족합니다! 최적화 완료."
        break
    }

    puts "\n ${nng}개의 Violation 발견. XDC 파일 업데이트를 진행합니다..."

    # 4. XDC 파일 읽기 및 수정
    if {![file exists $XDC_FILE]} {
        error "$XDC_FILE not found!"
    }
    set fp [open $XDC_FILE r]
    set lines [split [read $fp] "\n"]
    close $fp

    set fp [open $XDC_FILE w]
    foreach line $lines {
        # "set D_08  1.2" 형태의 라인 찾기
        if {[regexp {^set\s+(D_[0-9A-Za-z_]+)\s+([0-9\.]+)} $line -> var_name old_val]} {
            set pid [string range $var_name 2 end] ;# D_08에서 08 추출
            
            # 업데이트 목록에 있는 PID라면 값 교체
            if {[info exists new_delays($pid)]} {
                set new_val $new_delays($pid)
                set line "set $var_name  $new_val"
                puts "   -> $var_name 변경: $old_val ns => $new_val ns"
            }
        }
        puts $fp $line
    }
    close $fp

    puts "\n XDC 업데이트 완료. Synthesis & Implementation 재실행 중..."

    # 5. 기존 디자인 닫기 및 Run 재실행
    close_design -quiet
    reset_run synth_1
    
    # -jobs 8 은 PC 환경(CPU 코어 수)에 맞게 조절하세요.
    launch_runs impl_1 -jobs 8
    
    # [수정된 부분] catch를 사용하여 에러가 발생해도 스크립트가 튕기지 않도록 방어
    if {[catch {wait_on_run impl_1} err_msg]} {
        puts "\n WARNING: Implementation 중 일부 에러가 보고되었으나, 스크립트를 계속 진행합니다."
        puts "   (상세: $err_msg)"
    }

    # 6. 새로 완료된 Implementation 열기
    puts "\n Implementation 완료. 디자인 다시 여는 중..."
    open_run impl_1
}

if {$iter > $MAX_ITER} {
    puts "\n 최대 반복 횟수($MAX_ITER)에 도달했습니다. 라우팅 병목이 심하여 타이밍이 수렴하지 않고 있을 수 있습니다."
}
