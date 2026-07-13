# Auto-generated async constraints
# Generated: Thu May 07 03:08:55 KST 2026
# Source:    click_topology.tcl

###############################################################
# Async Click-Element Constraints
###############################################################

# ---------------------------------------------------------------
# Path 01  |  MaxDelay: 1.2 ns  |  Start: 260 pins  |  End: 136 pins
# ---------------------------------------------------------------
set START_01                {aes_core/u_WHILE/u_WH_mx/out_data_reg.*?/Q$}
set END_01_OUTB             {aes_core/u_WHILE/rf_WH_outB_reg.*?/D$}
set END_01_OUTC             {aes_core/u_WHILE/rf_WH_outC_reg.*?/D$}
set D_01  2.060

set_false_path -hold -from [get_pins -hier -regexp $START_01] -to [get_pins -hier -regexp $END_01_OUTB]
set_max_delay $D_01 -from [get_pins -hier -regexp $START_01] -to [get_pins -hier -regexp $END_01_OUTB]
set_false_path -hold -from [get_pins -hier -regexp $START_01] -to [get_pins -hier -regexp $END_01_OUTC]
set_max_delay $D_01 -from [get_pins -hier -regexp $START_01] -to [get_pins -hier -regexp $END_01_OUTC]

# ---------------------------------------------------------------
# Path 02  |  MaxDelay: 0.8 ns  |  Start: 4 pins  |  End: 1 pins
# ---------------------------------------------------------------
set START_02                {aes_core/u_WHILE/rf_WH_outB_reg.*?/Q$}
set END_02                  {aes_core/u_WHILE/r_WH_out_reg.*?/D$}
set D_02  1.465

set_false_path -hold -from [get_pins -hier -regexp $START_02] -to [get_pins -hier -regexp $END_02]
set_max_delay $D_02 -from [get_pins -hier -regexp $START_02] -to [get_pins -hier -regexp $END_02]

# ---------------------------------------------------------------
# Path 03  |  MaxDelay: 0.8 ns  |  Start: 4 pins  |  End: 2 pins
# ---------------------------------------------------------------
set START_03                {aes_core/u_WHILE/rf_WH_outB_reg.*?/Q$}
set END_03_PHASE_OUT0       {aes_core/u_WHILE/u_WH_dx/phase_out0_reg.*?/D$}
set END_03_PHASE_OUT1       {aes_core/u_WHILE/u_WH_dx/phase_out1_reg.*?/D$}
set D_03  2.113

# PASS: through 3 pins
set_false_path -hold -from [get_pins -hier -regexp $START_03] -through [get_pins {aes_core/u_WHILE/u_WH_dx/phase_out0_i_1/I0 aes_core/u_WHILE/u_WH_dx/phase_out1_i_1/I0 aes_core/u_WHILE/u_WH_dx/i_inSel_data}] -to [get_pins -hier -regexp $END_03_PHASE_OUT0]
set_max_delay $D_03 -from [get_pins -hier -regexp $START_03] -through [get_pins {aes_core/u_WHILE/u_WH_dx/phase_out0_i_1/I0 aes_core/u_WHILE/u_WH_dx/phase_out1_i_1/I0 aes_core/u_WHILE/u_WH_dx/i_inSel_data}] -to [get_pins -hier -regexp $END_03_PHASE_OUT0]
set_false_path -hold -from [get_pins -hier -regexp $START_03] -through [get_pins {aes_core/u_WHILE/u_WH_dx/phase_out0_i_1/I0 aes_core/u_WHILE/u_WH_dx/phase_out1_i_1/I0 aes_core/u_WHILE/u_WH_dx/i_inSel_data}] -to [get_pins -hier -regexp $END_03_PHASE_OUT1]
set_max_delay $D_03 -from [get_pins -hier -regexp $START_03] -through [get_pins {aes_core/u_WHILE/u_WH_dx/phase_out0_i_1/I0 aes_core/u_WHILE/u_WH_dx/phase_out1_i_1/I0 aes_core/u_WHILE/u_WH_dx/i_inSel_data}] -to [get_pins -hier -regexp $END_03_PHASE_OUT1]

# ---------------------------------------------------------------
# Path 04  |  MaxDelay: 1.3 ns  |  Start: 1 pins  |  End: 260 pins
# ---------------------------------------------------------------
set START_04                {aes_core/u_WHILE/r_WH_out_reg.*?/Q$}
set END_04                  {aes_core/u_WHILE/u_WH_mx/out_data_reg.*?/D$}
set D_04  4.952

set_false_path -hold -from [get_pins -hier -regexp $START_04] -to [get_pins -hier -regexp $END_04]
set_max_delay $D_04 -from [get_pins -hier -regexp $START_04] -to [get_pins -hier -regexp $END_04]

# ---------------------------------------------------------------
# Path 05  |  MaxDelay: 1.0 ns  |  Start: 132 pins  |  End: 897 pins
# ---------------------------------------------------------------
set START_05                {aes_core/u_WHILE/rf_WH_outC_reg.*?/Q$}
set END_05_BUSY_DONE        {aes_core/busy_done_reg.*?/D$}
set END_05_DONE_OUT_STATE   {aes_core/done_out_state_reg.*?/D$}
set D_05  2.290

set_false_path -hold -from [get_pins -hier -regexp $START_05] -to [get_pins -hier -regexp $END_05_BUSY_DONE]
set_max_delay $D_05 -from [get_pins -hier -regexp $START_05] -to [get_pins -hier -regexp $END_05_BUSY_DONE]
set_false_path -hold -from [get_pins -hier -regexp $START_05] -to [get_pins -hier -regexp $END_05_DONE_OUT_STATE]
set_max_delay $D_05 -from [get_pins -hier -regexp $START_05] -to [get_pins -hier -regexp $END_05_DONE_OUT_STATE]

# ---------------------------------------------------------------
# Path 06  |  MaxDelay: 1.0 ns  |  Start: 132 pins  |  End: 136 pins
# ---------------------------------------------------------------
set START_06                {aes_core/u_WHILE/rf_WH_outC_reg.*?/Q$}
set END_06_OUTB_ROUND       {aes_core/rf_outB_round_reg.*?/D$}
set END_06_OUTB_STATE       {aes_core/rf_outB_state_reg.*?/D$}
set END_06_OUTC_ROUND       {aes_core/rf_outC_round_reg.*?/D$}
set D_06  1.779

set_false_path -hold -from [get_pins -hier -regexp $START_06] -to [get_pins -hier -regexp $END_06_OUTB_ROUND]
set_max_delay $D_06 -from [get_pins -hier -regexp $START_06] -to [get_pins -hier -regexp $END_06_OUTB_ROUND]
set_false_path -hold -from [get_pins -hier -regexp $START_06] -to [get_pins -hier -regexp $END_06_OUTB_STATE]
set_max_delay $D_06 -from [get_pins -hier -regexp $START_06] -to [get_pins -hier -regexp $END_06_OUTB_STATE]
set_false_path -hold -from [get_pins -hier -regexp $START_06] -to [get_pins -hier -regexp $END_06_OUTC_ROUND]
set_max_delay $D_06 -from [get_pins -hier -regexp $START_06] -to [get_pins -hier -regexp $END_06_OUTC_ROUND]

