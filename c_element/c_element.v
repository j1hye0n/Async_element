module c_element(
	input			a,
	input			b,
	input			rst_n,
	output	reg		out
);

always @(*) begin
	if (!rst_n) begin
		out <= 1'b0;
	end
	if (a==1'b1 && b==1'b1)
		out <= 1'b1;
	else if (a==1'b0 && b==1'b0)
		out <= 1'b0;
	end
endmodule
