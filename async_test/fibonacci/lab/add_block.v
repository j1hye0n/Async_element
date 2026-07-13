`include "defs.v"

module add_block
#(
parameter DATA_WIDTH = `DATA_WIDTH
)
(
	// input channel
	input i_in_req,
	output o_in_ack,
	// output channel
	output o_out_req,
	input i_out_ack,
	input [DATA_WIDTH-1:0] i_inA_data,
	input [DATA_WIDTH-1:0] i_inB_data,
	output [DATA_WIDTH-1:0] o_outC_data
);
(*dont_touch="yes"*)reg connect=0;

always @(*) begin
	connect <= i_out_ack;
end
delay_element
#( .SIZE (`ADD_DELAY ))
u_delay_req(
	.i_d (i_in_req ),
	.o_z (o_out_req )
);

assign #(`ADDER_DELAY)o_outC_data = i_inA_data+i_inB_data;
assign o_in_ack = connect;

endmodule
