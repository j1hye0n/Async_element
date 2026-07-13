// ===================================================
//      =================[ VLSISYS Lab. ]=================
//      * Author                : oksj (oksj@sookmyung.ac.kr)
//      * Filename              : GCD.v
//      * Description   :
// ===================================================
//`include                "./defs.v"
//`include                "./a_minus_b.v"
//`include                "./b_minus_a.v"
//`include                "./sel_a_larger_b.v"
//`include                "./sel_a_not_b.v"
//`include                "./fork_type.v"
//`include                "./demux.v"
//`include                "./mux.v"
//`include                "./decoup_hs_reg.v"
//`include                "./reg_fork.v"
//`include                "./merge.v"

module gcd
(
        output  [`DATA_WIDTH-1:0]               o_RESULT,
        input   [`DATA_WIDTH-1:0]               i_AB,

        input                                                   i_in_req,
        output                                                  o_in_ack,

        output                                                  o_out_req,
        input                                                   i_out_ack,

        input                                                   i_rstn
);

        wire                                            r0_out_ack, r0_out_req, r0_data;
        wire    [`DATA_WIDTH-1:0]       mx0_data, mer0_data;
        wire                                            mx0_out_ack, mx0_out_req;
        wire                                            mer0_out_ack, mer0_out_req;
        wire                                            cl2_out_ack, cl2_out_req;
        wire                                            cl3_out_ack, cl3_out_req;
        wire    [`DATA_WIDTH-1:0]       cl3_data, cl2_data, dx1_b_data, dx1_c_data, rf1_b_data, rf1_c_data;
        wire                                            dx1_b_out_ack, dx1_b_out_req, dx1_c_out_ack, dx1_c_out_req;
        wire                                            rf1_b_out_ack, rf1_b_out_req, rf1_c_out_ack, rf1_c_out_req;
        wire    [`DATA_WIDTH-1:0]       dx0_c_data, rf0_b_data, rf0_c_data;
        wire                                            cl1_out_req, cl1_out_ack, cl1_data;
        wire                                            dx0_c_out_ack, dx0_c_out_req;
        wire                                            f0_b_out_ack, f0_b_out_req, f0_c_out_ack, f0_c_out_req;
        wire                                            cl0_out_req, cl0_out_ack, cl0_data;
        wire                                            rf0_b_out_req, rf0_b_out_ack, rf0_c_out_req, rf0_c_out_ack;

        (*KEEP_HIERARCHY="yes"*) mux
        u_MX0(
                .i_rstn                                 (i_rstn                         ),
                .i_inA_req                              (i_in_req                       ),      // in channel 1
                .o_inA_ack                              (o_in_ack                       ),
                .i_inA_data                             (i_AB                           ),
                .i_inB_req                              (mer0_out_req           ),      // in channel 2
                .o_inB_ack                              (mer0_out_ack           ),
                .i_inB_data                             (mer0_data                      ),
                .i_inSel_req                    (r0_out_req                     ),      // in channel sel
                .o_inSel_ack                    (r0_out_ack                     ),
                .i_selector                             (r0_data                        ),
                .o_outC_req                             (mx0_out_req            ),      // out channel
                .i_outC_ack                             (mx0_out_ack            ),
                .o_outC_data                    (mx0_data                       ));

        (*KEEP_HIERARCHY="yes"*) reg_fork        #(.PHASE_INIT_A(1'b0), .PHASE_INIT_B(1'b0),     .PHASE_INIT_C(1'b0))
        u_RF0(
                .i_rstn                                 (i_rstn                         ),
                .i_inA_req                              (mx0_out_req            ),      //in channel
                .o_inA_ack                              (mx0_out_ack            ),
                .i_inA_data                             (mx0_data                       ),
                .o_outB_req                             (rf0_b_out_req          ),      //out channel 1
                .i_outB_ack                             (rf0_b_out_ack          ),
                .o_outB_data                    (rf0_b_data                     ),
                .o_outC_req                             (rf0_c_out_req          ),      //out channel 2
                .i_outC_ack                             (rf0_c_out_ack          ),
                .o_outC_data                    (rf0_c_data                     ));

        (*KEEP_HIERARCHY="yes"*) sel_a_not_b
        u_CL0(
                .i_in_req                               (rf0_b_out_req          ),      // in channel
                .o_in_ack                               (rf0_b_out_ack          ),
                .i_in_data                              (rf0_b_data                     ),
                .o_out_req                              (cl0_out_req            ),      // out channel
                .i_out_ack                              (cl0_out_ack            ),
                .o_out_selector                 (cl0_data                       ));

        (*KEEP_HIERARCHY="yes"*) fork_type
        u_F0(
                .i_rstn                                 (i_rstn                         ),
                .i_inA_req                              (cl0_out_req            ),      //in channel
                .o_inA_ack                              (cl0_out_ack            ),
                .o_outB_req                             (f0_b_out_req           ),      // out channel 1
                .i_outB_ack                             (f0_b_out_ack           ),
                .o_outC_req                             (f0_c_out_req           ),      // out channel 2
                .i_outC_ack                             (f0_c_out_ack           ));

        (*KEEP_HIERARCHY="yes"*) demux
        u_DX0(
                .i_rstn                                 (i_rstn                         ),
                .i_inA_req                              (rf0_c_out_req          ),      // in channel
                .o_inA_ack                              (rf0_c_out_ack          ),
                .i_inA_data                             (rf0_c_data                     ),
                .i_inSel_req                    (f0_c_out_req           ),      // in sel channel
                .o_inSel_ack                    (f0_c_out_ack           ),
                .i_selector                             (cl0_data                       ),
                .o_outB_req                             (o_out_req                      ),      // output
                .i_outB_ack                             (i_out_ack                      ),
                .o_outB_data                    (o_RESULT                       ),
                .o_outC_req                             (dx0_c_out_req          ),      // out channel 2
                .i_outC_ack                             (dx0_c_out_ack          ),
                .o_outC_data                    (dx0_c_data                     ));

        (*KEEP_HIERARCHY="yes"*) decoup_hs_reg   #(.DATA_WIDTH(1),       .VALUE(1),      .PHASE_INIT_IN(1'b0),   .PHASE_INIT_OUT(1'b1))
        u_R0(
                .i_rstn                                 (i_rstn                         ),
                .i_in_req                               (f0_b_out_req           ),      // in channel
                .o_in_ack                               (f0_b_out_ack           ),
                .i_in_data                              (cl0_data                       ),
                .o_out_req                              (r0_out_req                     ),      // out channel
                .i_out_ack                              (r0_out_ack                     ),
                .o_out_data                             (r0_data                        ));

        (*KEEP_HIERARCHY="yes"*) reg_fork        #(.PHASE_INIT_A(1'b0), .PHASE_INIT_B(1'b0),     .PHASE_INIT_C(1'b0))
        u_RF1(
                .i_rstn                                 (i_rstn                         ),
                .i_inA_req                              (dx0_c_out_req          ),      //in channel
                .o_inA_ack                              (dx0_c_out_ack          ),
                .i_inA_data                             (dx0_c_data                     ),
                .o_outB_req                             (rf1_b_out_req          ),      //out channel 1
                .i_outB_ack                             (rf1_b_out_ack          ),
                .o_outB_data                    (rf1_b_data                     ),
                .o_outC_req                             (rf1_c_out_req          ),      //out channel 2
                .i_outC_ack                             (rf1_c_out_ack          ),
                .o_outC_data                    (rf1_c_data                     ));

        (*KEEP_HIERARCHY="yes"*) sel_a_larger_b
        u_CL1(
                .i_in_req                               (rf1_b_out_req          ),      // in channel
                .o_in_ack                               (rf1_b_out_ack          ),
                .i_in_data                              (rf1_b_data                     ),
                .o_out_req                              (cl1_out_req            ),      // out sel channel
                .i_out_ack                              (cl1_out_ack            ),
                .o_out_selector                 (cl1_data                       ));

        (*KEEP_HIERARCHY="yes"*) demux
        u_DX1(
                .i_rstn                                 (i_rstn                         ),
                .i_inA_req                              (rf1_c_out_req          ),      // in channel
                .o_inA_ack                              (rf1_c_out_ack          ),
                .i_inA_data                             (rf1_c_data                     ),
                .i_inSel_req                    (cl1_out_req            ),      // in sel channel
                .o_inSel_ack                    (cl1_out_ack            ),
                .i_selector                             (cl1_data                       ),
                .o_outB_req                             (dx1_b_out_req          ),      // out channel 1
                .i_outB_ack                             (dx1_b_out_ack          ),
                .o_outB_data                    (dx1_b_data                     ),
                .o_outC_req                             (dx1_c_out_req          ),      // out channel 2
                .i_outC_ack                             (dx1_c_out_ack          ),
                .o_outC_data                    (dx1_c_data                     ));

        (*KEEP_HIERARCHY="yes"*) a_minus_b
        u_CL2(
                .i_in_req                               (dx1_b_out_req          ),      // in channel
                .o_in_ack                               (dx1_b_out_ack          ),
                .i_data_ab                              (dx1_b_data                     ),
                .o_out_req                              (cl2_out_req            ),      // out channel
                .i_out_ack                              (cl2_out_ack            ),
                .o_result                               (cl2_data                       ));

        (*KEEP_HIERARCHY="yes"*) b_minus_a
        u_CL3(
                .i_in_req                               (dx1_c_out_req          ),      // in channel
                .o_in_ack                               (dx1_c_out_ack          ),
                .i_data_ab                              (dx1_c_data                     ),
                .o_out_req                              (cl3_out_req            ),      // out channel
                .i_out_ack                              (cl3_out_ack            ),
                .o_result                               (cl3_data                       ));

        (*KEEP_HIERARCHY="yes"*) merge
        u_MER0(
                .i_rstn                                 (i_rstn                         ),
                .i_inA_req                              (cl2_out_req            ),      // in channel 1
                .o_inA_ack                              (cl2_out_ack            ),
                .i_inA_data                             (cl2_data                       ),
                .i_inB_req                              (cl3_out_req            ),      // in channel 2
                .o_inB_ack                              (cl3_out_ack            ),
                .i_inB_data                             (cl3_data                       ),
                .o_outC_req                             (mer0_out_req           ),      // out channel
                .i_outC_ack                             (mer0_out_ack           ),
                .o_outC_data                    (mer0_data                      ));





endmodule
