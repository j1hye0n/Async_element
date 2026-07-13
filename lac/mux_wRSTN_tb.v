/*
* Writen by Jihyeon Jo
* At Sookmyung Women University
* Master's student
* */

// `include "mux_wRSTN.v"

module mux_wRSTN_tb;
wire q;
reg a ;
reg b ;
reg sel;
reg rst;

mux_wRSTN u_mux_wRSTN(
	.a (a),
	.b (b),
	.sel (sel),
	.rst (rst),
	.q (q)
);

integer i;
initial begin
	a = 1'b1;
	b = 1'b0;
	#10;
	$display("a=6, b=1");

	for (i=0;i<50;i=i+1) begin
		rst = 0;
		sel = $urandom_range(0,1);
		#5;

	//	rst = 1;
	//	sel = $urandom_range(0,1);
	//	#5;
	end
	$finish;
end

reg [8*32-1:0] vcd_file;
initial begin 
	if ($value$plusargs("vcd_file=%s", vcd_file)) begin
		$dumpfile(vcd_file);
		$dumpvars;
	end else begin
		$dumpfile("mux_wRSTN_tb.vcd");
		$dumpvars;
	end
end
endmodule
