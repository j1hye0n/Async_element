`include "defs.v"


module fibonacci
(
	output [`DATA_WIDTH-1:0]   o_RESULT,
	output                     o_out_req,
	input                      i_out_ack,
	input                      i_start,
	input                      i_rstn
);


(*DONT_TOUCH="yes"*)wire        r0_out_req, r0_out_ack, r0_click;
(*DONT_TOUCH="yes"*)wire        rf0_outB_req, rf0_outB_ack;
(*DONT_TOUCH="yes"*)wire        rf0_outC_req, rf0_outC_ack;
(*DONT_TOUCH="yes"*)wire        rf0_click;
(*DONT_TOUCH="yes"*)wire        rf1_outB_req, rf1_outB_ack;
(*DONT_TOUCH="yes"*)wire        rf1_outC_req, rf1_outC_ack;
(*DONT_TOUCH="yes"*)wire        rf1_click;
(*DONT_TOUCH="yes"*)wire        barr_out_req, barr_out_ack;
(*DONT_TOUCH="yes"*)wire        j0_out_req, j0_out_ack;
(*DONT_TOUCH="yes"*)wire        cl0_out_req, cl0_out_ack;


reg [`DATA_WIDTH-1:0]   r0_out;
reg [`DATA_WIDTH-1:0]   rf0_outB, rf0_outC;
reg [`DATA_WIDTH-1:0]   rf1_outB, rf1_outC;

	
/////////////////////////////// REG-Fork Type ////////////////////////////
(*KEEP_HIERARCHY="yes"*)reg_fork    
#(.PHASE_INIT_A(0), .PHASE_INIT_B(1), .PHASE_INIT_C(1))
u_RF0(
    .i_inA_req  (r0_out_req               ),
    .o_inA_ack  (r0_out_ack               ),
    .o_outB_req (rf0_outB_req               ),
    .i_outB_ack (rf0_outB_ack               ),
    .o_outC_req (rf0_outC_req               ),
    .i_outC_ack (rf0_outC_ack               ),
    .i_rstn     (i_rstn         ),
    .o_click    (rf0_click      ));
    
 always @(posedge rf0_click or negedge i_rstn) begin
    if (!i_rstn) begin
        rf0_outB    <=  1;
        rf0_outC    <=  1;
    end else begin
        rf0_outB    <=  #(`REG_CQ_DELAY)r0_out;
        rf0_outC    <=  #(`REG_CQ_DELAY)r0_out;
    end
end
    
/////////////////////////////// REG-Fork Type ////////////////////////////
(*KEEP_HIERARCHY="yes"*)reg_fork    
#(.PHASE_INIT_A(0), .PHASE_INIT_B(0), .PHASE_INIT_C(1))
u_RF1(
    .i_inA_req  (rf0_outB_req               ),
    .o_inA_ack  (rf0_outB_ack               ),
    .o_outB_req (rf1_outB_req               ),
    .i_outB_ack (rf1_outB_ack               ),
    .o_outC_req (rf1_outC_req               ),
    .i_outC_ack (rf1_outC_ack               ),
    .i_rstn     (i_rstn         ),
    .o_click    (rf1_click      ));
    
always @(posedge rf1_click or negedge i_rstn) begin
    if (!i_rstn) begin
        rf1_outB    <=  0;
        rf1_outC    <=  0;
    end else begin
        rf1_outB    <=  #(`REG_CQ_DELAY)rf0_outB;
        rf1_outC    <=  #(`REG_CQ_DELAY)rf0_outB;
    end
end

/////////////////////////////// Barrier For Start ////////////////////////////
(*KEEP_HIERARCHY="yes"*)barrier
u_Barrier(
    .i_start   (i_start        ),
	.i_in_req  (rf1_outC_req               ),
	.o_in_ack  (rf1_outC_ack               ),
	.o_out_req (barr_out_req               ),
	.i_out_ack (barr_out_ack               ));
	
	
/////////////////////////////// Join Type ////////////////////////////

(*KEEP_HIERARCHY="yes"*)join_type 
#(.PHASE_INIT_OUT (0))
u_J0(
	.i_inA_req (rf0_outC_req               ),
	.o_inA_ack (rf0_outC_ack               ),
	.i_inB_req (barr_out_req               ),
	.o_inB_ack (barr_out_ack               ),
	.o_outC_req (j0_out_req                ),
	.i_outC_ack (j0_out_ack                ),
	.i_rstn     (i_rstn                    ));

assign cl0_out_req = j0_out_req;
assign j0_out_ack  = cl0_out_ack;

/////////////////////////////// REG Type ////////////////////////////
(*KEEP_HIERARCHY="yes"*)decoup_hs_reg 
#(.PHASE_INIT_IN (0),.PHASE_INIT_OUT (0))
u_R0(
    .i_in_req   (cl0_out_req               ),
    .o_in_ack   (cl0_out_ack               ),
    .o_out_req  (r0_out_req               ),
    .i_out_ack  (r0_out_ack               ),
    .o_click    (r0_click        ),
    .i_rstn     (i_rstn         ));

always @(posedge r0_click or negedge i_rstn) begin
    if (!i_rstn) begin
        r0_out  <= 0;
    end else begin
        r0_out  <= #(`ADD_DELAY +`REG_CQ_DELAY)rf0_outC + rf1_outC;
    end
end

assign o_RESULT     = rf1_outB;
assign o_out_req    = rf1_outB_req;
assign rf1_outB_ack = i_out_ack;

endmodule
