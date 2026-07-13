module reg_fork
#(
	parameter DATA_WIDTH= `DATA_WIDTH,
	parameter VALUE=0,
	parameter PHASE_INIT_A=0,
	parameter PHASE_INIT_B=0,
	parameter PHASE_INIT_C=0
) (
	input i_rstn,
	//input channel
	input i_inA_req,
	input [DATA_WIDTH-1:
	0] i_inA_data,
	output o_inA_ack,
	// output channel 1
	output o_outB_req,
	output [DATA_WIDTH-1:0] o_outB_data,
	input i_outB_ack,
	// output channel 2
	output o_outC_req,
	output [DATA_WIDTH-1:0] o_outC_data,
	input i_outC_ack
);
(*dont_touch="yes"*)wire click;
(*dont_touch="yes"*)reg phase_a, phase_b, phase_c;
(*dont_touch="yes"*)reg [DATA_WIDTH-1:0] data_reg;
wire outB_bubble, outC_bubble, inA_token;
assign #(`XOR_DELAY)inA_token = i_inA_req^phase_a;
assign #(`XOR_DELAY+`NOT1_DELAY)outB_bubble = !(phase_b^i_outB_ack);
assign #(`XOR_DELAY+`NOT1_DELAY)outC_bubble = !(phase_c^i_outC_ack);
assign #(`AND3_DELAY)click = inA_token&outB_bubble&outC_bubble;

always @(posedge click or negedge i_rstn) begin
	if(!i_rstn) begin
		phase_a <= PHASE_INIT_A;
		phase_b <= PHASE_INIT_B;
		phase_c <= PHASE_INIT_C;
		data_reg <= VALUE[DATA_WIDTH-1:0];
	end else begin
		phase_a <= #(`REG_CQ_DELAY)!phase_a;
		phase_b <= #(`REG_CQ_DELAY)!phase_b;
		phase_c <= #(`REG_CQ_DELAY)!phase_c;
		data_reg <= #(`REG_CQ_DELAY)i_inA_data;
	end
end
assign o_inA_ack= phase_a;
assign o_outB_req= phase_b;
assign o_outC_req= phase_c;
assign o_outB_data= data_reg;
assign o_outC_data= data_reg;
endmodule
