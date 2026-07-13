# ================================================================
# click_topology.tcl - 경로 관계 정의만 (핀 탐색은 안함)
# ================================================================
set click_nets {
    wh_mx_click     {aes_core/u_WHILE/u_WH_mx/click$}
    wh_rf_click     {aes_core/u_WHILE/rf_WH_click$}
    wh_r_click      {aes_core/u_WHILE/r_WH_click$}
    wh_dx_req_click {aes_core/u_WHILE/u_WH_dx/click_req$}
    done_click      {aes_core/done_click$}
    rf_click        {aes_core/rf_click$}
    if_rf_click     {aes_core/u_IF/rf_IF_click$}
    if_dx_req_click {aes_core/u_IF/u_IF_dx/click_req$}
    if_mer_click    {aes_core/u_IF/mer_IF_click$}
    ks_r_click      {aes_core/u_KS/ks_click$}
    rj_click        {aes_core/rj_click$}
}

set path_defs {
    {01     wh_mx_click           wh_rf_click       1.2   ""}
    {02     wh_rf_click:outB      wh_r_click        0.8   ""}
    {03     wh_rf_click:outB      wh_dx_req_click   0.8   "net:aes_core/u_WHILE/u_WH_dx/i_inSel_data"}
    {04     wh_r_click            wh_mx_click       1.3   ""}
    {05     wh_rf_click:outC      done_click        1.0   ""}
    {06     wh_rf_click:outC      rf_click          1.0   ""}
    {07     rf_click:outB         if_rf_click       2.9   ""}
    {08     if_rf_click:outC      if_mer_click      2.9  "net:aes_core/u_IF/mxc_out_d"}
    {09     if_rf_click:outC      if_mer_click      1.2  "net:aes_core/u_IF/pass_out_d"}
    {10     if_rf_click:outB      if_dx_req_click   1.3   "net:aes_core/u_IF/u_IF_dx/i_inSel_data"}
    {11     if_rf_click:outB      if_mer_click      2.0   ""}
    {12r    rf_click:outC         ks_r_click     6.0  ""}
    {12k  "ext:U_reg_aes/reg_crypt_key_crypt_reg.*?/Q$"
                                ks_r_click     6.0  ""}
    {13k  ks_r_click:state[255:128]      rj_click:key       1.2   ""}
    {13r  ks_r_click:round               rj_click:round     1.2   ""}
    {14   if_mer_click          rj_click:state      1.1   ""}
    {15   rj_click              wh_mx_click         1.4   ""}
}
