`include "qdi_pipeline.v"

module qdi_pipeline_tb;
reg		true;
reg		false;
reg		i_ack;
reg		rst_n;
wire	o_t;
wire	o_f;
wire	o_ack;

qdi_pipeline	u_qdi_pipeline(
	.true		(true),
	.false		(false),
	.i_ack		(i_ack),
	.rst_n		(rst_n),
	.o_t		(o_t),
	.o_f		(o_f),
	.o_ack		(o_ack)
);

always @(o_t || o_f) begin
	if (o_t == 1'b1 || o_f == 1'b1) begin
		#2; i_ack <= 1'b1;
	end else begin
		#2; i_ack <= 1'b0;
	end
end

/*4 phase simulation*/
integer i,rand_val;
initial begin
	$display("===== QDI PIPELINE =====");
	true=0; false=0; i_ack=0; rst_n=0;
	#5; rst_n=1;
	#10;

	for (i=0;i<100;i++) begin
		rand_val = $urandom_range(1,2);
		if ( rand_val==1) begin
			true=1; false=0;
		end else begin
			true = 0; false=1;
		end
		wait (o_ack==1);
		#5;

		true = 0; false =0;
		wait(o_ack==0);
		#5;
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
		$dumpfile("qdi_pipeline_tb.vcd");
		$dumpvars;
	end
end
endmodule
