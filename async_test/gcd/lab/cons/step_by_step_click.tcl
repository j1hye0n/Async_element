source click_topology.tcl
array set click_map $click_nets

foreach {name pattern} [array get click_map] {
    set net [get_nets -quiet -hier -regexp $pattern]
    if {$net eq ""} {
        puts "NOT FOUND $name : $pattern"
    } else {
        puts "OK        $name : [get_property NAME $net]"
    }
}
puts "step1 : pass"
# click_topology의 패턴 예시
# {wh_rf_click  {aes_core/u_WHILE/rf_WH_click$}}
#

# get_prefixes_from_click 함수 직접 테스트
source auto_constraint_gen.tcl

foreach {name pattern} [array get click_map] {
    set prefixes [get_prefixes_from_click $pattern]
    if {[llength $prefixes] == 0} {
        puts "NO PREFIX $name"
    } else {
        puts "OK $name"
        foreach p $prefixes { puts "     $p" }
    }
}
puts "step3 : prefix pass"
# path_defs에서 첫번째 항목만 꺼내서 테스트
set test_path [lindex $path_defs 0]
set pid       [lindex $test_path 0]
set start_def [lindex $test_path 1]
set end_def   [lindex $test_path 2]

puts "pid      : $pid"
puts "start    : $start_def"
puts "end      : $end_def"

# start click의 FF 확인
set s_key $start_def
regexp {^([^:]+):(.+)$} $start_def -> s_key s_filter

puts "\nstart click net: $click_map($s_key)"
set prefixes [get_prefixes_from_click $click_map($s_key)]
puts "prefixes found : $prefixes"
puts "step4 : path_defs pass"
