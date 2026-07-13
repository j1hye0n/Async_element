module mux
#(
parameter DATA_WIDTH = `DATA_WIDTH,
parameter PHASE_INIT_A = 0,
parameter PHASE_INIT_B = 0,
parameter PHASE_INIT_C = 0,
parameter PHASE_INIT_SEL = 0)
(
input i_rstn,
input i_inA_req,
input [DATA_WIDTH-1:0] i_inA_data,
output o_inA_ack,
input i_inB_req,
input [DATA_WIDTH-1:0] i_inB_data,
output o_inB_ack,
output o_outC_req,
output [DATA_WIDTH-1:0] o_outC_data,
input i_outC_ack,
input i_inSel_req,
output o_inSel_ack,
input i_selector);
(*dont_touch="yes"*)reg phase_c, phase_sel;
wire inSel_token;
(*dont_touch="yes"*)reg phase_a, phase_b;
(*dont_touch="yes"*)wire click_req, click_ack;
wire inA_token, inB_token;
assign o_inSel_ack = phase_sel;
assign o_outC_req = phase_c;
assign o_outC_data = i_selector ? i_inA_data:i_inB_data;
assign o_inA_ack = phase_a;
assign o_inB_ack = phase_c;
assign #(`XOR_DELAY)inA_token = phase_a^i_inA_req;
assign #(`XOR_DELAY)inB_token = phase_b^i_inB_req;
assign #(`XOR_DELAY)inSel_token = phase_sel^i_inSel_req;
assign #(`AND2_DELAY+`OR2_DELAY)click_req = (inA_token&inSel_token&i_selector)|(inB_token&inSel_token&(!i_selector));
assign #(`XOR_DELAY)click_ack = !(phase_c^i_outC_ack);
always @(posedge click_req or negedge i_rstn) begin
if (!i_rstn) begin
phase_c <= PHASE_INIT_C;
end else begin
phase_c <= #(`REG_CQ_DELAY)!phase_c;
end
end
always @(posedge click_ack or negedge i_rstn) begin
if (!i_rstn) begin
phase_a <= PHASE_INIT_A;
phase_b <= PHASE_INIT_B;
phase_sel <= PHASE_INIT_SEL;
end else begin
phase_a <= #(`REG_CQ_DELAY)phase_a^i_selector;
phase_b <= #(`REG_CQ_DELAY)phase_b^(!i_selector);
phase_sel <= #(`REG_CQ_DELAY)i_inSel_req;
end
end
endmodule
