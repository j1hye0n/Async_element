// ===================================================
//      =================[ VLSISYS Lab. ]=================
//      * Author                : oksj (oksj@sookmyung.ac.kr)
//      * Filename              : gcd_tb.v
//      * Description   :
// ===================================================
// --------------------------------------------------
//      Define Global Variables
// --------------------------------------------------
`define CLKFREQ         100             // Clock Freq. (Unit: MHz)
`define SIMCYCLE        `NVEC   // Sim. Cycles
`define NVEC            100             // # of Test Vector
`define DATA_WIDTH      16

// --------------------------------------------------
//      Includes
// --------------------------------------------------
//`include        "gcd.v"

module gcd_tb;
// --------------------------------------------------
//      DUT Signals & Instantiate
// --------------------------------------------------
        wire    [`DATA_WIDTH-1:0]       o_RESULT;
        wire                                            o_out_req;
        reg                                                     i_out_ack;

        reg             [`DATA_WIDTH-1:0]       i_AB;
        reg                                                     i_in_req;
        wire                                            o_in_ack;

        reg                                                     i_rstn;

        gcd
        u_gcd(
                .o_RESULT                               (o_RESULT               ),
                .o_out_req                              (o_out_req              ),
                .i_out_ack                              (i_out_ack              ),
                .i_AB                                   (i_AB                   ),
                .i_in_req                               (i_in_req               ),
                .o_in_ack                               (o_in_ack               ),
                .i_rstn                                 (i_rstn                 ));

// --------------------------------------------------
//      Test Vector
// --------------------------------------------------
/*      reg             [`DATA_WIDTH-1:0]       vo_result[0:`NVEC-1];
        reg             [`DATA_WIDTH/2-1:0]     vi_a[0:`NVEC-1];
        reg             [`DATA_WIDTH/2-1:0]     vi_b[0:`NVEC-1];

        initial begin
                $readmemb("./vec/o_RESULT.vec",         vo_result);
                $readmemb("./vec/input_A.vec",          vi_a);
                $readmemb("./vec/input_B.vec",          vi_b);
        end
*/
        reg             [`DATA_WIDTH/2-1:0]     input_A, input_B;

// --------------------------------------------------
//      Tasks
// --------------------------------------------------
        reg             [8*32-1:0]              task_State;
        integer                                 err = 0;

        task    init;
                begin
                        task_State              = "Init";
                        i_rstn                  = 0;
                        i_in_req                = 0;
                        i_out_ack               = 0;

                        input_A                 = 8'd24;
                        input_B                 = 8'd18;
                        i_AB                    = {input_A, input_B};
                end
        endtask

        task    start;
                begin
                        task_State              = "Req_go";
                        i_rstn                  = 1;
                        i_in_req                = 1;
                end
        endtask
/*
        task    vecInsert;
                input   [$clog2(`NVEC)-1:0]             i;
                begin
                        $sformat        (task_State, "VEC[%2d]", i);
                        i_AB[`DATA_WIDTH-1:`DATA_WIDTH/2]       = vi_a[i];
                        i_AB[`DATA_WIDTH/2-1:0]                         = vi_b[i];
                end
        endtask

        task    vecVerify;
                input   [$clog2(`NVEC)-1:0]             i;
                begin
                        #1
                        if(o_RESULT     != vo_result[i] begin
                                $display("[Idx: %3d] Wrong result", i);
                                err ++;
                        end
                end
        endtask*/
// --------------------------------------------------
//      Test Stimulus
// --------------------------------------------------
        integer         i, j;
        initial begin
                init();
                #200;
                start();

                #1000;

                $finish;
        end
endmodule
// --------------------------------------------------
//      Dump VCD
// --------------------------------------------------
//        reg     [8*32-1:0]      vcd_file;
//        initial begin
//                if ($value$plusargs("vcd_file=%s", vcd_file)) begin
//                        $dumpfile(vcd_file);
//                        $dumpvars;
//                end else begin
//                        $dumpfile("gcd_tb.vcd");
//                        $dumpvars;
//                end
//        end
//
//endmodule
