`include	"c_element.v"

module	c_element_tb;
reg		a;
reg		b;
reg		rst_n;
wire	out;

c_element	u_c_element(
	.a		(a),
	.b		(b),
	.rst_n	(rst_n),
	.out	(out)
);

/* 4 phase simulation */
integer i, rand_val;
initial begin
        a = 0; b = 0; rst_n=0;
		#5 rst_n=1;
        #10;

        $display("");
		$display("Random value");
		
		for (i=0; i<50; i++) begin
			rand_val = $urandom_range(0,2);
			case (rand_val)
				0: begin a=0; b=0; end
				1: begin a=1; b=0; end
				2: begin a=0; b=1; end
			endcase
			#10;
		end
        $finish;
    end

reg	[8*32-1:0]	vcd_file;
initial begin
	if ($value$plusargs("vcd_file=%s", vcd_file)) begin
		$dumpfile(vcd_file);
		$dumpvars;
	end else begin
		$dumpfile("c_element_tb.vcd");
		$dumpvars;
	end
end

endmodule
