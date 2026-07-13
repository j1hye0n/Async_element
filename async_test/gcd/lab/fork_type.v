module fork_type
#(
parameter PHASE_INIT = 0
)
(
input i_rstn,
// Input channel
input i_inA_req,
output o_inA_ack,
// Output channel 1
output o_outB_req,
input i_outB_ack,
// Output channel 2
output o_outC_req,
input i_outC_ack
);
(*dont_touch="yes"*)wire click;
(*dont_touch="yes"*)reg phase;
/*initial begin // only availabe in simul
phase = PHASE_INIT;
end
*/
assign o_outB_req = i_inA_req;
assign o_outC_req = i_inA_req;
assign o_inA_ack = phase;
assign #(`AND3_DELAY+`OR2_DELAY)click =
(i_outC_ack&i_outB_ack&(!phase))|((!i_outC_ack)&(!i_outB_ack)&phase);
always @(posedge click or negedge i_rstn) begin
if (!i_rstn) begin
phase <= PHASE_INIT;
end else begin
phase <= #(`REG_CQ_DELAY) !phase;
end
end
endmodule
