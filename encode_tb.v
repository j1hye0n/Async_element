`include "encode.v"

module encode_2b_tb;
reg			en;
reg [0:1]	a;
wire [0:1]	a_1, a_0;
wire [0:3]	Y;

encode_2b u_encode_2b(
	.a		(a),
	.a_1	(a_1),
	.a_0	(a_0),
	.en		(en),
	.Y		(Y)
);

integer i;
initial begin
	for (i=0;i<50;i++) begin
		a = $urandom_range(0,3);
		en = 1;
		#10;
	end
	$finish;
end

// dump //
reg [8*32-1:0]	vcd_file;
initial begin
	if ($value$plusargs("vcd_file=%s",vcd_file)) begin
		$dumpfile(vcd_file);
		$dumpvars;
	end else begin
		$dumpfile("encode_2b_tb.vcd");
		$dumpvars;
	end
end
endmodule