# ---------------------------------------------------------------
# Path 07  |  MaxDelay: 2.9 ns  |  Start: 132 pins  |  End: 132 pins
# ---------------------------------------------------------------
set START_07_OUTB_ROUND     {aes_core/rf_outB_round_reg.*?/Q$}
set START_07_OUTB_STATE     {aes_core/rf_outB_state_reg.*?/Q$}
set END_07_OUTB             {aes_core/u_IF/rf_IF_outB_reg.*?/D$}
set END_07_OUTC             {aes_core/u_IF/rf_IF_outC_reg.*?/D$}
set D_07  4.532

set_false_path -hold -from [get_pins -hier -regexp $START_07_OUTB_ROUND] -to [get_pins -hier -regexp $END_07_OUTB]
set_max_delay $D_07 -from [get_pins -hier -regexp $START_07_OUTB_ROUND] -to [get_pins -hier -regexp $END_07_OUTB]
set_false_path -hold -from [get_pins -hier -regexp $START_07_OUTB_ROUND] -to [get_pins -hier -regexp $END_07_OUTC]
set_max_delay $D_07 -from [get_pins -hier -regexp $START_07_OUTB_ROUND] -to [get_pins -hier -regexp $END_07_OUTC]
set_false_path -hold -from [get_pins -hier -regexp $START_07_OUTB_STATE] -to [get_pins -hier -regexp $END_07_OUTB]
set_max_delay $D_07 -from [get_pins -hier -regexp $START_07_OUTB_STATE] -to [get_pins -hier -regexp $END_07_OUTB]
set_false_path -hold -from [get_pins -hier -regexp $START_07_OUTB_STATE] -to [get_pins -hier -regexp $END_07_OUTC]
set_max_delay $D_07 -from [get_pins -hier -regexp $START_07_OUTB_STATE] -to [get_pins -hier -regexp $END_07_OUTC]

# ---------------------------------------------------------------
# Path 08  |  MaxDelay: 2.9 ns  |  Start: 128 pins  |  End: 128 pins
# ---------------------------------------------------------------
set START_08                {aes_core/u_IF/rf_IF_outC_reg.*?/Q$}
set END_08                  {aes_core/u_IF/mer_IF_out_reg.*?/D$}
set D_08  3.245

