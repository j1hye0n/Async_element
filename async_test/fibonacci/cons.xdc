# ================================================
# async constraint
# ================================================
create_clock -period 2.000 -name clk_R0 [get_pins u_R0/click_inferred_i_1/O]
create_generated_clock -name clk_RF0 -source [get_pins u_RF0/click_inferred_i_1/O] -edges {1 2 3} -edge_shift {2.000 2.000 2.000} -combinational -add -master_clock [get_clocks clk_R0] [get_pins u_RF0/click_inferred_i_1/O]
create_generated_clock -name clk_RF1 -source [get_pins u_RF0/click_inferred_i_1/O] -edges {1 2 3} -edge_shift {2.000 2.000 2.000} -combinational -add -master_clock [get_clocks clk_RF0] [get_pins u_RF1/click_inferred_i_1/O]

