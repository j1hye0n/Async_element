`include "defs.v"
module a_minus_b
#(
parameter DATA_WIDTH
= `DATA_WIDTH
)(
// input channel
input i_in_req
,
output o_in_ack
,
input [DATA_WIDTH
-
1
:
0] i_data_ab
,
// output channel
output o_out_req
,
input i_out_ack
,
output [DATA_WIDTH
-
1
:
0] o_result
);
wire [DATA_WIDTH
/
2
-
1
:
0] a, b;
wire [DATA_WIDTH
/
2
-
1
:
0] result0;
/*
delay_element
#( .SIZE (`ADD_DELAY))
u_delay_minus0( .i_d (i_in_req ), .o_z (o_out_req )
);
*/
assign #(`ADD_DELAY
)o_out_req = i_in_req
;
assign o_in_ack
= i_out_ack
;
assign {a, b}
= i_data_ab
;
assign #(`ADDER_DELAY
)result0 =
a
-
b
;
assign o_result
= {result0, b};
endmodule