# PASS: through 128 pins
set_false_path -hold -from [get_pins -hier -regexp $START_08] -through [get_pins {aes_core/u_IF/mer_IF_out[0]_i_1/I0 aes_core/u_IF/mer_IF_out[100]_i_1/I0 aes_core/u_IF/mer_IF_out[101]_i_1/I0 aes_core/u_IF/mer_IF_out[102]_i_1/I0 aes_core/u_IF/mer_IF_out[103]_i_1/I0 aes_core/u_IF/mer_IF_out[104]_i_1/I0 aes_core/u_IF/mer_IF_out[105]_i_1/I0 aes_core/u_IF/mer_IF_out[106]_i_1/I0 aes_core/u_IF/mer_IF_out[107]_i_1/I0 aes_core/u_IF/mer_IF_out[108]_i_1/I0 aes_core/u_IF/mer_IF_out[109]_i_1/I0 aes_core/u_IF/mer_IF_out[10]_i_1/I0 aes_core/u_IF/mer_IF_out[110]_i_1/I0 aes_core/u_IF/mer_IF_out[111]_i_1/I0 aes_core/u_IF/mer_IF_out[112]_i_1/I0 aes_core/u_IF/mer_IF_out[113]_i_1/I0 aes_core/u_IF/mer_IF_out[114]_i_1/I0 aes_core/u_IF/mer_IF_out[115]_i_1/I0 aes_core/u_IF/mer_IF_out[116]_i_1/I0 aes_core/u_IF/mer_IF_out[117]_i_1/I0 aes_core/u_IF/mer_IF_out[118]_i_1/I0 aes_core/u_IF/mer_IF_out[119]_i_1/I0 aes_core/u_IF/mer_IF_out[11]_i_1/I0 aes_core/u_IF/mer_IF_out[120]_i_1/I0 aes_core/u_IF/mer_IF_out[121]_i_1/I0 aes_core/u_IF/mer_IF_out[122]_i_1/I0 aes_core/u_IF/mer_IF_out[123]_i_1/I0 aes_core/u_IF/mer_IF_out[124]_i_1/I0 aes_core/u_IF/mer_IF_out[125]_i_1/I0 aes_core/u_IF/mer_IF_out[126]_i_1/I0 aes_core/u_IF/mer_IF_out[127]_i_1/I0 aes_core/u_IF/mer_IF_out[12]_i_1/I0 aes_core/u_IF/mer_IF_out[13]_i_1/I0 aes_core/u_IF/mer_IF_out[14]_i_1/I0 aes_core/u_IF/mer_IF_out[15]_i_1/I0 aes_core/u_IF/mer_IF_out[16]_i_1/I0 aes_core/u_IF/mer_IF_out[17]_i_1/I0 aes_core/u_IF/mer_IF_out[18]_i_1/I0 aes_core/u_IF/mer_IF_out[19]_i_1/I0 aes_core/u_IF/mer_IF_out[1]_i_1/I0 aes_core/u_IF/mer_IF_out[20]_i_1/I0 aes_core/u_IF/mer_IF_out[21]_i_1/I0 aes_core/u_IF/mer_IF_out[22]_i_1/I0 aes_core/u_IF/mer_IF_out[23]_i_1/I0 aes_core/u_IF/mer_IF_out[24]_i_1/I0 aes_core/u_IF/mer_IF_out[25]_i_1/I0 aes_core/u_IF/mer_IF_out[26]_i_1/I0 aes_core/u_IF/mer_IF_out[27]_i_1/I0 aes_core/u_IF/mer_IF_out[28]_i_1/I0 aes_core/u_IF/mer_IF_out[29]_i_1/I0 aes_core/u_IF/mer_IF_out[2]_i_1/I0 aes_core/u_IF/mer_IF_out[30]_i_1/I0 aes_core/u_IF/mer_IF_out[31]_i_1/I0 aes_core/u_IF/mer_IF_out[32]_i_1/I0 aes_core/u_IF/mer_IF_out[33]_i_1/I0 aes_core/u_IF/mer_IF_out[34]_i_1/I0 aes_core/u_IF/mer_IF_out[35]_i_1/I0 aes_core/u_IF/mer_IF_out[36]_i_1/I0 aes_core/u_IF/mer_IF_out[37]_i_1/I0 aes_core/u_IF/mer_IF_out[38]_i_1/I0 aes_core/u_IF/mer_IF_out[39]_i_1/I0 aes_core/u_IF/mer_IF_out[3]_i_1/I0 aes_core/u_IF/mer_IF_out[40]_i_1/I0 aes_core/u_IF/mer_IF_out[41]_i_1/I0 aes_core/u_IF/mer_IF_out[42]_i_1/I0 aes_core/u_IF/mer_IF_out[43]_i_1/I0 aes_core/u_IF/mer_IF_out[44]_i_1/I0 aes_core/u_IF/mer_IF_out[45]_i_1/I0 aes_core/u_IF/mer_IF_out[46]_i_1/I0 aes_core/u_IF/mer_IF_out[47]_i_1/I0 aes_core/u_IF/mer_IF_out[48]_i_1/I0 aes_core/u_IF/mer_IF_out[49]_i_1/I0 aes_core/u_IF/mer_IF_out[4]_i_1/I0 aes_core/u_IF/mer_IF_out[50]_i_1/I0 aes_core/u_IF/mer_IF_out[51]_i_1/I0 aes_core/u_IF/mer_IF_out[52]_i_1/I0 aes_core/u_IF/mer_IF_out[53]_i_1/I0 aes_core/u_IF/mer_IF_out[54]_i_1/I0 aes_core/u_IF/mer_IF_out[55]_i_1/I0 aes_core/u_IF/mer_IF_out[56]_i_1/I0 aes_core/u_IF/mer_IF_out[57]_i_1/I0 aes_core/u_IF/mer_IF_out[58]_i_1/I0 aes_core/u_IF/mer_IF_out[59]_i_1/I0 aes_core/u_IF/mer_IF_out[5]_i_1/I0 aes_core/u_IF/mer_IF_out[60]_i_1/I0 aes_core/u_IF/mer_IF_out[61]_i_1/I0 aes_core/u_IF/mer_IF_out[62]_i_1/I0 aes_core/u_IF/mer_IF_out[63]_i_1/I0 aes_core/u_IF/mer_IF_out[64]_i_1/I0 aes_core/u_IF/mer_IF_out[65]_i_1/I0 aes_core/u_IF/mer_IF_out[66]_i_1/I0 aes_core/u_IF/mer_IF_out[67]_i_1/I0 aes_core/u_IF/mer_IF_out[68]_i_1/I0 aes_core/u_IF/mer_IF_out[69]_i_1/I0 aes_core/u_IF/mer_IF_out[6]_i_1/I0 aes_core/u_IF/mer_IF_out[70]_i_1/I0 aes_core/u_IF/mer_IF_out[71]_i_1/I0 aes_core/u_IF/mer_IF_out[72]_i_1/I0 aes_core/u_IF/mer_IF_out[73]_i_1/I0 aes_core/u_IF/mer_IF_out[74]_i_1/I0 aes_core/u_IF/mer_IF_out[75]_i_1/I0 aes_core/u_IF/mer_IF_out[76]_i_1/I0 aes_core/u_IF/mer_IF_out[77]_i_1/I0 aes_core/u_IF/mer_IF_out[78]_i_1/I0 aes_core/u_IF/mer_IF_out[79]_i_1/I0 aes_core/u_IF/mer_IF_out[7]_i_1/I0 aes_core/u_IF/mer_IF_out[80]_i_1/I0 aes_core/u_IF/mer_IF_out[81]_i_1/I0 aes_core/u_IF/mer_IF_out[82]_i_1/I0 aes_core/u_IF/mer_IF_out[83]_i_1/I0 aes_core/u_IF/mer_IF_out[84]_i_1/I0 aes_core/u_IF/mer_IF_out[85]_i_1/I0 aes_core/u_IF/mer_IF_out[86]_i_1/I0 aes_core/u_IF/mer_IF_out[87]_i_1/I0 aes_core/u_IF/mer_IF_out[88]_i_1/I0 aes_core/u_IF/mer_IF_out[89]_i_1/I0 aes_core/u_IF/mer_IF_out[8]_i_1/I0 aes_core/u_IF/mer_IF_out[90]_i_1/I0 aes_core/u_IF/mer_IF_out[91]_i_1/I0 aes_core/u_IF/mer_IF_out[92]_i_1/I0 aes_core/u_IF/mer_IF_out[93]_i_1/I0 aes_core/u_IF/mer_IF_out[94]_i_1/I0 aes_core/u_IF/mer_IF_out[95]_i_1/I0 aes_core/u_IF/mer_IF_out[96]_i_1/I0 aes_core/u_IF/mer_IF_out[97]_i_1/I0 aes_core/u_IF/mer_IF_out[98]_i_1/I0 aes_core/u_IF/mer_IF_out[99]_i_1/I0 aes_core/u_IF/mer_IF_out[9]_i_1/I0}] -to [get_pins -hier -regexp $END_08]
set_max_delay $D_08 -from [get_pins -hier -regexp $START_08] -through [get_pins {aes_core/u_IF/mer_IF_out[0]_i_1/I0 aes_core/u_IF/mer_IF_out[100]_i_1/I0 aes_core/u_IF/mer_IF_out[101]_i_1/I0 aes_core/u_IF/mer_IF_out[102]_i_1/I0 aes_core/u_IF/mer_IF_out[103]_i_1/I0 aes_core/u_IF/mer_IF_out[104]_i_1/I0 aes_core/u_IF/mer_IF_out[105]_i_1/I0 aes_core/u_IF/mer_IF_out[106]_i_1/I0 aes_core/u_IF/mer_IF_out[107]_i_1/I0 aes_core/u_IF/mer_IF_out[108]_i_1/I0 aes_core/u_IF/mer_IF_out[109]_i_1/I0 aes_core/u_IF/mer_IF_out[10]_i_1/I0 aes_core/u_IF/mer_IF_out[110]_i_1/I0 aes_core/u_IF/mer_IF_out[111]_i_1/I0 aes_core/u_IF/mer_IF_out[112]_i_1/I0 aes_core/u_IF/mer_IF_out[113]_i_1/I0 aes_core/u_IF/mer_IF_out[114]_i_1/I0 aes_core/u_IF/mer_IF_out[115]_i_1/I0 aes_core/u_IF/mer_IF_out[116]_i_1/I0 aes_core/u_IF/mer_IF_out[117]_i_1/I0 aes_core/u_IF/mer_IF_out[118]_i_1/I0 aes_core/u_IF/mer_IF_out[119]_i_1/I0 aes_core/u_IF/mer_IF_out[11]_i_1/I0 aes_core/u_IF/mer_IF_out[120]_i_1/I0 aes_core/u_IF/mer_IF_out[121]_i_1/I0 aes_core/u_IF/mer_IF_out[122]_i_1/I0 aes_core/u_IF/mer_IF_out[123]_i_1/I0 aes_core/u_IF/mer_IF_out[124]_i_1/I0 aes_core/u_IF/mer_IF_out[125]_i_1/I0 aes_core/u_IF/mer_IF_out[126]_i_1/I0 aes_core/u_IF/mer_IF_out[127]_i_1/I0 aes_core/u_IF/mer_IF_out[12]_i_1/I0 aes_core/u_IF/mer_IF_out[13]_i_1/I0 aes_core/u_IF/mer_IF_out[14]_i_1/I0 aes_core/u_IF/mer_IF_out[15]_i_1/I0 aes_core/u_IF/mer_IF_out[16]_i_1/I0 aes_core/u_IF/mer_IF_out[17]_i_1/I0 aes_core/u_IF/mer_IF_out[18]_i_1/I0 aes_core/u_IF/mer_IF_out[19]_i_1/I0 aes_core/u_IF/mer_IF_out[1]_i_1/I0 aes_core/u_IF/mer_IF_out[20]_i_1/I0 aes_core/u_IF/mer_IF_out[21]_i_1/I0 aes_core/u_IF/mer_IF_out[22]_i_1/I0 aes_core/u_IF/mer_IF_out[23]_i_1/I0 aes_core/u_IF/mer_IF_out[24]_i_1/I0 aes_core/u_IF/mer_IF_out[25]_i_1/I0 aes_core/u_IF/mer_IF_out[26]_i_1/I0 aes_core/u_IF/mer_IF_out[27]_i_1/I0 aes_core/u_IF/mer_IF_out[28]_i_1/I0 aes_core/u_IF/mer_IF_out[29]_i_1/I0 aes_core/u_IF/mer_IF_out[2]_i_1/I0 aes_core/u_IF/mer_IF_out[30]_i_1/I0 aes_core/u_IF/mer_IF_out[31]_i_1/I0 aes_core/u_IF/mer_IF_out[32]_i_1/I0 aes_core/u_IF/mer_IF_out[33]_i_1/I0 aes_core/u_IF/mer_IF_out[34]_i_1/I0 aes_core/u_IF/mer_IF_out[35]_i_1/I0 aes_core/u_IF/mer_IF_out[36]_i_1/I0 aes_core/u_IF/mer_IF_out[37]_i_1/I0 aes_core/u_IF/mer_IF_out[38]_i_1/I0 aes_core/u_IF/mer_IF_out[39]_i_1/I0 aes_core/u_IF/mer_IF_out[3]_i_1/I0 aes_core/u_IF/mer_IF_out[40]_i_1/I0 aes_core/u_IF/mer_IF_out[41]_i_1/I0 aes_core/u_IF/mer_IF_out[42]_i_1/I0 aes_core/u_IF/mer_IF_out[43]_i_1/I0 aes_core/u_IF/mer_IF_out[44]_i_1/I0 aes_core/u_IF/mer_IF_out[45]_i_1/I0 aes_core/u_IF/mer_IF_out[46]_i_1/I0 aes_core/u_IF/mer_IF_out[47]_i_1/I0 aes_core/u_IF/mer_IF_out[48]_i_1/I0 aes_core/u_IF/mer_IF_out[49]_i_1/I0 aes_core/u_IF/mer_IF_out[4]_i_1/I0 aes_core/u_IF/mer_IF_out[50]_i_1/I0 aes_core/u_IF/mer_IF_out[51]_i_1/I0 aes_core/u_IF/mer_IF_out[52]_i_1/I0 aes_core/u_IF/mer_IF_out[53]_i_1/I0 aes_core/u_IF/mer_IF_out[54]_i_1/I0 aes_core/u_IF/mer_IF_out[55]_i_1/I0 aes_core/u_IF/mer_IF_out[56]_i_1/I0 aes_core/u_IF/mer_IF_out[57]_i_1/I0 aes_core/u_IF/mer_IF_out[58]_i_1/I0 aes_core/u_IF/mer_IF_out[59]_i_1/I0 aes_core/u_IF/mer_IF_out[5]_i_1/I0 aes_core/u_IF/mer_IF_out[60]_i_1/I0 aes_core/u_IF/mer_IF_out[61]_i_1/I0 aes_core/u_IF/mer_IF_out[62]_i_1/I0 aes_core/u_IF/mer_IF_out[63]_i_1/I0 aes_core/u_IF/mer_IF_out[64]_i_1/I0 aes_core/u_IF/mer_IF_out[65]_i_1/I0 aes_core/u_IF/mer_IF_out[66]_i_1/I0 aes_core/u_IF/mer_IF_out[67]_i_1/I0 aes_core/u_IF/mer_IF_out[68]_i_1/I0 aes_core/u_IF/mer_IF_out[69]_i_1/I0 aes_core/u_IF/mer_IF_out[6]_i_1/I0 aes_core/u_IF/mer_IF_out[70]_i_1/I0 aes_core/u_IF/mer_IF_out[71]_i_1/I0 aes_core/u_IF/mer_IF_out[72]_i_1/I0 aes_core/u_IF/mer_IF_out[73]_i_1/I0 aes_core/u_IF/mer_IF_out[74]_i_1/I0 aes_core/u_IF/mer_IF_out[75]_i_1/I0 aes_core/u_IF/mer_IF_out[76]_i_1/I0 aes_core/u_IF/mer_IF_out[77]_i_1/I0 aes_core/u_IF/mer_IF_out[78]_i_1/I0 aes_core/u_IF/mer_IF_out[79]_i_1/I0 aes_core/u_IF/mer_IF_out[7]_i_1/I0 aes_core/u_IF/mer_IF_out[80]_i_1/I0 aes_core/u_IF/mer_IF_out[81]_i_1/I0 aes_core/u_IF/mer_IF_out[82]_i_1/I0 aes_core/u_IF/mer_IF_out[83]_i_1/I0 aes_core/u_IF/mer_IF_out[84]_i_1/I0 aes_core/u_IF/mer_IF_out[85]_i_1/I0 aes_core/u_IF/mer_IF_out[86]_i_1/I0 aes_core/u_IF/mer_IF_out[87]_i_1/I0 aes_core/u_IF/mer_IF_out[88]_i_1/I0 aes_core/u_IF/mer_IF_out[89]_i_1/I0 aes_core/u_IF/mer_IF_out[8]_i_1/I0 aes_core/u_IF/mer_IF_out[90]_i_1/I0 aes_core/u_IF/mer_IF_out[91]_i_1/I0 aes_core/u_IF/mer_IF_out[92]_i_1/I0 aes_core/u_IF/mer_IF_out[93]_i_1/I0 aes_core/u_IF/mer_IF_out[94]_i_1/I0 aes_core/u_IF/mer_IF_out[95]_i_1/I0 aes_core/u_IF/mer_IF_out[96]_i_1/I0 aes_core/u_IF/mer_IF_out[97]_i_1/I0 aes_core/u_IF/mer_IF_out[98]_i_1/I0 aes_core/u_IF/mer_IF_out[99]_i_1/I0 aes_core/u_IF/mer_IF_out[9]_i_1/I0}] -to [get_pins -hier -regexp $END_08]

