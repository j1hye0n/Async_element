create_clock -name clk -period 10.000 [get_ports clk]

set_input_delay -clock  clk 1.000   [get_ports rst]
set_input_delay -clock  clk 1.000   [get_ports go]
set_input_delay -clock  clk 1.000   [get_ports in1[*]]

set_output_delay -clock clk 1.000   [get_ports out[*]]

# setup
set_multicycle_path 2 -setup -from [get_cells d1/rout/rnout_reg[*]] -to [get_ports out[*]]
# hold
set_multicycle_path 1 -setup -from [get_cells d1/rout/rnout_reg[*]] -to [get_ports out[*]]