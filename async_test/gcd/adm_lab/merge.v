module merge
#(
parameter PHASE_INIT_A=0,
parameter PHASE_INIT_B=0,
parameter PHASE_INIT_C=0)
(
input i_rstn,
input i_inA_req,
output o_inA_ack,
input[`DATA_WIDTH-1:0] i_inA_data,
input i_inB_req,
output o_inB_ack,
input[`DATA_WIDTH-1:0] i_inB_data,
output o_outC_req,
input i_outC_ack,
output[`DATA_WIDTH-1:0] o_outC_data);
(*dont_touch="yes"*)reg phase_a, phase_b, phase_c;
(*dont_touch="yes"*)wire inA_token,inB_token;
(*dont_touch="yes"*)wire click;
wire outC_bubble;
reg[`DATA_WIDTH-1:0] data_reg;
wire[`DATA_WIDTH-1:0] data_sig;
assign #(`XOR_DELAY)inA_token = i_inA_req^phase_a;
assign #(`XOR_DELAY)inB_token = i_inB_req^phase_b;
assign #(`XOR_DELAY)outC_bubble = !(phase_c^i_outC_ack);
assign #(`OR2_DELAY)click = inA_token|inB_token;
assign data_sig= inA_token? i_inA_data: (inB_token? i_inB_data :0);
always @(posedge click or negedge i_rstn) begin
if(!i_rstn) begin
phase_c <= PHASE_INIT_C;
data_reg <=0;
end else begin
phase_c <= #(`REG_CQ_DELAY)!phase_c;
data_reg <= data_sig;
end
end
always @(posedge outC_bubble or negedge i_rstn) begin
if(!i_rstn) begin
phase_a <= PHASE_INIT_A;
phase_b <= PHASE_INIT_B;
end else begin
phase_a <= #(`REG_CQ_DELAY)i_inA_req;
phase_b <= #(`REG_CQ_DELAY)i_inB_req;
end
end
assign o_outC_data= data_reg;
assign o_outC_req= phase_c;
assign o_inA_ack= phase_a;
assign o_inB_ack= phase_b;
endmodule
