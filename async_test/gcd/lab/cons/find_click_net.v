set project_name 	"project_1"
set fpga_part		"xc7a100tftg256-2"
set top_module		"gcd"

# === Automatic parsing RTL === #
set modules [glob -nocomplain *.v]

if {[llength $modules] == 0} {
	puts "Can't found the RTL design"
	exit 1
}

# === Open vivado === #
if {[file exists ./${project_name}/${project_name}.xpr]} {
	open_project ./${project_name}/${project_name}.xpr
	puts "Open the prev project file"
} else {
	puts "Fail to open project"
}

add_files -fileset [get_filesets sources_1] $modules
update_compile_order -fileset sources_1

puts "synthesis design"
synth_design -top $top_module -part $fpga_part

# click_topology에서 정의한 net 패턴 그대로 활용
set click_nets {
    mux_click_req       {u_MX0/click_req$}
    mux_click_ack       {u_MX0/click_ack$}
    r_click             {u_R0/click$}
    demux0_click_req    {u_DX0/click_req$}
    demux0_click_ack    {u_DX0/click_ack$}
    demux1_click_req    {u_DX1/click_req$}
    demux1_click_ack    {u_DX1/click_ack$}
    fork0_click         {u_RF0/click$}
    fork1_click         {u_RF1/click$}
    merge_click         {u_MER0/click$}
    rf0_click           {u_RF0/click$}
    rf1_click           {u_RF1/click$}
}

array set click_map $click_nets

foreach {name pattern} [array get click_map] {
    # 1. net 존재 확인
    set net [get_nets -quiet -hier -regexp $pattern]
    
    if {$net eq ""} {
        puts "\[NOT FOUND\] $name : $pattern"
        continue
    }

    # 2. C핀 연결 FF 확인
    set c_pins [get_pins -quiet -of_objects $net \
                -filter {REF_PIN_NAME == C}]

    if {$c_pins eq ""} {
        puts "\[NO FF\]    $name : net exists but no FF C-pin connected"
        continue
    }

    # 3. FF 정보 출력
    set cells [get_cells -of_objects $c_pins]
    puts "\[OK\]       $name"
    foreach c $cells {
        set q_pins [get_pins -of_objects $c -filter {REF_PIN_NAME == Q}]
        set d_pins [get_pins -of_objects $c -filter {REF_PIN_NAME == D}]
        puts "             FF   : [get_property NAME $c]"
        puts "             Q    : [get_property NAME $q_pins]"
        puts "             D    : [get_property NAME $d_pins]"
    }
    puts ""
}
