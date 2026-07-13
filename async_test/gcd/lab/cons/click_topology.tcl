# ================================================================
# click_topology.tcl
# ================================================================
set click_nets {
    mux_click_req       {u_MX0/click_req$}
    mux_click_ack       {u_MX0/click_ack$}
    r_click             {u_R0/click$}
    demux0_click_req    {u_DX0/click_req$}
    demux0_click_ack    {u_DX0/click_ack$}
    demux1_click_req    {u_DX1/click_req$}
    demux1_click_ack    {u_DX1/click_ack$}
    rf0_click           {u_RF0/click$}
    rf1_click           {u_RF1/click$}
    merge_click         {u_MER0/click$}
}

# ================================================================
# path_defs 작성 규칙:
#   {path_id   FROM_click[:filter]   TO_click[:filter]   delay   "pass_hint"}
#
#   filter 종류:
#     :data   → data_reg_reg만 선택 (데이터 path)
#     :phase  → phase_x_reg만 선택 (제어 path)
#     없음    → 전체
# ================================================================
set path_defs {
    {01  mux_click_ack         r_click		   		1.0  ""}
    {02  r_click:data          mux_click_req   		1.0  ""}
    {03  mux_click_ack         demux0_click_req  	1.0  ""}
    {04  mux_click_ack         demux1_click_req  	1.0  ""}
    {05  demux0_click_req      rf0_click:data  		1.0  ""}
    {06  demux1_click_req      rf1_click:data  		1.0  ""}
    {07  rf0_click:data        merge_click:data  	1.0  ""}
    {08  rf1_click:data        merge_click:data  	1.0  ""}
    {09  merge_click:data      mux_click_ack   		1.0  ""}
}
