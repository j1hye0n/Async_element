/* 
* Writen by Jihyeon Jo
* At Sookmyung Women University
* Master's Student
* */
//`include "mux_wRSTN.v"
module lac(
	input i_lreq,
	input i_rst ,
	input i_rack,
	output reg click,
	output reg o_lack,
	output reg o_rreq,
	output reg sel
);
(* DONT_TOUCH="TRUE" *) wire delay;
//wire sel;
//wire i_lack;
wire focus;
always @(i_rst or i_lreq or i_rack) begin
	sel =~(i_rack^o_rreq);
end

mux_wRSTN u_mux(
	.a (i_lreq),
	.b (o_lack),
	.rst (i_rst),
	.q (focus),
	.sel (sel)
);
//assign i_lack = o_lack;
always @(i_lreq or i_rack) begin
	o_rreq = focus;
	o_lack=o_rreq;
end
(* DONT_TOUCH="TRUE" *)
LUT1 #(.INIT(2'b10)) u_delay (
	.O (delay),
	.I0 (o_rreq)
);
always @(i_rst or i_lreq or i_rack) begin
	click=o_rreq^delay;
end
endmodule
