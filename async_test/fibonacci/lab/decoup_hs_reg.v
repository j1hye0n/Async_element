`include "defs.v"
module decoup_hs_reg
#(
	parameter DATA_WIDTH = `DATA_WIDTH,
	parameter VALUE = 0,
	parameter PHASE_INIT_IN = 0,
	parameter PHASE_INIT_OUT = 0
)
(
	input i_rstn,
	// input channel
	output o_in_ack,
	input i_in_req,
	input [DATA_WIDTH-1:0] i_in_data,
	// output channel
	output o_out_req,
	output [DATA_WIDTH-1:0] o_out_data,
	input i_out_ack
);

(*dont_touch="yes"*)reg phase_in, phase_out;
(*dont_touch="yes"*)reg [DATA_WIDTH-1:0] data_sig;
(*dont_touch="yes"*)wire click;
assign o_out_req = phase_out;
assign o_in_ack = phase_in;
assign o_out_data = data_sig;
assign #(`AND2_DELAY+`XOR_DELAY)click = (i_in_req^phase_in)&(~(i_out_ack^phase_out));

always @(posedge click or negedge i_rstn)begin
	if (!i_rstn)begin
		phase_in <= PHASE_INIT_IN;
		phase_out <= PHASE_INIT_OUT;
		data_sig <= VALUE[DATA_WIDTH-1:0];
	end else begin
		phase_in <= #(`REG_CQ_DELAY)~phase_in;
		phase_out <= #(`REG_CQ_DELAY)~phase_out;
		data_sig <= #(`REG_CQ_DELAY)i_in_data;
		end
	end
endmodule
