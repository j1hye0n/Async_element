module mux_wRSTN (
	input   a,
	input   b,
	input sel,
	input rst,
	output reg   q
);

always @(sel or rst) begin
	if (rst==1'b1) begin
		q=1'b0;
	end else begin
		if (sel==1'b0) begin
			q=b;
		end else begin
			q=a;
		end
	end
end
endmodule
