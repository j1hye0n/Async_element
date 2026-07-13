# auto_constraint_gen.tcl
# open_run synth_1 상태에서 실행
# cd [get_property DIRECTORY [current_project]]
# source auto_constraint_gen.tcl

# ================================================================
# 이전 실행 잔류 변수 완전 초기화 (재실행시 누적 방지)
# ================================================================
foreach _v {click_map pid_order_out} {
    catch {unset $_v}
    catch {array unset $_v}
}
catch {array unset pid_decls}
catch {array unset pid_delay}
catch {array unset pid_constraints}
catch {array unset pid_pass_cnt}

source click_topology.tcl
array set click_map $click_nets

set_param tcl.collectionResultDisplayLimit 0

# ================================================================
# 유틸: click net -> data register prefix 목록
# phase_in / phase_out 계열은 control path이므로 제외
# ================================================================
proc get_prefixes_from_click {net_pattern} {
    set net [get_nets -quiet -hier -regexp $net_pattern]
    if {$net eq ""} { return {} }
    set clk_pins [get_pins -quiet -of_objects $net -filter {REF_PIN_NAME == C}]
    if {$clk_pins eq ""} { return {} }
    set cells [get_cells -of_objects $clk_pins]

    set raw {}
    foreach c $cells {
        set nm [get_property NAME $c]
        if {[regexp {^(.*_reg)\[\d+\]_[CP]$} $nm -> base]} {
            set pre $base
        } elseif {[regexp {^(.*)\[\d+\]$} $nm -> base]} {
            set pre $base
        } else {
            set pre $nm
        }
        if {[lsearch $raw $pre] < 0} { lappend raw $pre }
    }

    set result {}
    foreach p $raw {
        if {[regexp {phase_in|phase_out} $p]} { continue }
        lappend result $p
    }
    return $result
}

# ================================================================
# 유틸: demux click_req net -> phase_out 포함한 prefix 목록
# demux는 click_req가 phase_out0/1을 구동하므로 phase_out도 포함
# phase_in 만 제외
# ================================================================
proc get_prefixes_from_demux_click {net_pattern} {
    set net [get_nets -quiet -hier -regexp $net_pattern]
    if {$net eq ""} { return {} }
    set clk_pins [get_pins -quiet -of_objects $net -filter {REF_PIN_NAME == C}]
    if {$clk_pins eq ""} { return {} }
    set cells [get_cells -of_objects $clk_pins]

    set raw {}
    foreach c $cells {
        set nm [get_property NAME $c]
        if {[regexp {^(.*_reg)\[\d+\]_[CP]$} $nm -> base]} {
            set pre $base
        } elseif {[regexp {^(.*)\[\d+\]$} $nm -> base]} {
            set pre $base
        } else {
            set pre $nm
        }
        if {[lsearch $raw $pre] < 0} { lappend raw $pre }
    }

    set result {}
    foreach p $raw {
        if {[regexp {phase_in\b} $p]} { continue }
        lappend result $p
    }
    return $result
}

# ================================================================
# 유틸: filter로 prefix 선택
# ================================================================
proc filter_prefixes {prefixes filter} {
    if {$filter eq ""} { return $prefixes }
    if {[regexp {^([a-zA-Z_]+)\[[\d:]+\]$} $filter -> kw]} {
        set result {}
        foreach p $prefixes {
            if {[string match "*${kw}*" $p]} { lappend result $p }
        }
        return $result
    }
    set result {}
    foreach p $prefixes {
        if {[string match "*${filter}*" $p]} { lappend result $p }
    }
    return $result
}

# ================================================================
# 유틸: prefix -> regexp 패턴
# ================================================================
proc prefix_to_regexp {prefix pin_suffix} {
    set escaped [string map [list {[} {\[} {]} {\]}] $prefix]
    return "${escaped}.*?/${pin_suffix}\$"
}

# ================================================================
# 유틸: prefix 마지막 단어에서 짧은 태그 생성
# ================================================================
proc short_tag {prefix} {
    regexp {([^/]+)$} $prefix -> tail
    regsub {_reg$}              $tail "" tail
    regsub {^rf_}               $tail "" tail
    regsub {^r_}                $tail "" tail
    regsub {^rj_out_}           $tail "" tail
    regsub {^reg_crypt_key_crypt} $tail "KEY" tail
    set tail [string toupper $tail]
    regsub {^WH_}  $tail "" tail
    regsub {^IF_}  $tail "" tail
    regsub {^KS_}  $tail "" tail
    regsub {^RF_}  $tail "" tail
    regsub {^WH_}  $tail "" tail
    return $tail
}

