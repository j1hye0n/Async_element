# report_data_paths.tcl
# open_run impl_1 상태에서 실행:
#   cd [get_property DIRECTORY [current_project]]
#   source report_data_paths.tcl
set_param tcl.collectionResultDisplayLimit 0
set XDC_FILE "auto_generated.xdc"
if {![file exists $XDC_FILE]} {
    error "auto_generated.xdc not found. Run auto_constraint_gen.tcl first."
}

# ================================================================
# Step 1: XDC에서 set 라인만 추출 → 전역 변수로 설정
# ================================================================
set fh [open $XDC_FILE r]
set xdc_lines [split [read $fh] "\n"]
close $fh

foreach line $xdc_lines {
    set t [string trim $line]
    # "set VARNAME  {value}" 또는 "set VARNAME  value" 형태만
    if {[regexp {^set\s+(\S+)\s+\{(.*?)\}\s*$} $t -> vname vval]} {
    set ::$vname $vval
    } elseif {[regexp {^set\s+(\S+)\s+(\S+)\s*$} $t -> vname vval]} {
        set ::$vname $vval
    }
}

# ================================================================
# Step 2: 변수명 분류 → pid별 그룹핑
# ================================================================
array set path_starts  {}
array set path_ends    {}
array set path_delay   {}
array set path_through {}
set pid_order {}

proc extract_pid {varname} {
    if {[regexp {^(?:START|END|D)_([0-9]+[A-Za-z]*)(?:_.*)?$} $varname -> pid]} {
        return [string toupper $pid]
    }
    return ""
}

foreach line $xdc_lines {
    set t [string trim $line]
    if {![regexp {^set\s+(\S+)\s+} $t -> varname]} { continue }
    set pid [extract_pid $varname]
    if {$pid eq ""} { continue }
    if {[lsearch $pid_order $pid] < 0} { lappend pid_order $pid }
    if      {[regexp {^START_} $varname]} { lappend path_starts($pid) $varname } \
    elseif  {[regexp {^END_}   $varname]} { lappend path_ends($pid)   $varname } \
    elseif  {[regexp {^D_}     $varname]} { set path_delay($pid) $varname }
}

# through 핀 추출
set cur_pid ""
foreach line $xdc_lines {
    set t [string trim $line]
    if {[regexp {^#\s*-+\s*Path\s+(\S+)} $t -> p]} {
        set cur_pid [string toupper $p]
        continue
    }
    if {$cur_pid ne "" && [string first "-through" $t] >= 0} {
        if {![info exists path_through($cur_pid)]} {
            set ob [string first "\{" $t]
            set cb [string last  "\}" $t]
            if {$ob >= 0 && $cb > $ob} {
                set content [string range $t [expr {$ob+1}] [expr {$cb-1}]]
                set pins {}
                foreach tok [split $content " "] {
                    set tok [string trim $tok]
                    if {$tok ne ""} { lappend pins $tok }
                }
                set path_through($cur_pid) $pins
            }
        }
    }
}

puts "\nParsed [llength $pid_order] paths: $pid_order\n"

# ================================================================
# Step 3: 각 path report_timing 실행
# ================================================================
proc run_report {pid start_vars end_vars pass_pins dvar} {
    set fp_list {}
    foreach sv $start_vars {
        if {![info exists ::$sv]} { puts "  WARNING: \$$sv not found"; continue }
        set pins [get_pins -quiet -hier -regexp [set ::$sv]]
        if {[llength $pins] > 0} { lappend fp_list {*}$pins }
    }
    set tp_list {}
    foreach ev $end_vars {
        if {![info exists ::$ev]} { puts "  WARNING: \$$ev not found"; continue }
        set pins [get_pins -quiet -hier -regexp [set ::$ev]]
        if {[llength $pins] > 0} { lappend tp_list {*}$pins }
    }
    if {![info exists ::$dvar]} {
        puts "  Path $pid: \$$dvar not found"
        return [list $pid "N/A" "N/A"]
    }
    set max_req [set ::$dvar]

    if {[llength $fp_list] == 0 || [llength $tp_list] == 0} {
        puts "  Path $pid: pins not found (from=[llength $fp_list] to=[llength $tp_list])"
        return [list $pid $max_req "N/A"]
    }

    if {[llength $pass_pins] > 0} {
        set thrp [get_pins -quiet $pass_pins]
        if {[llength $thrp] > 0} {
            set rpt [report_timing -from $fp_list -through $thrp -to $tp_list \
                -delay_type max -max_paths 1 -nworst 1 -return_string -quiet]
        } else {
            set rpt [report_timing -from $fp_list -to $tp_list \
                -delay_type max -max_paths 1 -nworst 1 -return_string -quiet]
        }
    } else {
        set rpt [report_timing -from $fp_list -to $tp_list \
            -delay_type max -max_paths 1 -nworst 1 -return_string -quiet]
    }

    set actual "N/A"
    foreach tl [split $rpt "\n"] {
        if {[string first "Data Path Delay:" $tl] >= 0} {
            if {[regexp {([0-9]+\.[0-9]+)ns} $tl -> d]} { set actual $d }
            break
        }
    }
    return [list $pid $max_req $actual]
}

set summary {}
foreach pid $pid_order {
    set svars {}; set evars {}; set dvar ""; set ppass {}
    if {[info exists path_starts($pid)]}  { set svars $path_starts($pid) }
    if {[info exists path_ends($pid)]}    { set evars $path_ends($pid) }
    if {[info exists path_delay($pid)]}   { set dvar  $path_delay($pid) }
    if {[info exists path_through($pid)]} { set ppass $path_through($pid) }
    if {$dvar eq "" || ![llength $svars] || ![llength $evars]} {
        puts "  Path $pid: incomplete, skip"; continue
    }
    lappend summary [run_report $pid $svars $evars $ppass $dvar]
}

# ================================================================
# Step 4: 결과 테이블
# ================================================================
puts ""
puts [string repeat "=" 65]
puts [format "  %-8s  %14s  %14s  %s" "Path" "MaxDelay(ns)" "Actual(ns)" "Pass?"]
puts [string repeat "-" 65]
set nok 0; set nng 0
foreach item $summary {
    set pid  [lindex $item 0]
    set maxd [lindex $item 1]
    set actd [lindex $item 2]
    if      {$actd eq "N/A"}   { set mk "-" } \
    elseif  {$actd > $maxd}    { set mk "X  <-- VIOLATION"; incr nng } \
    else                        { set mk "OK"; incr nok }
    puts [format "  %-8s  %14s  %14s  %s" $pid $maxd $actd $mk]
}
puts [string repeat "=" 65]
puts "  PASS: $nok    FAIL: $nng"
puts [string repeat "=" 65]
puts ""
