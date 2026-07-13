# Auto-generated async constraints
# Generated: Thu May 07 21:49:33 KST 2026
# Source:    click_topology.tcl

###############################################################
# Async Click-Element Constraints
###############################################################

# ---------------------------------------------------------------
# Path 01  |  MaxDelay: 1.0 ns  |  Start: 3 pins  |  End: 1 pins
# ---------------------------------------------------------------
set START_01_PHASE_A     {u_MX0/phase_a_reg.*?/Q$}
set START_01_PHASE_B     {u_MX0/phase_b_reg.*?/Q$}
set START_01_PHASE_SEL   {u_MX0/phase_sel_reg.*?/Q$}
set END_01               {u_R0/data_sig_reg.*?/D$}
set D_01                 1.0

set_false_path -hold -from [get_pins -hier -regexp $START_01_PHASE_A] -to [get_pins -hier -regexp $END_01]
set_max_delay $D_01 -from [get_pins -hier -regexp $START_01_PHASE_A] -to [get_pins -hier -regexp $END_01]
set_false_path -hold -from [get_pins -hier -regexp $START_01_PHASE_B] -to [get_pins -hier -regexp $END_01]
set_max_delay $D_01 -from [get_pins -hier -regexp $START_01_PHASE_B] -to [get_pins -hier -regexp $END_01]
set_false_path -hold -from [get_pins -hier -regexp $START_01_PHASE_SEL] -to [get_pins -hier -regexp $END_01]
set_max_delay $D_01 -from [get_pins -hier -regexp $START_01_PHASE_SEL] -to [get_pins -hier -regexp $END_01]

# ---------------------------------------------------------------
# Path 02  |  MaxDelay: 1.0 ns  |  Start: 1 pins  |  End: 1 pins
# ---------------------------------------------------------------
set START_02             {u_R0/data_sig_reg.*?/Q$}
set END_02               {u_MX0/phase_c_reg.*?/D$}
set D_02                 1.0

set_false_path -hold -from [get_pins -hier -regexp $START_02] -to [get_pins -hier -regexp $END_02]
set_max_delay $D_02 -from [get_pins -hier -regexp $START_02] -to [get_pins -hier -regexp $END_02]

# ---------------------------------------------------------------
# Path 03  |  MaxDelay: 1.0 ns  |  Start: 3 pins  |  End: 2 pins
# ---------------------------------------------------------------
set START_03_PHASE_A     {u_MX0/phase_a_reg.*?/Q$}
set START_03_PHASE_B     {u_MX0/phase_b_reg.*?/Q$}
set START_03_PHASE_SEL   {u_MX0/phase_sel_reg.*?/Q$}
set END_03_PHASE_B       {u_DX0/phase_b_reg.*?/D$}
set END_03_PHASE_C       {u_DX0/phase_c_reg.*?/D$}
set D_03                 1.0

set_false_path -hold -from [get_pins -hier -regexp $START_03_PHASE_A] -to [get_pins -hier -regexp $END_03_PHASE_B]
set_max_delay $D_03 -from [get_pins -hier -regexp $START_03_PHASE_A] -to [get_pins -hier -regexp $END_03_PHASE_B]
set_false_path -hold -from [get_pins -hier -regexp $START_03_PHASE_A] -to [get_pins -hier -regexp $END_03_PHASE_C]
set_max_delay $D_03 -from [get_pins -hier -regexp $START_03_PHASE_A] -to [get_pins -hier -regexp $END_03_PHASE_C]
set_false_path -hold -from [get_pins -hier -regexp $START_03_PHASE_B] -to [get_pins -hier -regexp $END_03_PHASE_B]
set_max_delay $D_03 -from [get_pins -hier -regexp $START_03_PHASE_B] -to [get_pins -hier -regexp $END_03_PHASE_B]
set_false_path -hold -from [get_pins -hier -regexp $START_03_PHASE_B] -to [get_pins -hier -regexp $END_03_PHASE_C]
set_max_delay $D_03 -from [get_pins -hier -regexp $START_03_PHASE_B] -to [get_pins -hier -regexp $END_03_PHASE_C]
set_false_path -hold -from [get_pins -hier -regexp $START_03_PHASE_SEL] -to [get_pins -hier -regexp $END_03_PHASE_B]
set_max_delay $D_03 -from [get_pins -hier -regexp $START_03_PHASE_SEL] -to [get_pins -hier -regexp $END_03_PHASE_B]
set_false_path -hold -from [get_pins -hier -regexp $START_03_PHASE_SEL] -to [get_pins -hier -regexp $END_03_PHASE_C]
set_max_delay $D_03 -from [get_pins -hier -regexp $START_03_PHASE_SEL] -to [get_pins -hier -regexp $END_03_PHASE_C]

