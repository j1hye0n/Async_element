module qdi_pipeline(
	input			true,
	input			false,
	input			i_ack,
	input			rst_n,
	output reg		o_t,
	output reg		o_f,
	output			o_ack
	);

	always @(*) begin
		if ( ~i_ack == 1'b1 && true == 1'b1) begin
			o_t = 1'b1;
		end else if (~i_ack == 1'b0 && true == 1'b0) begin
			o_t = 1'b0;
		end
		if (~i_ack==1'b1 && false == 1'b1) begin
			o_f = 1'b1;
			end else if (~i_ack == 1'b0 && false == 1'b0) begin
			o_f = 1'b0;
		end
	end 

	assign o_ack = (o_t || o_f);
endmodule
