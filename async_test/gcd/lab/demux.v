module demux
#(
parameter PHASE_INIT_A = 0,
parameter PHASE_INIT_B = 0,
parameter PHASE_INIT_C = 0)
(
input i_rstn,
input i_inA_req,
input [`DATA_WIDTH-1:0] i_inA_data,
output o_inA_ack,
input i_inSel_req,
output o_inSel_ack,
input i_selector,
output o_outB_req,
output [`DATA_WIDTH-1:0] o_outB_data,
input i_outB_ack,
output o_outC_req,
output [`DATA_WIDTH-1:0] o_outC_data,
input i_outC_ack
);
reg phase_a;
wire click_req, click_ack;
reg phase_b;
reg phase_c;
assign o_inSel_ack = phase_a;
assign o_inA_ack = phase_a;
assign o_outB_req = phase_b;
assign o_outB_data = i_inA_data;
assign o_outC_req = phase_c;
assign o_outC_data = i_inA_data;
assign #(`ANDOR3_DELAY+`NOT1_DELAY)click_req = (i_inSel_req&(!phase_a)&i_inA_req) | ((!i_inSel_req)&phase_a&(!i_inA_req));
assign #(`AND2_DELAY+`XOR_DELAY+`NOT1_DELAY)click_ack = (!(i_outB_ack^phase_b)) & (!(i_outC_ack^phase_c));
always @(posedge click_req or negedge i_rstn) begin
if(!i_rstn) begin
phase_b <= PHASE_INIT_B;
phase_c <= PHASE_INIT_C;
end else begin
phase_b <= #(`REG_CQ_DELAY)phase_b^i_selector;
phase_c <= #(`REG_CQ_DELAY)phase_c^(!i_selector);
end
end
always @(posedge click_ack or negedge i_rstn) begin
if(!i_rstn) begin
phase_a <= PHASE_INIT_A;
end else begin
phase_a <= #(`REG_CQ_DELAY)!phase_a;
end
end
endmodule
