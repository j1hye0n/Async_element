module sel_a_not_b
#(
parameter DATA_WIDTH = `DATA_WIDTH
)
(
// input channel Data
input i_in_req,
output o_in_ack,
input [DATA_WIDTH-1:0] i_in_data,
// output channel Selector
output o_out_req,
input i_out_ack,
output o_out_selector
);
(*dont_touch="yes"*)wire [DATA_WIDTH/2-1:0] a, b;
/*
delay_element
#( .SIZE (`ADD_DELAY+1))
u_delay_not(
.i_d (i_in_req ),
.o_z (o_out_req )
);*/
assign #(`ADD_DELAY+1)o_out_req = i_in_req;
assign o_in_ack = i_out_ack;
assign {a, b} = i_in_data;
assign o_out_selector = (a!=b) ? 0:1;
endmodule