# ---------------------------------------------------------------
# Path 04  |  MaxDelay: 1.0 ns  |  Start: 3 pins  |  End: 2 pins
# ---------------------------------------------------------------
set START_04_PHASE_A     {u_MX0/phase_a_reg.*?/Q$}
set START_04_PHASE_B     {u_MX0/phase_b_reg.*?/Q$}
set START_04_PHASE_SEL   {u_MX0/phase_sel_reg.*?/Q$}
set END_04_PHASE_B       {u_DX1/phase_b_reg.*?/D$}
set END_04_PHASE_C       {u_DX1/phase_c_reg.*?/D$}
set D_04                 1.0

set_false_path -hold -from [get_pins -hier -regexp $START_04_PHASE_A] -to [get_pins -hier -regexp $END_04_PHASE_B]
set_max_delay $D_04 -from [get_pins -hier -regexp $START_04_PHASE_A] -to [get_pins -hier -regexp $END_04_PHASE_B]
set_false_path -hold -from [get_pins -hier -regexp $START_04_PHASE_A] -to [get_pins -hier -regexp $END_04_PHASE_C]
set_max_delay $D_04 -from [get_pins -hier -regexp $START_04_PHASE_A] -to [get_pins -hier -regexp $END_04_PHASE_C]
set_false_path -hold -from [get_pins -hier -regexp $START_04_PHASE_B] -to [get_pins -hier -regexp $END_04_PHASE_B]
set_max_delay $D_04 -from [get_pins -hier -regexp $START_04_PHASE_B] -to [get_pins -hier -regexp $END_04_PHASE_B]
set_false_path -hold -from [get_pins -hier -regexp $START_04_PHASE_B] -to [get_pins -hier -regexp $END_04_PHASE_C]
set_max_delay $D_04 -from [get_pins -hier -regexp $START_04_PHASE_B] -to [get_pins -hier -regexp $END_04_PHASE_C]
set_false_path -hold -from [get_pins -hier -regexp $START_04_PHASE_SEL] -to [get_pins -hier -regexp $END_04_PHASE_B]
set_max_delay $D_04 -from [get_pins -hier -regexp $START_04_PHASE_SEL] -to [get_pins -hier -regexp $END_04_PHASE_B]
set_false_path -hold -from [get_pins -hier -regexp $START_04_PHASE_SEL] -to [get_pins -hier -regexp $END_04_PHASE_C]
set_max_delay $D_04 -from [get_pins -hier -regexp $START_04_PHASE_SEL] -to [get_pins -hier -regexp $END_04_PHASE_C]

# ---------------------------------------------------------------
# Path 05  |  MaxDelay: 1.0 ns  |  Start: 2 pins  |  End: 16 pins
# ---------------------------------------------------------------
set START_05_PHASE_B     {u_DX0/phase_b_reg.*?/Q$}
set START_05_PHASE_C     {u_DX0/phase_c_reg.*?/Q$}
set END_05               {u_RF0/data_reg_reg.*?/D$}
set D_05                 1.0

