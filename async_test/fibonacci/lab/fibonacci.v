`include "defs.v"
//`include "../components/join_type.v"
//`include "../components/barrier.v"
//`include "../components/reg_fork.v"
//`include "../funcblocks/add_block.v"
//`include "../components/decoup_hs_reg.v"
module fibonacci
(
	output [`DATA_WIDTH-1:0] o_RESULT,
	output o_req,
	input i_ack,
	input i_start,
	input i_rstn
);
wire ack_1;
wire add_block_0_ctrl_out_ack;
wire add_block_0_ctrl_out_req;
wire [`DATA_WIDTH-1:0]add_block_0_outC_data;
wire click_element_0_ctrl_out_ack;
wire [`DATA_WIDTH-1:0]click_element_0_ctrl_out_data;
wire click_element_0_ctrl_out_req;
wire start_component_0_ctrl_out_ack;
wire start_component_0_ctrl_out_req;
wire join_0_outC_ack;
wire join_0_outC_req;
wire reg_fork_0_outB_ack;
wire [`DATA_WIDTH-1:0]reg_fork_0_outB_data;
wire reg_fork_0_outB_req;
wire reg_fork_0_outC_ack;
wire [`DATA_WIDTH-1:0]reg_fork_0_outC_data;
wire reg_fork_0_outC_req;
wire [`DATA_WIDTH-1:0]reg_fork_1_outB_data;
wire reg_fork_1_outB_req;
wire reg_fork_1_outC_ack;
wire [`DATA_WIDTH-1:0]reg_fork_1_outC_data;
wire reg_fork_1_outC_req;
wire rst_1;
wire start_1;
assign o_RESULT = reg_fork_1_outB_data;
assign ack_1 = i_ack;
assign o_req = reg_fork_1_outB_req;
assign rst_1 = i_rstn;
assign start_1 = i_start;

add_block
u_CL0(
	.i_inA_data (reg_fork_1_outC_data ),
	.i_inB_data (reg_fork_0_outC_data ),
	.o_in_ack (join_0_outC_ack ),
	.i_in_req (join_0_outC_req ),
	.o_outC_data (add_block_0_outC_data ),
	.i_out_ack (add_block_0_ctrl_out_ack ),
	.o_out_req (add_block_0_ctrl_out_req ));

decoup_hs_reg #(.DATA_WIDTH (`DATA_WIDTH ), .VALUE(0), .PHASE_INIT_IN (0),.PHASE_INIT_OUT (0))
u_R0(
	.o_in_ack (add_block_0_ctrl_out_ack ),
	.i_in_data (add_block_0_outC_data ),
	.i_in_req (add_block_0_ctrl_out_req ),
	.i_out_ack (click_element_0_ctrl_out_ack ),
	.o_out_data (click_element_0_ctrl_out_data ),
	.o_out_req (click_element_0_ctrl_out_req ),
	.i_rstn (rst_1 ));
	barrier
	u_Barrier(
	.i_start (start_1 ),
	.o_in_ack (reg_fork_1_outC_ack ),
	.i_in_req (reg_fork_1_outC_req ),
	.i_out_ack (start_component_0_ctrl_out_ack ),
	.o_out_req (start_component_0_ctrl_out_req ));

join_type #(.PHASE_INIT (0))
u_J0(
	.i_inA_req (start_component_0_ctrl_out_req ),
	.o_inA_ack (start_component_0_ctrl_out_ack ),
	.i_inB_req (reg_fork_0_outC_req ),
	.o_inB_ack (reg_fork_0_outC_ack ),
	.o_outC_req (join_0_outC_req ),
	.i_outC_ack (join_0_outC_ack ),
	.i_rstn (rst_1 ));

reg_fork #(.DATA_WIDTH (`DATA_WIDTH ),.VALUE(1), .PHASE_INIT_A(0), .PHASE_INIT_B(1), .PHASE_INIT_C(1))
u_RF0(
	.o_inA_ack (click_element_0_ctrl_out_ack ),
	.i_inA_data (click_element_0_ctrl_out_data ),
	.i_inA_req (click_element_0_ctrl_out_req ),
	.i_outB_ack (reg_fork_0_outB_ack ),
	.o_outB_data (reg_fork_0_outB_data ),
	.o_outB_req (reg_fork_0_outB_req ),
	.i_outC_ack (reg_fork_0_outC_ack ),
	.o_outC_data (reg_fork_0_outC_data ),
	.o_outC_req (reg_fork_0_outC_req ),
	.i_rstn (rst_1 ));
	
reg_fork    #(.DATA_WIDTH (`DATA_WIDTH ), .VALUE (0), .PHASE_INIT_A (0), .PHASE_INIT_B (0), .PHASE_INIT_C (1))
u_RF1(
	.o_inA_ack (reg_fork_0_outB_ack ),
	.i_inA_data (reg_fork_0_outB_data ),
	.i_inA_req (reg_fork_0_outB_req ),
	.i_outB_ack (ack_1 ),
	.o_outB_data (reg_fork_1_outB_data ),
	.o_outB_req (reg_fork_1_outB_req ),
	.i_outC_ack (reg_fork_1_outC_ack ),
	.o_outC_data (reg_fork_1_outC_data ),
	.o_outC_req (reg_fork_1_outC_req ),
	.i_rstn (rst_1 ));
endmodule
