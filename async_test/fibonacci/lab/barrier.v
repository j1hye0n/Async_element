module barrier
(
input i_start,
output o_in_ack,
input i_in_req,
input i_out_ack,
output o_out_req
);
assign o_in_ack = i_out_ack;
assign o_out_req = i_in_req&i_start;
endmodule