set_false_path -hold -from [get_pins -hier -regexp $START_05_PHASE_B] -to [get_pins -hier -regexp $END_05]
set_max_delay $D_05 -from [get_pins -hier -regexp $START_05_PHASE_B] -to [get_pins -hier -regexp $END_05]
set_false_path -hold -from [get_pins -hier -regexp $START_05_PHASE_C] -to [get_pins -hier -regexp $END_05]
set_max_delay $D_05 -from [get_pins -hier -regexp $START_05_PHASE_C] -to [get_pins -hier -regexp $END_05]

# ---------------------------------------------------------------
# Path 06  |  MaxDelay: 1.0 ns  |  Start: 2 pins  |  End: 16 pins
# ---------------------------------------------------------------
set START_06_PHASE_B     {u_DX1/phase_b_reg.*?/Q$}
set START_06_PHASE_C     {u_DX1/phase_c_reg.*?/Q$}
set END_06               {u_RF1/data_reg_reg.*?/D$}
set D_06                 1.0

set_false_path -hold -from [get_pins -hier -regexp $START_06_PHASE_B] -to [get_pins -hier -regexp $END_06]
set_max_delay $D_06 -from [get_pins -hier -regexp $START_06_PHASE_B] -to [get_pins -hier -regexp $END_06]
set_false_path -hold -from [get_pins -hier -regexp $START_06_PHASE_C] -to [get_pins -hier -regexp $END_06]
set_max_delay $D_06 -from [get_pins -hier -regexp $START_06_PHASE_C] -to [get_pins -hier -regexp $END_06]

# ---------------------------------------------------------------
# Path 07  |  MaxDelay: 1.0 ns  |  Start: 16 pins  |  End: 16 pins
# ---------------------------------------------------------------
set START_07             {u_RF0/data_reg_reg.*?/Q$}
set END_07               {u_MER0/data_reg_reg.*?/D$}
set D_07                 1.0

set_false_path -hold -from [get_pins -hier -regexp $START_07] -to [get_pins -hier -regexp $END_07]
set_max_delay $D_07 -from [get_pins -hier -regexp $START_07] -to [get_pins -hier -regexp $END_07]

# ---------------------------------------------------------------
# Path 08  |  MaxDelay: 1.0 ns  |  Start: 16 pins  |  End: 16 pins
# ---------------------------------------------------------------
set START_08             {u_RF1/data_reg_reg.*?/Q$}
set END_08               {u_MER0/data_reg_reg.*?/D$}
set D_08                 1.0

set_false_path -hold -from [get_pins -hier -regexp $START_08] -to [get_pins -hier -regexp $END_08]
set_max_delay $D_08 -from [get_pins -hier -regexp $START_08] -to [get_pins -hier -regexp $END_08]

# ---------------------------------------------------------------
# Path 09  |  MaxDelay: 1.0 ns  |  Start: 16 pins  |  End: 3 pins
# ---------------------------------------------------------------
set START_09             {u_MER0/data_reg_reg.*?/Q$}
set END_09_PHASE_A       {u_MX0/phase_a_reg.*?/D$}
set END_09_PHASE_B       {u_MX0/phase_b_reg.*?/D$}
set END_09_PHASE_SEL     {u_MX0/phase_sel_reg.*?/D$}
set D_09                 1.0

set_false_path -hold -from [get_pins -hier -regexp $START_09] -to [get_pins -hier -regexp $END_09_PHASE_A]
set_max_delay $D_09 -from [get_pins -hier -regexp $START_09] -to [get_pins -hier -regexp $END_09_PHASE_A]
set_false_path -hold -from [get_pins -hier -regexp $START_09] -to [get_pins -hier -regexp $END_09_PHASE_B]
set_max_delay $D_09 -from [get_pins -hier -regexp $START_09] -to [get_pins -hier -regexp $END_09_PHASE_B]
set_false_path -hold -from [get_pins -hier -regexp $START_09] -to [get_pins -hier -regexp $END_09_PHASE_SEL]
set_max_delay $D_09 -from [get_pins -hier -regexp $START_09] -to [get_pins -hier -regexp $END_09_PHASE_SEL]