# ---------------------------------------------------------------
# Path 09  |  MaxDelay: 1.2 ns  |  Start: 128 pins  |  End: 128 pins
# ---------------------------------------------------------------
set START_09                {aes_core/u_IF/rf_IF_outC_reg.*?/Q$}
set END_09                  {aes_core/u_IF/mer_IF_out_reg.*?/D$}
set D_09  3.245

# PASS: through 128 pins
set_false_path -hold -from [get_pins -hier -regexp $START_09] -through [get_pins {aes_core/u_IF/mer_IF_out[0]_i_1/I1 aes_core/u_IF/mer_IF_out[100]_i_1/I1 aes_core/u_IF/mer_IF_out[101]_i_1/I1 aes_core/u_IF/mer_IF_out[102]_i_1/I1 aes_core/u_IF/mer_IF_out[103]_i_1/I1 aes_core/u_IF/mer_IF_out[104]_i_1/I1 aes_core/u_IF/mer_IF_out[105]_i_1/I1 aes_core/u_IF/mer_IF_out[106]_i_1/I1 aes_core/u_IF/mer_IF_out[107]_i_1/I1 aes_core/u_IF/mer_IF_out[108]_i_1/I1 aes_core/u_IF/mer_IF_out[109]_i_1/I1 aes_core/u_IF/mer_IF_out[10]_i_1/I1 aes_core/u_IF/mer_IF_out[110]_i_1/I1 aes_core/u_IF/mer_IF_out[111]_i_1/I1 aes_core/u_IF/mer_IF_out[112]_i_1/I1 aes_core/u_IF/mer_IF_out[113]_i_1/I1 aes_core/u_IF/mer_IF_out[114]_i_1/I1 aes_core/u_IF/mer_IF_out[115]_i_1/I1 aes_core/u_IF/mer_IF_out[116]_i_1/I1 aes_core/u_IF/mer_IF_out[117]_i_1/I1 aes_core/u_IF/mer_IF_out[118]_i_1/I1 aes_core/u_IF/mer_IF_out[119]_i_1/I1 aes_core/u_IF/mer_IF_out[11]_i_1/I1 aes_core/u_IF/mer_IF_out[120]_i_1/I1 aes_core/u_IF/mer_IF_out[121]_i_1/I1 aes_core/u_IF/mer_IF_out[122]_i_1/I1 aes_core/u_IF/mer_IF_out[123]_i_1/I1 aes_core/u_IF/mer_IF_out[124]_i_1/I1 aes_core/u_IF/mer_IF_out[125]_i_1/I1 aes_core/u_IF/mer_IF_out[126]_i_1/I1 aes_core/u_IF/mer_IF_out[127]_i_1/I1 aes_core/u_IF/mer_IF_out[12]_i_1/I1 aes_core/u_IF/mer_IF_out[13]_i_1/I1 aes_core/u_IF/mer_IF_out[14]_i_1/I1 aes_core/u_IF/mer_IF_out[15]_i_1/I1 aes_core/u_IF/mer_IF_out[16]_i_1/I1 aes_core/u_IF/mer_IF_out[17]_i_1/I1 aes_core/u_IF/mer_IF_out[18]_i_1/I1 aes_core/u_IF/mer_IF_out[19]_i_1/I1 aes_core/u_IF/mer_IF_out[1]_i_1/I1 aes_core/u_IF/mer_IF_out[20]_i_1/I1 aes_core/u_IF/mer_IF_out[21]_i_1/I1 aes_core/u_IF/mer_IF_out[22]_i_1/I1 aes_core/u_IF/mer_IF_out[23]_i_1/I1 aes_core/u_IF/mer_IF_out[24]_i_1/I1 aes_core/u_IF/mer_IF_out[25]_i_1/I1 aes_core/u_IF/mer_IF_out[26]_i_1/I1 aes_core/u_IF/mer_IF_out[27]_i_1/I1 aes_core/u_IF/mer_IF_out[28]_i_1/I1 aes_core/u_IF/mer_IF_out[29]_i_1/I1 aes_core/u_IF/mer_IF_out[2]_i_1/I1 aes_core/u_IF/mer_IF_out[30]_i_1/I1 aes_core/u_IF/mer_IF_out[31]_i_1/I1 aes_core/u_IF/mer_IF_out[32]_i_1/I1 aes_core/u_IF/mer_IF_out[33]_i_1/I1 aes_core/u_IF/mer_IF_out[34]_i_1/I1 aes_core/u_IF/mer_IF_out[35]_i_1/I1 aes_core/u_IF/mer_IF_out[36]_i_1/I1 aes_core/u_IF/mer_IF_out[37]_i_1/I1 aes_core/u_IF/mer_IF_out[38]_i_1/I1 aes_core/u_IF/mer_IF_out[39]_i_1/I1 aes_core/u_IF/mer_IF_out[3]_i_1/I1 aes_core/u_IF/mer_IF_out[40]_i_1/I1 aes_core/u_IF/mer_IF_out[41]_i_1/I1 aes_core/u_IF/mer_IF_out[42]_i_1/I1 aes_core/u_IF/mer_IF_out[43]_i_1/I1 aes_core/u_IF/mer_IF_out[44]_i_1/I1 aes_core/u_IF/mer_IF_out[45]_i_1/I1 aes_core/u_IF/mer_IF_out[46]_i_1/I1 aes_core/u_IF/mer_IF_out[47]_i_1/I1 aes_core/u_IF/mer_IF_out[48]_i_1/I1 aes_core/u_IF/mer_IF_out[49]_i_1/I1 aes_core/u_IF/mer_IF_out[4]_i_1/I1 aes_core/u_IF/mer_IF_out[50]_i_1/I1 aes_core/u_IF/mer_IF_out[51]_i_1/I1 aes_core/u_IF/mer_IF_out[52]_i_1/I1 aes_core/u_IF/mer_IF_out[53]_i_1/I1 aes_core/u_IF/mer_IF_out[54]_i_1/I1 aes_core/u_IF/mer_IF_out[55]_i_1/I1 aes_core/u_IF/mer_IF_out[56]_i_1/I1 aes_core/u_IF/mer_IF_out[57]_i_1/I1 aes_core/u_IF/mer_IF_out[58]_i_1/I1 aes_core/u_IF/mer_IF_out[59]_i_1/I1 aes_core/u_IF/mer_IF_out[5]_i_1/I1 aes_core/u_IF/mer_IF_out[60]_i_1/I1 aes_core/u_IF/mer_IF_out[61]_i_1/I1 aes_core/u_IF/mer_IF_out[62]_i_1/I1 aes_core/u_IF/mer_IF_out[63]_i_1/I1 aes_core/u_IF/mer_IF_out[64]_i_1/I1 aes_core/u_IF/mer_IF_out[65]_i_1/I1 aes_core/u_IF/mer_IF_out[66]_i_1/I1 aes_core/u_IF/mer_IF_out[67]_i_1/I1 aes_core/u_IF/mer_IF_out[68]_i_1/I1 aes_core/u_IF/mer_IF_out[69]_i_1/I1 aes_core/u_IF/mer_IF_out[6]_i_1/I1 aes_core/u_IF/mer_IF_out[70]_i_1/I1 aes_core/u_IF/mer_IF_out[71]_i_1/I1 aes_core/u_IF/mer_IF_out[72]_i_1/I1 aes_core/u_IF/mer_IF_out[73]_i_1/I1 aes_core/u_IF/mer_IF_out[74]_i_1/I1 aes_core/u_IF/mer_IF_out[75]_i_1/I1 aes_core/u_IF/mer_IF_out[76]_i_1/I1 aes_core/u_IF/mer_IF_out[77]_i_1/I1 aes_core/u_IF/mer_IF_out[78]_i_1/I1 aes_core/u_IF/mer_IF_out[79]_i_1/I1 aes_core/u_IF/mer_IF_out[7]_i_1/I1 aes_core/u_IF/mer_IF_out[80]_i_1/I1 aes_core/u_IF/mer_IF_out[81]_i_1/I1 aes_core/u_IF/mer_IF_out[82]_i_1/I1 aes_core/u_IF/mer_IF_out[83]_i_1/I1 aes_core/u_IF/mer_IF_out[84]_i_1/I1 aes_core/u_IF/mer_IF_out[85]_i_1/I1 aes_core/u_IF/mer_IF_out[86]_i_1/I1 aes_core/u_IF/mer_IF_out[87]_i_1/I1 aes_core/u_IF/mer_IF_out[88]_i_1/I1 aes_core/u_IF/mer_IF_out[89]_i_1/I1 aes_core/u_IF/mer_IF_out[8]_i_1/I1 aes_core/u_IF/mer_IF_out[90]_i_1/I1 aes_core/u_IF/mer_IF_out[91]_i_1/I1 aes_core/u_IF/mer_IF_out[92]_i_1/I1 aes_core/u_IF/mer_IF_out[93]_i_1/I1 aes_core/u_IF/mer_IF_out[94]_i_1/I1 aes_core/u_IF/mer_IF_out[95]_i_1/I1 aes_core/u_IF/mer_IF_out[96]_i_1/I1 aes_core/u_IF/mer_IF_out[97]_i_1/I1 aes_core/u_IF/mer_IF_out[98]_i_1/I1 aes_core/u_IF/mer_IF_out[99]_i_1/I1 aes_core/u_IF/mer_IF_out[9]_i_1/I1}] -to [get_pins -hier -regexp $END_09]
set_max_delay $D_09 -from [get_pins -hier -regexp $START_09] -through [get_pins {aes_core/u_IF/mer_IF_out[0]_i_1/I1 aes_core/u_IF/mer_IF_out[100]_i_1/I1 aes_core/u_IF/mer_IF_out[101]_i_1/I1 aes_core/u_IF/mer_IF_out[102]_i_1/I1 aes_core/u_IF/mer_IF_out[103]_i_1/I1 aes_core/u_IF/mer_IF_out[104]_i_1/I1 aes_core/u_IF/mer_IF_out[105]_i_1/I1 aes_core/u_IF/mer_IF_out[106]_i_1/I1 aes_core/u_IF/mer_IF_out[107]_i_1/I1 aes_core/u_IF/mer_IF_out[108]_i_1/I1 aes_core/u_IF/mer_IF_out[109]_i_1/I1 aes_core/u_IF/mer_IF_out[10]_i_1/I1 aes_core/u_IF/mer_IF_out[110]_i_1/I1 aes_core/u_IF/mer_IF_out[111]_i_1/I1 aes_core/u_IF/mer_IF_out[112]_i_1/I1 aes_core/u_IF/mer_IF_out[113]_i_1/I1 aes_core/u_IF/mer_IF_out[114]_i_1/I1 aes_core/u_IF/mer_IF_out[115]_i_1/I1 aes_core/u_IF/mer_IF_out[116]_i_1/I1 aes_core/u_IF/mer_IF_out[117]_i_1/I1 aes_core/u_IF/mer_IF_out[118]_i_1/I1 aes_core/u_IF/mer_IF_out[119]_i_1/I1 aes_core/u_IF/mer_IF_out[11]_i_1/I1 aes_core/u_IF/mer_IF_out[120]_i_1/I1 aes_core/u_IF/mer_IF_out[121]_i_1/I1 aes_core/u_IF/mer_IF_out[122]_i_1/I1 aes_core/u_IF/mer_IF_out[123]_i_1/I1 aes_core/u_IF/mer_IF_out[124]_i_1/I1 aes_core/u_IF/mer_IF_out[125]_i_1/I1 aes_core/u_IF/mer_IF_out[126]_i_1/I1 aes_core/u_IF/mer_IF_out[127]_i_1/I1 aes_core/u_IF/mer_IF_out[12]_i_1/I1 aes_core/u_IF/mer_IF_out[13]_i_1/I1 aes_core/u_IF/mer_IF_out[14]_i_1/I1 aes_core/u_IF/mer_IF_out[15]_i_1/I1 aes_core/u_IF/mer_IF_out[16]_i_1/I1 aes_core/u_IF/mer_IF_out[17]_i_1/I1 aes_core/u_IF/mer_IF_out[18]_i_1/I1 aes_core/u_IF/mer_IF_out[19]_i_1/I1 aes_core/u_IF/mer_IF_out[1]_i_1/I1 aes_core/u_IF/mer_IF_out[20]_i_1/I1 aes_core/u_IF/mer_IF_out[21]_i_1/I1 aes_core/u_IF/mer_IF_out[22]_i_1/I1 aes_core/u_IF/mer_IF_out[23]_i_1/I1 aes_core/u_IF/mer_IF_out[24]_i_1/I1 aes_core/u_IF/mer_IF_out[25]_i_1/I1 aes_core/u_IF/mer_IF_out[26]_i_1/I1 aes_core/u_IF/mer_IF_out[27]_i_1/I1 aes_core/u_IF/mer_IF_out[28]_i_1/I1 aes_core/u_IF/mer_IF_out[29]_i_1/I1 aes_core/u_IF/mer_IF_out[2]_i_1/I1 aes_core/u_IF/mer_IF_out[30]_i_1/I1 aes_core/u_IF/mer_IF_out[31]_i_1/I1 aes_core/u_IF/mer_IF_out[32]_i_1/I1 aes_core/u_IF/mer_IF_out[33]_i_1/I1 aes_core/u_IF/mer_IF_out[34]_i_1/I1 aes_core/u_IF/mer_IF_out[35]_i_1/I1 aes_core/u_IF/mer_IF_out[36]_i_1/I1 aes_core/u_IF/mer_IF_out[37]_i_1/I1 aes_core/u_IF/mer_IF_out[38]_i_1/I1 aes_core/u_IF/mer_IF_out[39]_i_1/I1 aes_core/u_IF/mer_IF_out[3]_i_1/I1 aes_core/u_IF/mer_IF_out[40]_i_1/I1 aes_core/u_IF/mer_IF_out[41]_i_1/I1 aes_core/u_IF/mer_IF_out[42]_i_1/I1 aes_core/u_IF/mer_IF_out[43]_i_1/I1 aes_core/u_IF/mer_IF_out[44]_i_1/I1 aes_core/u_IF/mer_IF_out[45]_i_1/I1 aes_core/u_IF/mer_IF_out[46]_i_1/I1 aes_core/u_IF/mer_IF_out[47]_i_1/I1 aes_core/u_IF/mer_IF_out[48]_i_1/I1 aes_core/u_IF/mer_IF_out[49]_i_1/I1 aes_core/u_IF/mer_IF_out[4]_i_1/I1 aes_core/u_IF/mer_IF_out[50]_i_1/I1 aes_core/u_IF/mer_IF_out[51]_i_1/I1 aes_core/u_IF/mer_IF_out[52]_i_1/I1 aes_core/u_IF/mer_IF_out[53]_i_1/I1 aes_core/u_IF/mer_IF_out[54]_i_1/I1 aes_core/u_IF/mer_IF_out[55]_i_1/I1 aes_core/u_IF/mer_IF_out[56]_i_1/I1 aes_core/u_IF/mer_IF_out[57]_i_1/I1 aes_core/u_IF/mer_IF_out[58]_i_1/I1 aes_core/u_IF/mer_IF_out[59]_i_1/I1 aes_core/u_IF/mer_IF_out[5]_i_1/I1 aes_core/u_IF/mer_IF_out[60]_i_1/I1 aes_core/u_IF/mer_IF_out[61]_i_1/I1 aes_core/u_IF/mer_IF_out[62]_i_1/I1 aes_core/u_IF/mer_IF_out[63]_i_1/I1 aes_core/u_IF/mer_IF_out[64]_i_1/I1 aes_core/u_IF/mer_IF_out[65]_i_1/I1 aes_core/u_IF/mer_IF_out[66]_i_1/I1 aes_core/u_IF/mer_IF_out[67]_i_1/I1 aes_core/u_IF/mer_IF_out[68]_i_1/I1 aes_core/u_IF/mer_IF_out[69]_i_1/I1 aes_core/u_IF/mer_IF_out[6]_i_1/I1 aes_core/u_IF/mer_IF_out[70]_i_1/I1 aes_core/u_IF/mer_IF_out[71]_i_1/I1 aes_core/u_IF/mer_IF_out[72]_i_1/I1 aes_core/u_IF/mer_IF_out[73]_i_1/I1 aes_core/u_IF/mer_IF_out[74]_i_1/I1 aes_core/u_IF/mer_IF_out[75]_i_1/I1 aes_core/u_IF/mer_IF_out[76]_i_1/I1 aes_core/u_IF/mer_IF_out[77]_i_1/I1 aes_core/u_IF/mer_IF_out[78]_i_1/I1 aes_core/u_IF/mer_IF_out[79]_i_1/I1 aes_core/u_IF/mer_IF_out[7]_i_1/I1 aes_core/u_IF/mer_IF_out[80]_i_1/I1 aes_core/u_IF/mer_IF_out[81]_i_1/I1 aes_core/u_IF/mer_IF_out[82]_i_1/I1 aes_core/u_IF/mer_IF_out[83]_i_1/I1 aes_core/u_IF/mer_IF_out[84]_i_1/I1 aes_core/u_IF/mer_IF_out[85]_i_1/I1 aes_core/u_IF/mer_IF_out[86]_i_1/I1 aes_core/u_IF/mer_IF_out[87]_i_1/I1 aes_core/u_IF/mer_IF_out[88]_i_1/I1 aes_core/u_IF/mer_IF_out[89]_i_1/I1 aes_core/u_IF/mer_IF_out[8]_i_1/I1 aes_core/u_IF/mer_IF_out[90]_i_1/I1 aes_core/u_IF/mer_IF_out[91]_i_1/I1 aes_core/u_IF/mer_IF_out[92]_i_1/I1 aes_core/u_IF/mer_IF_out[93]_i_1/I1 aes_core/u_IF/mer_IF_out[94]_i_1/I1 aes_core/u_IF/mer_IF_out[95]_i_1/I1 aes_core/u_IF/mer_IF_out[96]_i_1/I1 aes_core/u_IF/mer_IF_out[97]_i_1/I1 aes_core/u_IF/mer_IF_out[98]_i_1/I1 aes_core/u_IF/mer_IF_out[99]_i_1/I1 aes_core/u_IF/mer_IF_out[9]_i_1/I1}] -to [get_pins -hier -regexp $END_09]

