# ================================================================
# get_dp_set_cp.tcl
# 기능: XDC의 DP 정보를 읽고, LUT를 기준으로 CP 핀을 정확히 역/순추적하여 저장
# ================================================================

set XDC_FILE    "../data_path/auto_generated.xdc"
set OUT_FILE    "reroute_header.tcl"
set_param tcl.collectionResultDisplayLimit 0

puts "\n[string repeat "=" 65]"
puts " DP/CP Variable Generation Started"
puts [string repeat "=" 65]

# ----------------------------------------------------------------
# 1. auto_generated.xdc 읽기 및 DP 핀 수집
# ----------------------------------------------------------------
if {![file exists $XDC_FILE]} { error "$XDC_FILE 파일이 없습니다!" }
set fh [open $XDC_FILE r]
set xdc_lines [split [read $fh] "\n"]
close $fh

array set dp_lines {}
array set dp_delays {}
set pid_order {}

proc extract_pid {varname} {
    if {[regexp {^(?:START|END|D)_([0-9]+[A-Za-z]*)(?:_.*)?$} $varname -> pid]} {
        return [string toupper $pid]
    }
    return ""
}

foreach line $xdc_lines {
    set t [string trim $line]
    # START_xx, END_xx 읽기 -> DP_ 접두사 붙여서 저장
    if {[regexp {^set\s+(START_[^\s]+|END_[^\s]+)\s+\{(.*?)\}} $t -> var val]} {
        set pid [extract_pid $var]
        lappend dp_lines($pid) "set DP_$var {$val}"
    # D_xx (Delay) 읽기
    } elseif {[regexp {^set\s+D_([0-9A-Za-z_]+)\s+([0-9.]+)} $t -> pid val]} {
        set dp_delays($pid) $val
        if {[lsearch $pid_order $pid] < 0} { lappend pid_order $pid }
    }
}

# ----------------------------------------------------------------
# 유틸: PID에 맞는 LUT 이름 반환 (2와 3의 공유 구조 포함)
# ----------------------------------------------------------------
proc get_lut_pattern {pid} {
    if {$pid eq "02" || $pid eq "03"} { return "lut_cp02_03" }
    # 10R, 10K 등에서 숫자만 추출하여 LUT 매칭 (예: 10R -> lut_cp10)
    if {[regexp {^([0-9]+)} $pid -> num]} { return "lut_cp${num}" }
    return ""
}

# ----------------------------------------------------------------
# 2. 출력 파일 작성 (DP 정보 + CP 역/순방향 추적)
# ----------------------------------------------------------------
set fp [open $OUT_FILE w]
puts $fp "# ================================================================"
puts $fp "# reroute_header.tcl (Auto-generated)"
puts $fp "# ================================================================\n"

foreach pid $pid_order {
    puts $fp "# ----------------------------------------------------------------"
    puts $fp "# Path $pid"
    puts $fp "# ----------------------------------------------------------------"

    # [1] DP 핀 & 딜레이 정보 그대로 쓰기
    if {[info exists dp_lines($pid)]} {
        foreach d_line $dp_lines($pid) { puts $fp $d_line }
    }
    if {[info exists dp_delays($pid)]} {
        puts $fp "set DP_D_$pid $dp_delays($pid)\n"
    }

    # [2] Path 11 예외 처리
    if {[string match "11*" $pid]} {
        puts $fp "# INFO: Path 11은 Control Path 제약을 생략합니다.\n"
        continue
    }

    # [3] CP 딜레이 계산 (DP * 1.05)
    if {[info exists dp_delays($pid)]} {
        set cp_d [format "%.3f" [expr {$dp_delays($pid) * 1.05}]]
        puts $fp "set CP_D${pid} $cp_d"
    }

    # [4] CP Start, Pass, End 추적
    set lut_pat [get_lut_pattern $pid]
    set cp_start ""
    set cp_pass ""
    set cp_end ""

    if {$lut_pat ne ""} {
        # --- CP PASS (LUT I0) ---
        set pass_pins [get_pins -quiet -hier -regexp ".*${lut_pat}/I0$"]
        set cp_pass [lindex $pass_pins 0]

        # --- CP START (Backward from I0) ---
        if {$cp_pass ne ""} {
            set net_in [get_nets -quiet -of_objects $cp_pass]
            if {$net_in ne ""} {
                set drv [get_pins -quiet -leaf -of_objects $net_in -filter {DIRECTION == OUT}]
                set cp_start [lindex $drv 0]
            }
        }

        # --- CP END (Forward from O) ---
        set o_pins [get_pins -quiet -hier -regexp ".*${lut_pat}/O$"]
        set o_pin [lindex $o_pins 0]
        if {$o_pin ne ""} {
            set net_out [get_nets -quiet -of_objects $o_pin]
            if {$net_out ne ""} {
                set dests [get_pins -quiet -leaf -of_objects $net_out -filter {DIRECTION == IN}]
                
                set valid_dests {}
                foreach d $dests {
                    # 공통 룰: /D 또는 /D$ 로 끝나는 핀(데이터 핀)은 무조건 제외!
                    if {[regexp {/D$} $d]} { continue }
                    
                    # Path 2 & 3 전용 필터링 룰
                    if {$pid eq "02" && ![string match "*u_WH_r*" $d]} { continue }
                    if {$pid eq "03" && ![string match "*u_WH_dx*" $d]} { continue }
                    
                    lappend valid_dests $d
                }
                # 필터링을 통과한 진짜 End Point 1개 채택
                set cp_end [lindex $valid_dests 0]
            }
        }
    }

    # 변수명이 예쁘게 정렬되도록 포맷팅
    puts $fp [format "set %-15s {%s}" "CP_START${pid}" $cp_start]
    puts $fp [format "set %-15s {%s}" "CP_PASS${pid}"  $cp_pass]
    puts $fp [format "set %-15s {%s}" "CP_END${pid}"   $cp_end]
    puts $fp ""
}

close $fp
puts "================================================================="
puts " Done! $OUT_FILE 생성 완료"
puts "================================================================="
