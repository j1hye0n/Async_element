# ============================================================
# = set parameter
# ============================================================
set var(1) 0.1

# ============================================================
# = create_clock
# ============================================================
# = 0. Root clock (start of handshake chain)
create_clock -name clk_dx0 -period 20.0 \
	[get_pins -hierarchical -filter {NAME =~ *u_DX0/phase_a_i_*/O}] 
	#-waveform {2.4 7.4} \

# = 1. MX0 (from DX0) 
create_generated_clock -name clk_mx0 \
	-source [get_pins -hierarchical -filter {NAME}] \
	[get_pins -hierarchical -filter {NAME =~ *u_MX0/click_req_inferred_*/O}]
	#-edges {1 3 5} \
	#-edges {var(1) var(1) var(1) }\
# = 2. RF0
create_generated_clock -name clk_rf0 \
	-source [get_pins -hierarchical -filter {NAME =~ *u_MX0/click_req_inferred_*/O}] \
	[get_pins -hierarchical -filter {NAME =~ *u_RF0/click_inferred_*/O}]
	#-edges {1 3 5} \
	#-edges {var(1) var(1) var(1) }\
# = 3. F0 
create_generated_clock -name clk_f0 \
	-source [get_pins -hierarchical -filter {NAME =~ *u_MX0/click_req_inferred_*/O}] \
	[get_pins -hierarchical -filter {NAME =~ *u_F0/click_inferred_*/O}]
# = 4. R0 (state holding register)
create_generated_clock -name clk_r0 \
	-source [get_pins -hierarchical -filter {NAME =~ *u_F0/click_inferred_*/O}] \
	[get_pins -hierarchical -filter {NAME =~ *u_R0/click_inferred_*/O}]
# = 5. RF1
create_generated_clock -name clk_rf1 \
	-source [get_pins -hierarchical -filter {NAME =~ *u_R0/click_inferred_*/O}] \
	[get_pins -hierarchical -filter {NAME =~ *u_RF1/click_inferred_*/O}]
# = 6. MERGE
create_generated_clock -name clk_mer0 \
	-source [get_pins -hierarchical -filter {NAME =~ *u_RF1/click_inferred_*/O}] \
	[get_pins -hierarchical -filter {NAME =~ *u_MER0/click_inferred_*/O}]
# = 7. DX1 (loop exit / output stage)
create_generated_clock -name clk_dx1 \
	-source [get_pins -hierarchical -filter {NAME =~ *u_MER0/click_inferred_*/O}] \
	[get_pins -hierarchical -filter {NAME =~ *u_DX1/phase_a_i_*/O}]

# ============================================================
# = groups
# ============================================================
#set_clock_groups -asynchronous \
#    -group [get_pins clk_dx0] \
#    -group [get_pins clk_mx0_req] \
#    -group [get_pins clk_mx0_ack] \
#    -group [get_pins clk_rf0] \
#    -group [get_pins clk_f0] \
#    -group [get_pins clk_r0] \
#    -group [get_pins clk_rf1] \
#    -group [get_pins clk_dx1] \
#    -group [get_pins clk_mer0]

# ============================================================
# = additional things
# ============================================================
#set_min_delay 0.7 \
#	-from [get_pins clk_rf0]\
#	-to [get_pins clk_f0]
#set_max_delay 0.7 \
#	-from [get_pins u_DX0/phase_a_i_1/O] \
#	-to [get_pins u_DX0/phase_a_reg/D]
#set_max_delay 1.3 -from [get_pins u_DX0/phase_a_i_1/O] -to [get_pins u_DX0/phase_a_reg/D]

#set_false_path -hold \
#	-from [get_pins clk_dx0]\
#	-to [get_pins clk_mx0]\
#	-through [get_pins -hierarchical \
#	-filter {NAME =~ *u_MX0/click_req_inferred_*/D}]