# ---------------------------------------------------------------
# Path 10  |  MaxDelay: 1.3 ns  |  Start: 4 pins  |  End: 2 pins
# ---------------------------------------------------------------
set START_10                {aes_core/u_IF/rf_IF_outB_reg.*?/Q$}
set END_10_PHASE_OUT0       {aes_core/u_IF/u_IF_dx/phase_out0_reg.*?/D$}
set END_10_PHASE_OUT1       {aes_core/u_IF/u_IF_dx/phase_out1_reg.*?/D$}
set D_10  1.985

# PASS: through 3 pins
set_false_path -hold -from [get_pins -hier -regexp $START_10] -through [get_pins {aes_core/u_IF/u_IF_dx/phase_out0_i_1/I0 aes_core/u_IF/u_IF_dx/phase_out1_i_1/I0 aes_core/u_IF/u_IF_dx/i_inSel_data}] -to [get_pins -hier -regexp $END_10_PHASE_OUT0]
set_max_delay $D_10 -from [get_pins -hier -regexp $START_10] -through [get_pins {aes_core/u_IF/u_IF_dx/phase_out0_i_1/I0 aes_core/u_IF/u_IF_dx/phase_out1_i_1/I0 aes_core/u_IF/u_IF_dx/i_inSel_data}] -to [get_pins -hier -regexp $END_10_PHASE_OUT0]
set_false_path -hold -from [get_pins -hier -regexp $START_10] -through [get_pins {aes_core/u_IF/u_IF_dx/phase_out0_i_1/I0 aes_core/u_IF/u_IF_dx/phase_out1_i_1/I0 aes_core/u_IF/u_IF_dx/i_inSel_data}] -to [get_pins -hier -regexp $END_10_PHASE_OUT1]
set_max_delay $D_10 -from [get_pins -hier -regexp $START_10] -through [get_pins {aes_core/u_IF/u_IF_dx/phase_out0_i_1/I0 aes_core/u_IF/u_IF_dx/phase_out1_i_1/I0 aes_core/u_IF/u_IF_dx/i_inSel_data}] -to [get_pins -hier -regexp $END_10_PHASE_OUT1]

