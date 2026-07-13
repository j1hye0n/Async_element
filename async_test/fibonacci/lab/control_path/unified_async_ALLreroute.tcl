# =============================================================================
#  unified_async_ALLreroute.tcl
#  reroute_header.tcl 의 동적 변수를 읽어 자동으로 매핑 및 라우팅 수행
# =============================================================================

# 가장 먼저 헤더 파일을 실행하여 DP/CP 변수들을 Tcl 메모리에 로드합니다.
source reroute_header.tcl

set_param tcl.collectionResultDisplayLimit 0

# ─────────────────────────────────────────────
# [1] 공통 프로시저
# ─────────────────────────────────────────────
proc section {title} {
    puts "\n\n======================================================================="
    puts " $title "
    puts "=======================================================================\n"
}

proc extract_data_delay {rpt} {
    if {[regexp {Data Path Delay:\s+([0-9.]+)ns} $rpt -> d]} { return $d }
    return 0.0
}

proc max_of {a b} {
    expr {$a > $b ? $a : $b}
}

proc apply_min_delay_only {pid start dest lut min_val} {
    puts "  >> Path $pid | set_min_delay [format %.4f $min_val] ns"
    set_min_delay $min_val \
        -from    [get_pins $start] \
        -to      [get_pins $dest]  \
        -through [get_pins $lut] \
        -quiet
}

proc check_min_delay {pid start dest min_val} {
    set rpt [report_timing \
        -from       [get_pins $start] \
        -to         [get_pins $dest]  \
        -delay_type min               \
        -max_paths  1                 \
        -quiet                        \
        -return_string]

    set actual [extract_data_delay $rpt]

    if {[expr {$actual < $min_val}]} {
        puts "  *** WARNING: HOLD VIOLATION on Path $pid"
        puts "      Required >= [format %.4f $min_val] ns  /  Actual = [format %.4f $actual] ns"
    } else {
        puts "  OK: Path $pid | [format %.4f $actual] ns  >=  [format %.4f $min_val] ns"
    }
    return $actual
}

# ─────────────────────────────────────────────
# [2] 동적 변수 로드 및 PID 수집
# ─────────────────────────────────────────────
section "STEP 0 : reroute_header.tcl 변수 로드"

set pid_list {}
# CP_START로 시작하는 모든 변수를 찾아서 PID(01, 02 등)만 추출합니다.
foreach var [info vars CP_START*] {
    if {[regexp {^CP_START([0-9A-Za-z_]+)$} $var -> pid]} {
        # Path 11처럼 핀이 비어있는({}로 할당된) 경우는 리스트에서 제외합니다.
        if {[set ::$var] ne ""} {
            lappend pid_list $pid
        }
    }
}
# 보기 좋게 숫자 순서대로 정렬
set pid_list [lsort -dictionary $pid_list]
puts " -> 제약이 적용될 Control Path PID 목록: $pid_list"

# ─────────────────────────────────────────────
# [3] STEP 1: Data Path 딜레이 자동 측정
# ─────────────────────────────────────────────
section "STEP 1 : Data Path Delay 측정 (Actual Max Delay)"

array set DP_ACTUAL {}

foreach pid $pid_list {
    set max_dp 0.0
    
    # 해당 PID에 속하는 모든 DP_START_* 와 DP_END_* 변수명을 검색합니다. (쌍 경로, 3개 경로 모두 자동 처리)
    set start_vars [info vars DP_START_${pid}*]
    set end_vars   [info vars DP_END_${pid}*]

    foreach sv $start_vars {
        set s_pat [set ::$sv]
        set s_pins [get_pins -quiet -hier -regexp $s_pat]
        if {[llength $s_pins] == 0} continue

        foreach ev $end_vars {
            set e_pat [set ::$ev]
            set e_pins [get_pins -quiet -hier -regexp $e_pat]
            if {[llength $e_pins] == 0} continue

            # N:M 모든 가능한 경로에 대해 리포트를 돌리고 가장 느린(Max) 값을 찾습니다.
            set rpt [report_timing -from $s_pins -to $e_pins -delay_type max -max_paths 1 -quiet -return_string]
            set dly [extract_data_delay $rpt]
            set max_dp [max_of $max_dp $dly]
        }
    }
    set DP_ACTUAL($pid) $max_dp
    puts [format "    Path %-3s : %.4f ns" $pid $max_dp]
}

# ─────────────────────────────────────────────
# [4] STEP 2 : Control Path 일괄 Unroute
# ─────────────────────────────────────────────
section "STEP 2 : Control Path 일괄 Unroute"

set unroute_pins {}
foreach pid $pid_list {
    set dest [set ::CP_END${pid}]
    if {$dest ne ""} {
        lappend unroute_pins $dest
    }
}

if {[llength $unroute_pins] > 0} {
    puts " -> 총 [llength $unroute_pins] 개의 End Point 라우팅 해제 진행..."
    route_design -unroute -pins [get_pins $unroute_pins]
} else {
    puts " -> Unroute 할 핀이 없습니다."
}

# ─────────────────────────────────────────────
# [5] STEP 3: set_min_delay 일괄 적용
# ─────────────────────────────────────────────
section "STEP 3 : set_min_delay 일괄 적용"

foreach pid $pid_list {
    set start   [set ::CP_START${pid}]
    set pass    [set ::CP_PASS${pid}]
    set dest    [set ::CP_END${pid}]
    set min_val [set ::CP_D${pid}]

    if {$start ne "" && $dest ne "" && $pass ne ""} {
        apply_min_delay_only $pid $start $dest $pass $min_val
    } else {
        puts "  >> Path $pid | 변수 누락으로 제약 건너뜀"
    }
}

# ─────────────────────────────────────────────
# [6] STEP 4: route_design
# ─────────────────────────────────────────────
section "STEP 4 : route_design"
route_design

# ─────────────────────────────────────────────
# [7] STEP 5: Hold 검증
# ─────────────────────────────────────────────
section "STEP 5 : Hold 검증"

set actual_cp_delays {}

foreach pid $pid_list {
    set start   [set ::CP_START${pid}]
    set dest    [set ::CP_END${pid}]
    set min_val [set ::CP_D${pid}]

    if {$start ne "" && $dest ne ""} {
        set a [check_min_delay $pid $start $dest $min_val]
        lappend actual_cp_delays [list $pid $DP_ACTUAL($pid) $min_val $a]
    }
}

# ─────────────────────────────────────────────
# [8] 최종 요약
# ─────────────────────────────────────────────
puts "\n\n"
puts "======================================================================================"
puts " FINAL TIMING SUMMARY"
puts "======================================================================================"
puts [format "%-10s  %13s  %13s  %13s  %10s" \
      "Path" "DP Actual(ns)" "CP MinReq(ns)" "CP Actual(ns)" "Status"]
puts "--------------------------------------------------------------------------------------"

set n_ok 0
set n_viol 0

foreach row $actual_cp_delays {
    set pid    [lindex $row 0]
    set dp_dly [lindex $row 1]
    set min_v  [lindex $row 2]
    set actual [lindex $row 3]

    if {[expr {$actual >= $min_v}]} {
        set status "OK"
        incr n_ok
    } else {
        set status "VIOLATION"
        incr n_viol
    }

    puts [format "%-10s  %13.4f  %13.4f  %13.4f  %10s" \
          $pid $dp_dly $min_v $actual $status]
}

puts "======================================================================================"
puts [format "  Total: %d paths  |  OK: %d  |  VIOLATION: %d" \
      [expr {$n_ok + $n_viol}] $n_ok $n_viol]
puts "======================================================================================\n"
