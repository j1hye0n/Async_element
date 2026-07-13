module encode_1b(
		input 				a,
		input				en,
		output 		 		a_t,
		output 		 		a_f,
		output 		[1:0]	Y
	);

	assign a_t = a&en;
	assign a_f = ~a&en;

	assign Y= {a_t,a_f};

endmodule

module encode_2b(
	input	[1:0]		a,
	input				en,
	output  	[1:0]	a_1,
	output  	[1:0]	a_0,
	output 		[3:0]	Y
);

	assign a_1 = en ? {a[1], ~a[1]} : 2'b00;
	assign a_0 = en ? {a[0],~a[0]} : 2'b00;
	assign Y= {a_1,a_0};
endmodule