# ---------------------------------------------------------------
# Path 11  |  MaxDelay: 2.0 ns  |  Start: 4 pins  |  End: 128 pins
# ---------------------------------------------------------------
set START_11                {aes_core/u_IF/rf_IF_outB_reg.*?/Q$}
set END_11                  {aes_core/u_IF/mer_IF_out_reg.*?/D$}
set D_11  4.760

set_false_path -hold -from [get_pins -hier -regexp $START_11] -to [get_pins -hier -regexp $END_11]
set_max_delay $D_11 -from [get_pins -hier -regexp $START_11] -to [get_pins -hier -regexp $END_11]

# ---------------------------------------------------------------
# Path 12R  |  MaxDelay: 6.0 ns  |  Start: 4 pins  |  End: 292 pins
# ---------------------------------------------------------------
set START_12R               {aes_core/rf_outC_round_reg.*?/Q$}
set END_12R_RCON            {aes_core/u_KS/Rcon_reg.*?/D$}
set END_12R_ROUND           {aes_core/u_KS/round_reg.*?/D$}
set END_12R_STATE           {aes_core/u_KS/state_reg.*?/D$}
set D_12R                   6.0

set_false_path -hold -from [get_pins -hier -regexp $START_12R] -to [get_pins -hier -regexp $END_12R_RCON]
set_max_delay $D_12R -from [get_pins -hier -regexp $START_12R] -to [get_pins -hier -regexp $END_12R_RCON]
set_false_path -hold -from [get_pins -hier -regexp $START_12R] -to [get_pins -hier -regexp $END_12R_ROUND]
set_max_delay $D_12R -from [get_pins -hier -regexp $START_12R] -to [get_pins -hier -regexp $END_12R_ROUND]
set_false_path -hold -from [get_pins -hier -regexp $START_12R] -to [get_pins -hier -regexp $END_12R_STATE]
set_max_delay $D_12R -from [get_pins -hier -regexp $START_12R] -to [get_pins -hier -regexp $END_12R_STATE]