# ================================================================
# 유틸: pass net 핀 추출
# ================================================================
proc get_pass_pins {pass_hint} {
    if {![string match "net:*" $pass_hint]} { return {} }
    set net_pat [string range $pass_hint 4 end]
    set nets [get_nets -quiet -hier -regexp "${net_pat}.*"]
    if {$nets eq ""} { return {} }
    return [get_pins -quiet -of_objects $nets -filter {DIRECTION == IN}]
}

# ================================================================
# 유틸: pid 내 중복 varname 체크
# ================================================================
proc decl_exists {pid_decls_ref vname} {
    upvar $pid_decls_ref decls
    foreach d $decls {
        if {[lindex $d 0] eq $vname} { return 1 }
    }
    return 0
}

# ================================================================
# XDC 생성
# ================================================================
set fp [open "auto_generated.xdc" w]
puts $fp "# Auto-generated async constraints"
puts $fp "# Generated: [clock format [clock seconds]]"
puts $fp "# Source:    click_topology.tcl"
puts $fp ""
puts $fp "###############################################################"
puts $fp "# Async Click-Element Constraints"
puts $fp "###############################################################"
puts $fp ""

# pid별 데이터 수집
# pid_decls(pid)       : { {varname pat role} ... }  role = Start|End
# pid_delay(pid)       : {dvar val}
# pid_constraints(pid) : {cline ...}
# pid_pass_cnt(pid)    : N (pass through 핀 수)
array set pid_decls       {}
array set pid_delay       {}
array set pid_constraints {}
array set pid_pass_cnt    {}
set pid_order_out {}

foreach path $path_defs {
    set pid       [lindex $path 0]
    set start_def [lindex $path 1]
    set end_def   [lindex $path 2]
    set delay     [lindex $path 3]
    set pass_hint [lindex $path 4]
    set PID [string toupper $pid]

    if {[lsearch $pid_order_out $pid] < 0} { lappend pid_order_out $pid }
    if {![info exists pid_decls($pid)]}       { set pid_decls($pid)       {} }
    if {![info exists pid_constraints($pid)]} { set pid_constraints($pid) {} }

    # ---- delay 변수 (한번만) ----
    set dvar "D_${PID}"
    if {![info exists pid_delay($pid)]} {
        set pid_delay($pid) [list $dvar $delay]
    }

    # ---- START 핀 ----
    set start_vars {}

    if {[string match "ext:*" $start_def]} {
        set pat   [string range $start_def 4 end]
        set vname "START_${PID}"
        if {![decl_exists pid_decls($pid) $vname]} {
            lappend pid_decls($pid) [list $vname $pat "Start"]
        }
        lappend start_vars $vname

    } else {
        set s_key $start_def; set s_flt ""
        regexp {^([^:]+):(.+)$} $start_def -> s_key s_flt
        set net_pat $click_map($s_key)

        # demux click_req가 start인 경우는 현재 topology에 없으므로 일반 처리
        set prefixes [filter_prefixes [get_prefixes_from_click $net_pat] $s_flt]

        foreach pre $prefixes {
            set pat [prefix_to_regexp $pre "Q"]
            if {[llength $prefixes] == 1} {
                set vname "START_${PID}"
            } else {
                set tag [short_tag $pre]
                set vname "START_${PID}_${tag}"
            }
            set vname [string map {- _} $vname]
            if {![decl_exists pid_decls($pid) $vname]} {
                lappend pid_decls($pid) [list $vname $pat "Start"]
            }
            lappend start_vars $vname
        }
    }

    # ---- END 핀 ----
    set end_vars {}
    set e_key $end_def; set e_flt ""
    regexp {^([^:]+):(.+)$} $end_def -> e_key e_flt
    set e_net_pat $click_map($e_key)

    # demux click_req가 end인 경우 → phase_out0/1 포함 버전 사용
    if {[regexp {click_req\$} $e_net_pat]} {
        set e_prefixes [filter_prefixes [get_prefixes_from_demux_click $e_net_pat] $e_flt]
    } else {
        set e_prefixes [filter_prefixes [get_prefixes_from_click $e_net_pat] $e_flt]
    }

    foreach pre $e_prefixes {
        set pat [prefix_to_regexp $pre "D"]
        if {[llength $e_prefixes] == 1} {
            set vname "END_${PID}"
        } else {
            set tag [short_tag $pre]
            set vname "END_${PID}_${tag}"
        }
        set vname [string map {- _} $vname]
        if {![decl_exists pid_decls($pid) $vname]} {
            lappend pid_decls($pid) [list $vname $pat "End"]
        }
        lappend end_vars $vname
    }

    # ---- pass 핀 ----
    set pass_pins {}
    if {$pass_hint ne "" && [string match "net:*" $pass_hint]} {
        set pass_pins [get_pass_pins $pass_hint]
    }
    set pid_pass_cnt($pid) [llength $pass_pins]

    # ---- constraints ----
    foreach sv $start_vars {
        foreach ev $end_vars {
            if {[llength $pass_pins] > 0} {
                set pp "\[get_pins {[join $pass_pins " "]}\]"
                lappend pid_constraints($pid) \
                    "set_false_path -hold -from \[get_pins -hier -regexp \$${sv}\] -through ${pp} -to \[get_pins -hier -regexp \$${ev}\]"
                lappend pid_constraints($pid) \
                    "set_max_delay \$${dvar} -from \[get_pins -hier -regexp \$${sv}\] -through ${pp} -to \[get_pins -hier -regexp \$${ev}\]"
            } else {
                lappend pid_constraints($pid) \
                    "set_false_path -hold -from \[get_pins -hier -regexp \$${sv}\] -to \[get_pins -hier -regexp \$${ev}\]"
                lappend pid_constraints($pid) \
                    "set_max_delay \$${dvar} -from \[get_pins -hier -regexp \$${sv}\] -to \[get_pins -hier -regexp \$${ev}\]"
            }
        }
    }
}

