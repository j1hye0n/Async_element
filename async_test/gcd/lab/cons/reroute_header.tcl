# ================================================================
# reroute_header.tcl (Auto-generated)
# ================================================================

# ----------------------------------------------------------------
# Path 01
# ----------------------------------------------------------------
set DP_START_01 {aes_core/u_WHILE/u_WH_mx/out_data_reg.*?/Q$}
set DP_END_01_OUTB {aes_core/u_WHILE/rf_WH_outB_reg.*?/D$}
set DP_END_01_OUTC {aes_core/u_WHILE/rf_WH_outC_reg.*?/D$}
set DP_START_01 {aes_core/u_WHILE/u_WH_mx/out_data_reg.*?/Q$}
set DP_END_01_OUTB {aes_core/u_WHILE/rf_WH_outB_reg.*?/D$}
set DP_END_01_OUTC {aes_core/u_WHILE/rf_WH_outC_reg.*?/D$}
set DP_D_01 2.060

set CP_D01 2.163
set CP_START01      {}
set CP_PASS01       {}
set CP_END01        {}

# ----------------------------------------------------------------
# Path 02
# ----------------------------------------------------------------
set DP_START_02 {aes_core/u_WHILE/rf_WH_outB_reg.*?/Q$}
set DP_END_02 {aes_core/u_WHILE/r_WH_out_reg.*?/D$}
set DP_START_02 {aes_core/u_WHILE/rf_WH_outB_reg.*?/Q$}
set DP_END_02 {aes_core/u_WHILE/r_WH_out_reg.*?/D$}
set DP_D_02 1.465

set CP_D02 1.538
set CP_START02      {}
set CP_PASS02       {}
set CP_END02        {}

# ----------------------------------------------------------------
# Path 03
# ----------------------------------------------------------------
set DP_START_03 {aes_core/u_WHILE/rf_WH_outB_reg.*?/Q$}
set DP_END_03_PHASE_OUT0 {aes_core/u_WHILE/u_WH_dx/phase_out0_reg.*?/D$}
set DP_END_03_PHASE_OUT1 {aes_core/u_WHILE/u_WH_dx/phase_out1_reg.*?/D$}
set DP_START_03 {aes_core/u_WHILE/rf_WH_outB_reg.*?/Q$}
set DP_END_03_PHASE_OUT0 {aes_core/u_WHILE/u_WH_dx/phase_out0_reg.*?/D$}
set DP_END_03_PHASE_OUT1 {aes_core/u_WHILE/u_WH_dx/phase_out1_reg.*?/D$}
set DP_D_03 2.113

set CP_D03 2.219
set CP_START03      {}
set CP_PASS03       {}
set CP_END03        {}

# ----------------------------------------------------------------
# Path 04
# ----------------------------------------------------------------
set DP_START_04 {aes_core/u_WHILE/r_WH_out_reg.*?/Q$}
set DP_END_04 {aes_core/u_WHILE/u_WH_mx/out_data_reg.*?/D$}
set DP_START_04 {aes_core/u_WHILE/r_WH_out_reg.*?/Q$}
set DP_END_04 {aes_core/u_WHILE/u_WH_mx/out_data_reg.*?/D$}
set DP_D_04 4.952

set CP_D04 5.200
set CP_START04      {}
set CP_PASS04       {}
set CP_END04        {}

# ----------------------------------------------------------------
# Path 05
# ----------------------------------------------------------------
set DP_START_05 {aes_core/u_WHILE/rf_WH_outC_reg.*?/Q$}
set DP_END_05_BUSY_DONE {aes_core/busy_done_reg.*?/D$}
set DP_END_05_DONE_OUT_STATE {aes_core/done_out_state_reg.*?/D$}
set DP_START_05 {aes_core/u_WHILE/rf_WH_outC_reg.*?/Q$}
set DP_END_05_BUSY_DONE {aes_core/busy_done_reg.*?/D$}
set DP_END_05_DONE_OUT_STATE {aes_core/done_out_state_reg.*?/D$}
set DP_D_05 2.290

set CP_D05 2.405
set CP_START05      {}
set CP_PASS05       {}
set CP_END05        {}