# ---------------------------------------------------------------
# Path 12K  |  MaxDelay: 6.0 ns  |  Start: 128 pins  |  End: 292 pins
# ---------------------------------------------------------------
set START_12K               {U_reg_aes/reg_crypt_key_crypt_reg.*?/Q$}
set END_12K_RCON            {aes_core/u_KS/Rcon_reg.*?/D$}
set END_12K_ROUND           {aes_core/u_KS/round_reg.*?/D$}
set END_12K_STATE           {aes_core/u_KS/state_reg.*?/D$}
set D_12K  10.588

set_false_path -hold -from [get_pins -hier -regexp $START_12K] -to [get_pins -hier -regexp $END_12K_RCON]
set_max_delay $D_12K -from [get_pins -hier -regexp $START_12K] -to [get_pins -hier -regexp $END_12K_RCON]
set_false_path -hold -from [get_pins -hier -regexp $START_12K] -to [get_pins -hier -regexp $END_12K_ROUND]
set_max_delay $D_12K -from [get_pins -hier -regexp $START_12K] -to [get_pins -hier -regexp $END_12K_ROUND]
set_false_path -hold -from [get_pins -hier -regexp $START_12K] -to [get_pins -hier -regexp $END_12K_STATE]
set_max_delay $D_12K -from [get_pins -hier -regexp $START_12K] -to [get_pins -hier -regexp $END_12K_STATE]