# ================================================================
# Pass 2: 최대 변수명 길이 계산
# ================================================================
set max_vlen 0
foreach pid $pid_order_out {
    if {![info exists pid_decls($pid)]} { continue }
    foreach d $pid_decls($pid) {
        set l [string length [lindex $d 0]]
        if {$l > $max_vlen} { set max_vlen $l }
    }
}
set max_vlen [expr {$max_vlen + 2}]

# ================================================================
# Pass 2: 출력
# ================================================================
foreach pid $pid_order_out {
    set PID [string toupper $pid]
    set dval [lindex $pid_delay($pid) 1]
    set dvar [lindex $pid_delay($pid) 0]

    # pin 수 계산
    set n_start 0
    set n_end   0
    if {[info exists pid_decls($pid)]} {
        foreach d $pid_decls($pid) {
            set cnt [llength [get_pins -quiet -hier -regexp [lindex $d 1]]]
            if {[lindex $d 2] eq "Start"} { set n_start [expr {$n_start + $cnt}] } \
            else                          { set n_end   [expr {$n_end   + $cnt}] }
        }
    }

    puts $fp "# ---------------------------------------------------------------"
    puts $fp "# Path ${PID}  |  MaxDelay: ${dval} ns  |  Start: ${n_start} pins  |  End: ${n_end} pins"
    puts $fp "# ---------------------------------------------------------------"

    if {[info exists pid_decls($pid)]} {
        foreach d $pid_decls($pid) {
            if {[lindex $d 2] ne "Start"} { continue }
            puts $fp [format "set %-${max_vlen}s {%s}" [lindex $d 0] [lindex $d 1]]
        }
        foreach d $pid_decls($pid) {
            if {[lindex $d 2] ne "End"} { continue }
            puts $fp [format "set %-${max_vlen}s {%s}" [lindex $d 0] [lindex $d 1]]
        }
    }
    puts $fp [format "set %-${max_vlen}s %s" $dvar $dval]
    puts $fp ""

    if {[info exists pid_pass_cnt($pid)] && $pid_pass_cnt($pid) > 0} {
        puts $fp "# PASS: through $pid_pass_cnt($pid) pins"
    }

    if {[info exists pid_constraints($pid)]} {
        foreach line $pid_constraints($pid) { puts $fp $line }
    } else {
        puts $fp "# WARNING: no constraints generated for path $PID"
    }
    puts $fp ""
}

close $fp
puts "========================================="
puts "Done: auto_generated.xdc 생성 완료"
puts "========================================="