# ----------------------------------------------------------------
# Path 06
# ----------------------------------------------------------------
set DP_START_06 {aes_core/u_WHILE/rf_WH_outC_reg.*?/Q$}
set DP_END_06_OUTB_ROUND {aes_core/rf_outB_round_reg.*?/D$}
set DP_END_06_OUTB_STATE {aes_core/rf_outB_state_reg.*?/D$}
set DP_END_06_OUTC_ROUND {aes_core/rf_outC_round_reg.*?/D$}
set DP_START_06 {aes_core/u_WHILE/rf_WH_outC_reg.*?/Q$}
set DP_END_06_OUTB_ROUND {aes_core/rf_outB_round_reg.*?/D$}
set DP_END_06_OUTB_STATE {aes_core/rf_outB_state_reg.*?/D$}
set DP_END_06_OUTC_ROUND {aes_core/rf_outC_round_reg.*?/D$}
set DP_D_06 1.779

set CP_D06 1.868
set CP_START06      {}
set CP_PASS06       {}
set CP_END06        {}

# ----------------------------------------------------------------
# Path 07
# ----------------------------------------------------------------
set DP_START_07_OUTB_ROUND {aes_core/rf_outB_round_reg.*?/Q$}
set DP_START_07_OUTB_STATE {aes_core/rf_outB_state_reg.*?/Q$}
set DP_END_07_OUTB {aes_core/u_IF/rf_IF_outB_reg.*?/D$}
set DP_END_07_OUTC {aes_core/u_IF/rf_IF_outC_reg.*?/D$}
set DP_START_07_OUTB_ROUND {aes_core/rf_outB_round_reg.*?/Q$}
set DP_START_07_OUTB_STATE {aes_core/rf_outB_state_reg.*?/Q$}
set DP_END_07_OUTB {aes_core/u_IF/rf_IF_outB_reg.*?/D$}
set DP_END_07_OUTC {aes_core/u_IF/rf_IF_outC_reg.*?/D$}
set DP_D_07 4.532

set CP_D07 4.759
set CP_START07      {}
set CP_PASS07       {}
set CP_END07        {}

# ----------------------------------------------------------------
# Path 08
# ----------------------------------------------------------------
set DP_START_08 {aes_core/u_IF/rf_IF_outC_reg.*?/Q$}
set DP_END_08 {aes_core/u_IF/mer_IF_out_reg.*?/D$}
set DP_START_08 {aes_core/u_IF/rf_IF_outC_reg.*?/Q$}
set DP_END_08 {aes_core/u_IF/mer_IF_out_reg.*?/D$}
set DP_D_08 3.245

set CP_D08 3.407
set CP_START08      {}
set CP_PASS08       {}
set CP_END08        {}

# ----------------------------------------------------------------
# Path 09
# ----------------------------------------------------------------
set DP_START_09 {aes_core/u_IF/rf_IF_outC_reg.*?/Q$}
set DP_END_09 {aes_core/u_IF/mer_IF_out_reg.*?/D$}
set DP_START_09 {aes_core/u_IF/rf_IF_outC_reg.*?/Q$}
set DP_END_09 {aes_core/u_IF/mer_IF_out_reg.*?/D$}
set DP_D_09 3.245

set CP_D09 3.407
set CP_START09      {}
set CP_PASS09       {}
set CP_END09        {}

# ----------------------------------------------------------------
# Path 10
# ----------------------------------------------------------------
set DP_START_10 {aes_core/u_IF/rf_IF_outB_reg.*?/Q$}
set DP_END_10_PHASE_OUT0 {aes_core/u_IF/u_IF_dx/phase_out0_reg.*?/D$}
set DP_END_10_PHASE_OUT1 {aes_core/u_IF/u_IF_dx/phase_out1_reg.*?/D$}
set DP_START_10 {aes_core/u_IF/rf_IF_outB_reg.*?/Q$}
set DP_END_10_PHASE_OUT0 {aes_core/u_IF/u_IF_dx/phase_out0_reg.*?/D$}
set DP_END_10_PHASE_OUT1 {aes_core/u_IF/u_IF_dx/phase_out1_reg.*?/D$}
set DP_D_10 1.985

set CP_D10 2.084
set CP_START10      {}
set CP_PASS10       {}
set CP_END10        {}

# ----------------------------------------------------------------
# Path 11
# ----------------------------------------------------------------
set DP_START_11 {aes_core/u_IF/rf_IF_outB_reg.*?/Q$}
set DP_END_11 {aes_core/u_IF/mer_IF_out_reg.*?/D$}
set DP_START_11 {aes_core/u_IF/rf_IF_outB_reg.*?/Q$}
set DP_END_11 {aes_core/u_IF/mer_IF_out_reg.*?/D$}
set DP_D_11 4.760

# INFO: Path 11은 Control Path 제약을 생략합니다.

