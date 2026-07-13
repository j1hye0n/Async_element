
module reg_fork 
#(
	parameter	PHASE_INIT_A	= 1'b0,
	parameter	PHASE_INIT_B	= 1'b0,
	parameter	PHASE_INIT_C	= 1'b0
)
(
	input						i_rstn,
	
	input						i_inA_req,
	output						o_inA_ack,
	
	output						o_outB_req,
	input						i_outB_ack,
	output						o_outC_req,
	input						i_outC_ack,
	
	output                     	o_click
);
	//////////////////////////// internal signal ////////////////////////////
	(*dont_touch="yes"*)wire	inA_xor, outB_xnor, outC_xnor;
	(*dont_touch="yes"*)wire	click;
	(*dont_touch="yes"*)reg		phase_a, phase_b, phase_c;
    
	//////////////////////////// click assign ////////////////////////////
	assign    #(`XOR_DELAY)inA_xor 	= phase_a ^ i_inA_req;
	assign    #(`XOR_DELAY)outB_xnor = !(phase_b ^ i_outB_ack);
	assign    #(`XOR_DELAY)outC_xnor = !(phase_c ^ i_outC_ack);
	
	assign    #(`AND3_DELAY)click = inA_xor && outB_xnor && outC_xnor;
	
	//////////////////////////// click ////////////////////////////
	always @(posedge click or negedge i_rstn) begin
		if (!i_rstn) begin
			phase_a		<= PHASE_INIT_A;
			phase_b		<= PHASE_INIT_B;
			phase_c		<= PHASE_INIT_C;
		end else begin
			phase_a		<= #(`REG_CQ_DELAY)!phase_a;
			phase_b		<= #(`REG_CQ_DELAY)!phase_b;
			phase_c		<= #(`REG_CQ_DELAY)!phase_c;
		end
	end

	//////////////////////////// output assign ////////////////////////////
	assign o_click = click;
    
	assign	o_inA_ack	= phase_a;
	assign	o_outB_req	= phase_b;
	assign	o_outC_req	= phase_c;

endmodule