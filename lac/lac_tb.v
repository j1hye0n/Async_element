/* 
* Writen by Jihyeon Jo
* At Sookmyung Women University
* Master's Student
* */
//`include "lac.v"
module lac_tb;
wire click ;
wire o_lack;
reg i_lreq;
reg i_lack;
reg i_rack;
reg i_rst;
wire o_rreq;
wire sel;

lac u_lac(
    .o_lack(o_lack),
    .i_lreq(i_lreq),
    .i_rst(i_rst),
	.i_rack(i_rack),
    .o_rreq(o_rreq),
	.click (click),
	.sel (sel)
);

integer i;
initial begin
	i_lreq=0; i_lack=0; i_rst =0; i_rack=0;
	i_rst=1 ;
	#10;
	$display("test the LAC");

	for (i=0;i<50;i=i+1) begin
		#5;
		
		i_rst=0;
		i_lreq=1;
		#15;

		i_rack=1;
		#15;
		i_lreq=0;
		#15;
		
		i_rack=0;
		#5;
	end
	i_rst=1;
	$finish;
end

// --------------------------------------------------
//	Dump VCD
// --------------------------------------------------
	reg	[8*32-1:0]	vcd_file;
	initial begin
		if ($value$plusargs("vcd_file=%s", vcd_file)) begin
			$dumpfile(vcd_file);
			$dumpvars;
		end else begin
			$dumpfile("lac_tb.vcd");
			$dumpvars;
		end
	end

endmodule