# ----------------------------------------------------------------
# Path 12R
# ----------------------------------------------------------------
set DP_START_12R {aes_core/rf_outC_round_reg.*?/Q$}
set DP_END_12R_RCON {aes_core/u_KS/Rcon_reg.*?/D$}
set DP_END_12R_ROUND {aes_core/u_KS/round_reg.*?/D$}
set DP_END_12R_STATE {aes_core/u_KS/state_reg.*?/D$}
set DP_START_12R {aes_core/rf_outC_round_reg.*?/Q$}
set DP_END_12R_RCON {aes_core/u_KS/Rcon_reg.*?/D$}
set DP_END_12R_ROUND {aes_core/u_KS/round_reg.*?/D$}
set DP_END_12R_STATE {aes_core/u_KS/state_reg.*?/D$}
set DP_D_12R 6.0

set CP_D12R 6.300
set CP_START12R     {}
set CP_PASS12R      {}
set CP_END12R       {}

# ----------------------------------------------------------------
# Path 12K
# ----------------------------------------------------------------
set DP_START_12K {U_reg_aes/reg_crypt_key_crypt_reg.*?/Q$}
set DP_END_12K_RCON {aes_core/u_KS/Rcon_reg.*?/D$}
set DP_END_12K_ROUND {aes_core/u_KS/round_reg.*?/D$}
set DP_END_12K_STATE {aes_core/u_KS/state_reg.*?/D$}
set DP_START_12K {U_reg_aes/reg_crypt_key_crypt_reg.*?/Q$}
set DP_END_12K_RCON {aes_core/u_KS/Rcon_reg.*?/D$}
set DP_END_12K_ROUND {aes_core/u_KS/round_reg.*?/D$}
set DP_END_12K_STATE {aes_core/u_KS/state_reg.*?/D$}
set DP_D_12K 10.588

set CP_D12K 11.117
set CP_START12K     {}
set CP_PASS12K      {}
set CP_END12K       {}

# ----------------------------------------------------------------
# Path 13K
# ----------------------------------------------------------------
set DP_START_13K {aes_core/u_KS/state_reg.*?/Q$}
set DP_END_13K {aes_core/rj_out_key_reg.*?/D$}
set DP_START_13K {aes_core/u_KS/state_reg.*?/Q$}
set DP_END_13K {aes_core/rj_out_key_reg.*?/D$}
set DP_D_13K 1.893

set CP_D13K 1.988
set CP_START13K     {}
set CP_PASS13K      {}
set CP_END13K       {}

# ----------------------------------------------------------------
# Path 13R
# ----------------------------------------------------------------
set DP_START_13R {aes_core/u_KS/round_reg.*?/Q$}
set DP_END_13R {aes_core/rj_out_round_reg.*?/D$}
set DP_START_13R {aes_core/u_KS/round_reg.*?/Q$}
set DP_END_13R {aes_core/rj_out_round_reg.*?/D$}
set DP_D_13R 1.713

set CP_D13R 1.799
set CP_START13R     {}
set CP_PASS13R      {}
set CP_END13R       {}

# ----------------------------------------------------------------
# Path 14
# ----------------------------------------------------------------
set DP_START_14 {aes_core/u_IF/mer_IF_out_reg.*?/Q$}
set DP_END_14 {aes_core/rj_out_state_reg.*?/D$}
set DP_START_14 {aes_core/u_IF/mer_IF_out_reg.*?/Q$}
set DP_END_14 {aes_core/rj_out_state_reg.*?/D$}
set DP_D_14 1.415

set CP_D14 1.486
set CP_START14      {}
set CP_PASS14       {}
set CP_END14        {}

# ----------------------------------------------------------------
# Path 15
# ----------------------------------------------------------------
set DP_START_15_KEY {aes_core/rj_out_key_reg.*?/Q$}
set DP_START_15_ROUND {aes_core/rj_out_round_reg.*?/Q$}
set DP_START_15_STATE {aes_core/rj_out_state_reg.*?/Q$}
set DP_END_15 {aes_core/u_WHILE/u_WH_mx/out_data_reg.*?/D$}
set DP_START_15_KEY {aes_core/rj_out_key_reg.*?/Q$}
set DP_START_15_ROUND {aes_core/rj_out_round_reg.*?/Q$}
set DP_START_15_STATE {aes_core/rj_out_state_reg.*?/Q$}
set DP_END_15 {aes_core/u_WHILE/u_WH_mx/out_data_reg.*?/D$}
set DP_D_15 1.753

set CP_D15 1.841
set CP_START15      {}
set CP_PASS15       {}
set CP_END15        {}