# ---------------------------------------------------------------
# Path 13K  |  MaxDelay: 1.2 ns  |  Start: 256 pins  |  End: 128 pins
# ---------------------------------------------------------------
set START_13K               {aes_core/u_KS/state_reg.*?/Q$}
set END_13K                 {aes_core/rj_out_key_reg.*?/D$}
set D_13K  1.893

set_false_path -hold -from [get_pins -hier -regexp $START_13K] -to [get_pins -hier -regexp $END_13K]
set_max_delay $D_13K -from [get_pins -hier -regexp $START_13K] -to [get_pins -hier -regexp $END_13K]

# ---------------------------------------------------------------
# Path 13R  |  MaxDelay: 1.2 ns  |  Start: 28 pins  |  End: 4 pins
# ---------------------------------------------------------------
set START_13R               {aes_core/u_KS/round_reg.*?/Q$}
set END_13R                 {aes_core/rj_out_round_reg.*?/D$}
set D_13R  1.713

set_false_path -hold -from [get_pins -hier -regexp $START_13R] -to [get_pins -hier -regexp $END_13R]
set_max_delay $D_13R -from [get_pins -hier -regexp $START_13R] -to [get_pins -hier -regexp $END_13R]

# ---------------------------------------------------------------
# Path 14  |  MaxDelay: 1.1 ns  |  Start: 128 pins  |  End: 128 pins
# ---------------------------------------------------------------
set START_14                {aes_core/u_IF/mer_IF_out_reg.*?/Q$}
set END_14                  {aes_core/rj_out_state_reg.*?/D$}
set D_14  1.415

set_false_path -hold -from [get_pins -hier -regexp $START_14] -to [get_pins -hier -regexp $END_14]
set_max_delay $D_14 -from [get_pins -hier -regexp $START_14] -to [get_pins -hier -regexp $END_14]

# ---------------------------------------------------------------
# Path 15  |  MaxDelay: 1.4 ns  |  Start: 260 pins  |  End: 260 pins
# ---------------------------------------------------------------
set START_15_KEY            {aes_core/rj_out_key_reg.*?/Q$}
set START_15_ROUND          {aes_core/rj_out_round_reg.*?/Q$}
set START_15_STATE          {aes_core/rj_out_state_reg.*?/Q$}
set END_15                  {aes_core/u_WHILE/u_WH_mx/out_data_reg.*?/D$}
set D_15  1.753

set_false_path -hold -from [get_pins -hier -regexp $START_15_KEY] -to [get_pins -hier -regexp $END_15]
set_max_delay $D_15 -from [get_pins -hier -regexp $START_15_KEY] -to [get_pins -hier -regexp $END_15]
set_false_path -hold -from [get_pins -hier -regexp $START_15_ROUND] -to [get_pins -hier -regexp $END_15]
set_max_delay $D_15 -from [get_pins -hier -regexp $START_15_ROUND] -to [get_pins -hier -regexp $END_15]
set_false_path -hold -from [get_pins -hier -regexp $START_15_STATE] -to [get_pins -hier -regexp $END_15]
set_max_delay $D_15 -from [get_pins -hier -regexp $START_15_STATE] -to [get_pins -hier -regexp $END_15]


