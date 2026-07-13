module join_type
#(
parameter PHASE_INIT = 0
)
(
input i_rstn,
// UPSTREAM channels
input i_inA_req,
output o_inA_ack,
input i_inB_req,
output o_inB_ack,
// DOWNSTREAM channel
output o_outC_req,
input i_outC_ack
);
(*dont_touch="yes"*)wire connect, click;
(*dont_touch="yes"*)reg phase;
assign connect = i_outC_ack;
assign o_inA_ack = connect;
assign o_inB_ack = connect;
assign #(`AND3_DELAY+`OR2_DELAY)click =
(i_inA_req&i_inB_req&(!phase))|((!i_inA_req)&(!i_inB_req)&phase);
always @(posedge click or negedge i_rstn) begin
if (!i_rstn) begin
phase <= PHASE_INIT;
end else begin
phase <= #(`REG_CQ_DELAY) !phase;
end
end
assign o_outC_req = phase;
endmodule
