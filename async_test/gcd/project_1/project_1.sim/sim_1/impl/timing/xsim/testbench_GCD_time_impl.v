// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2025.1 (lin64) Build 6140274 Wed May 21 22:58:25 MDT 2025
// Date        : Thu May  7 17:35:48 2026
// Host        : woong-Super-Server running 64-bit Ubuntu 24.04.4 LTS
// Command     : write_verilog -mode timesim -nolib -sdf_anno true -force -file
//               /home/jjh/asyn/gcd/project_1/project_1.sim/sim_1/impl/timing/xsim/testbench_GCD_time_impl.v
// Design      : GCD
// Purpose     : This verilog netlist is a timing simulation representation of the design and should not be modified or
//               synthesized. Please ensure that this netlist is used with the corresponding SDF file.
// Device      : xc7a100tftg256-2
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps
`define XIL_TIMING

(* ECO_CHECKSUM = "ef4ed513" *) 
(* NotValidForBitStream *)
(* \DesignAttr:ENABLE_NOC_NETLIST_VIEW  *) 
(* \DesignAttr:ENABLE_AIE_NETLIST_VIEW  *) 
module GCD
   (out,
    done,
    clk,
    rst,
    in1,
    in2,
    go);
  output [31:0]out;
  output done;
  input clk;
  input rst;
  input [31:0]in1;
  input [31:0]in2;
  input go;

  wire [31:0]a;
  wire a_gt_b;
  wire [31:0]b;
  wire c1_n_1;
  wire c1_n_10;
  wire c1_n_11;
  wire c1_n_12;
  wire c1_n_13;
  wire c1_n_14;
  wire c1_n_15;
  wire c1_n_16;
  wire c1_n_17;
  wire c1_n_18;
  wire c1_n_19;
  wire c1_n_2;
  wire c1_n_20;
  wire c1_n_21;
  wire c1_n_22;
  wire c1_n_23;
  wire c1_n_24;
  wire c1_n_25;
  wire c1_n_26;
  wire c1_n_27;
  wire c1_n_28;
  wire c1_n_29;
  wire c1_n_3;
  wire c1_n_30;
  wire c1_n_31;
  wire c1_n_32;
  wire c1_n_33;
  wire c1_n_34;
  wire c1_n_35;
  wire c1_n_36;
  wire c1_n_37;
  wire c1_n_38;
  wire c1_n_39;
  wire c1_n_4;
  wire c1_n_40;
  wire c1_n_41;
  wire c1_n_42;
  wire c1_n_43;
  wire c1_n_44;
  wire c1_n_45;
  wire c1_n_46;
  wire c1_n_47;
  wire c1_n_48;
  wire c1_n_49;
  wire c1_n_5;
  wire c1_n_50;
  wire c1_n_51;
  wire c1_n_52;
  wire c1_n_53;
  wire c1_n_54;
  wire c1_n_55;
  wire c1_n_56;
  wire c1_n_57;
  wire c1_n_58;
  wire c1_n_59;
  wire c1_n_6;
  wire c1_n_60;
  wire c1_n_61;
  wire c1_n_62;
  wire c1_n_63;
  wire c1_n_64;
  wire c1_n_65;
  wire c1_n_66;
  wire c1_n_7;
  wire c1_n_8;
  wire c1_n_9;
  wire clk;
  wire clk_IBUF;
  wire clk_IBUF_BUFG;
  wire \com/a_lt_b0 ;
  wire done;
  wire done_OBUF;
  wire go;
  wire go_IBUF;
  wire [31:0]in1;
  wire [31:0]in1_IBUF;
  wire [31:0]in2;
  wire [31:0]in2_IBUF;
  wire [31:0]out;
  wire [31:0]out_OBUF;
  wire rst;
  wire rst_IBUF;

initial begin
 $sdf_annotate("testbench_GCD_time_impl.sdf",,,,"tool_control");
end
  controller c1
       (.CLK(clk_IBUF_BUFG),
        .CO(a_gt_b),
        .E(done_OBUF),
        .\FSM_sequential_cState_reg[0]_0 (c1_n_2),
        .\FSM_sequential_cState_reg[1]_0 (\com/a_lt_b0 ),
        .\FSM_sequential_cState_reg[2]_0 (c1_n_1),
        .\FSM_sequential_cState_reg[2]_1 ({c1_n_35,c1_n_36,c1_n_37,c1_n_38,c1_n_39,c1_n_40,c1_n_41,c1_n_42,c1_n_43,c1_n_44,c1_n_45,c1_n_46,c1_n_47,c1_n_48,c1_n_49,c1_n_50,c1_n_51,c1_n_52,c1_n_53,c1_n_54,c1_n_55,c1_n_56,c1_n_57,c1_n_58,c1_n_59,c1_n_60,c1_n_61,c1_n_62,c1_n_63,c1_n_64,c1_n_65,c1_n_66}),
        .Q(a),
        .go_IBUF(go_IBUF),
        .in1_IBUF(in1_IBUF),
        .in2_IBUF(in2_IBUF),
        .out({c1_n_3,c1_n_4,c1_n_5,c1_n_6,c1_n_7,c1_n_8,c1_n_9,c1_n_10,c1_n_11,c1_n_12,c1_n_13,c1_n_14,c1_n_15,c1_n_16,c1_n_17,c1_n_18,c1_n_19,c1_n_20,c1_n_21,c1_n_22,c1_n_23,c1_n_24,c1_n_25,c1_n_26,c1_n_27,c1_n_28,c1_n_29,c1_n_30,c1_n_31,c1_n_32,c1_n_33,c1_n_34}),
        .\rnout_reg[31] (b),
        .rst_IBUF(rst_IBUF));
  BUFG clk_IBUF_BUFG_inst
       (.I(clk_IBUF),
        .O(clk_IBUF_BUFG));
  IBUF clk_IBUF_inst
       (.I(clk),
        .O(clk_IBUF));
  datapath d1
       (.CLK(clk_IBUF_BUFG),
        .CO(a_gt_b),
        .D({c1_n_3,c1_n_4,c1_n_5,c1_n_6,c1_n_7,c1_n_8,c1_n_9,c1_n_10,c1_n_11,c1_n_12,c1_n_13,c1_n_14,c1_n_15,c1_n_16,c1_n_17,c1_n_18,c1_n_19,c1_n_20,c1_n_21,c1_n_22,c1_n_23,c1_n_24,c1_n_25,c1_n_26,c1_n_27,c1_n_28,c1_n_29,c1_n_30,c1_n_31,c1_n_32,c1_n_33,c1_n_34}),
        .E(c1_n_1),
        .Q(a),
        .SR(rst_IBUF),
        .\rnout_reg[0] (done_OBUF),
        .\rnout_reg[30] (\com/a_lt_b0 ),
        .\rnout_reg[31] (b),
        .\rnout_reg[31]_0 (out_OBUF),
        .\rnout_reg[31]_1 (c1_n_2),
        .\rnout_reg[31]_2 ({c1_n_35,c1_n_36,c1_n_37,c1_n_38,c1_n_39,c1_n_40,c1_n_41,c1_n_42,c1_n_43,c1_n_44,c1_n_45,c1_n_46,c1_n_47,c1_n_48,c1_n_49,c1_n_50,c1_n_51,c1_n_52,c1_n_53,c1_n_54,c1_n_55,c1_n_56,c1_n_57,c1_n_58,c1_n_59,c1_n_60,c1_n_61,c1_n_62,c1_n_63,c1_n_64,c1_n_65,c1_n_66}));
  OBUF done_OBUF_inst
       (.I(done_OBUF),
        .O(done));
  IBUF go_IBUF_inst
       (.I(go),
        .O(go_IBUF));
  IBUF \in1_IBUF[0]_inst 
       (.I(in1[0]),
        .O(in1_IBUF[0]));
  IBUF \in1_IBUF[10]_inst 
       (.I(in1[10]),
        .O(in1_IBUF[10]));
  IBUF \in1_IBUF[11]_inst 
       (.I(in1[11]),
        .O(in1_IBUF[11]));
  IBUF \in1_IBUF[12]_inst 
       (.I(in1[12]),
        .O(in1_IBUF[12]));
  IBUF \in1_IBUF[13]_inst 
       (.I(in1[13]),
        .O(in1_IBUF[13]));
  IBUF \in1_IBUF[14]_inst 
       (.I(in1[14]),
        .O(in1_IBUF[14]));
  IBUF \in1_IBUF[15]_inst 
       (.I(in1[15]),
        .O(in1_IBUF[15]));
  IBUF \in1_IBUF[16]_inst 
       (.I(in1[16]),
        .O(in1_IBUF[16]));
  IBUF \in1_IBUF[17]_inst 
       (.I(in1[17]),
        .O(in1_IBUF[17]));
  IBUF \in1_IBUF[18]_inst 
       (.I(in1[18]),
        .O(in1_IBUF[18]));
  IBUF \in1_IBUF[19]_inst 
       (.I(in1[19]),
        .O(in1_IBUF[19]));
  IBUF \in1_IBUF[1]_inst 
       (.I(in1[1]),
        .O(in1_IBUF[1]));
  IBUF \in1_IBUF[20]_inst 
       (.I(in1[20]),
        .O(in1_IBUF[20]));
  IBUF \in1_IBUF[21]_inst 
       (.I(in1[21]),
        .O(in1_IBUF[21]));
  IBUF \in1_IBUF[22]_inst 
       (.I(in1[22]),
        .O(in1_IBUF[22]));
  IBUF \in1_IBUF[23]_inst 
       (.I(in1[23]),
        .O(in1_IBUF[23]));
  IBUF \in1_IBUF[24]_inst 
       (.I(in1[24]),
        .O(in1_IBUF[24]));
  IBUF \in1_IBUF[25]_inst 
       (.I(in1[25]),
        .O(in1_IBUF[25]));
  IBUF \in1_IBUF[26]_inst 
       (.I(in1[26]),
        .O(in1_IBUF[26]));
  IBUF \in1_IBUF[27]_inst 
       (.I(in1[27]),
        .O(in1_IBUF[27]));
  IBUF \in1_IBUF[28]_inst 
       (.I(in1[28]),
        .O(in1_IBUF[28]));
  IBUF \in1_IBUF[29]_inst 
       (.I(in1[29]),
        .O(in1_IBUF[29]));
  IBUF \in1_IBUF[2]_inst 
       (.I(in1[2]),
        .O(in1_IBUF[2]));
  IBUF \in1_IBUF[30]_inst 
       (.I(in1[30]),
        .O(in1_IBUF[30]));
  IBUF \in1_IBUF[31]_inst 
       (.I(in1[31]),
        .O(in1_IBUF[31]));
  IBUF \in1_IBUF[3]_inst 
       (.I(in1[3]),
        .O(in1_IBUF[3]));
  IBUF \in1_IBUF[4]_inst 
       (.I(in1[4]),
        .O(in1_IBUF[4]));
  IBUF \in1_IBUF[5]_inst 
       (.I(in1[5]),
        .O(in1_IBUF[5]));
  IBUF \in1_IBUF[6]_inst 
       (.I(in1[6]),
        .O(in1_IBUF[6]));
  IBUF \in1_IBUF[7]_inst 
       (.I(in1[7]),
        .O(in1_IBUF[7]));
  IBUF \in1_IBUF[8]_inst 
       (.I(in1[8]),
        .O(in1_IBUF[8]));
  IBUF \in1_IBUF[9]_inst 
       (.I(in1[9]),
        .O(in1_IBUF[9]));
  IBUF \in2_IBUF[0]_inst 
       (.I(in2[0]),
        .O(in2_IBUF[0]));
  IBUF \in2_IBUF[10]_inst 
       (.I(in2[10]),
        .O(in2_IBUF[10]));
  IBUF \in2_IBUF[11]_inst 
       (.I(in2[11]),
        .O(in2_IBUF[11]));
  IBUF \in2_IBUF[12]_inst 
       (.I(in2[12]),
        .O(in2_IBUF[12]));
  IBUF \in2_IBUF[13]_inst 
       (.I(in2[13]),
        .O(in2_IBUF[13]));
  IBUF \in2_IBUF[14]_inst 
       (.I(in2[14]),
        .O(in2_IBUF[14]));
  IBUF \in2_IBUF[15]_inst 
       (.I(in2[15]),
        .O(in2_IBUF[15]));
  IBUF \in2_IBUF[16]_inst 
       (.I(in2[16]),
        .O(in2_IBUF[16]));
  IBUF \in2_IBUF[17]_inst 
       (.I(in2[17]),
        .O(in2_IBUF[17]));
  IBUF \in2_IBUF[18]_inst 
       (.I(in2[18]),
        .O(in2_IBUF[18]));
  IBUF \in2_IBUF[19]_inst 
       (.I(in2[19]),
        .O(in2_IBUF[19]));
  IBUF \in2_IBUF[1]_inst 
       (.I(in2[1]),
        .O(in2_IBUF[1]));
  IBUF \in2_IBUF[20]_inst 
       (.I(in2[20]),
        .O(in2_IBUF[20]));
  IBUF \in2_IBUF[21]_inst 
       (.I(in2[21]),
        .O(in2_IBUF[21]));
  IBUF \in2_IBUF[22]_inst 
       (.I(in2[22]),
        .O(in2_IBUF[22]));
  IBUF \in2_IBUF[23]_inst 
       (.I(in2[23]),
        .O(in2_IBUF[23]));
  IBUF \in2_IBUF[24]_inst 
       (.I(in2[24]),
        .O(in2_IBUF[24]));
  IBUF \in2_IBUF[25]_inst 
       (.I(in2[25]),
        .O(in2_IBUF[25]));
  IBUF \in2_IBUF[26]_inst 
       (.I(in2[26]),
        .O(in2_IBUF[26]));
  IBUF \in2_IBUF[27]_inst 
       (.I(in2[27]),
        .O(in2_IBUF[27]));
  IBUF \in2_IBUF[28]_inst 
       (.I(in2[28]),
        .O(in2_IBUF[28]));
  IBUF \in2_IBUF[29]_inst 
       (.I(in2[29]),
        .O(in2_IBUF[29]));
  IBUF \in2_IBUF[2]_inst 
       (.I(in2[2]),
        .O(in2_IBUF[2]));
  IBUF \in2_IBUF[30]_inst 
       (.I(in2[30]),
        .O(in2_IBUF[30]));
  IBUF \in2_IBUF[31]_inst 
       (.I(in2[31]),
        .O(in2_IBUF[31]));
  IBUF \in2_IBUF[3]_inst 
       (.I(in2[3]),
        .O(in2_IBUF[3]));
  IBUF \in2_IBUF[4]_inst 
       (.I(in2[4]),
        .O(in2_IBUF[4]));
  IBUF \in2_IBUF[5]_inst 
       (.I(in2[5]),
        .O(in2_IBUF[5]));
  IBUF \in2_IBUF[6]_inst 
       (.I(in2[6]),
        .O(in2_IBUF[6]));
  IBUF \in2_IBUF[7]_inst 
       (.I(in2[7]),
        .O(in2_IBUF[7]));
  IBUF \in2_IBUF[8]_inst 
       (.I(in2[8]),
        .O(in2_IBUF[8]));
  IBUF \in2_IBUF[9]_inst 
       (.I(in2[9]),
        .O(in2_IBUF[9]));
  OBUF \out_OBUF[0]_inst 
       (.I(out_OBUF[0]),
        .O(out[0]));
  OBUF \out_OBUF[10]_inst 
       (.I(out_OBUF[10]),
        .O(out[10]));
  OBUF \out_OBUF[11]_inst 
       (.I(out_OBUF[11]),
        .O(out[11]));
  OBUF \out_OBUF[12]_inst 
       (.I(out_OBUF[12]),
        .O(out[12]));
  OBUF \out_OBUF[13]_inst 
       (.I(out_OBUF[13]),
        .O(out[13]));
  OBUF \out_OBUF[14]_inst 
       (.I(out_OBUF[14]),
        .O(out[14]));
  OBUF \out_OBUF[15]_inst 
       (.I(out_OBUF[15]),
        .O(out[15]));
  OBUF \out_OBUF[16]_inst 
       (.I(out_OBUF[16]),
        .O(out[16]));
  OBUF \out_OBUF[17]_inst 
       (.I(out_OBUF[17]),
        .O(out[17]));
  OBUF \out_OBUF[18]_inst 
       (.I(out_OBUF[18]),
        .O(out[18]));
  OBUF \out_OBUF[19]_inst 
       (.I(out_OBUF[19]),
        .O(out[19]));
  OBUF \out_OBUF[1]_inst 
       (.I(out_OBUF[1]),
        .O(out[1]));
  OBUF \out_OBUF[20]_inst 
       (.I(out_OBUF[20]),
        .O(out[20]));
  OBUF \out_OBUF[21]_inst 
       (.I(out_OBUF[21]),
        .O(out[21]));
  OBUF \out_OBUF[22]_inst 
       (.I(out_OBUF[22]),
        .O(out[22]));
  OBUF \out_OBUF[23]_inst 
       (.I(out_OBUF[23]),
        .O(out[23]));
  OBUF \out_OBUF[24]_inst 
       (.I(out_OBUF[24]),
        .O(out[24]));
  OBUF \out_OBUF[25]_inst 
       (.I(out_OBUF[25]),
        .O(out[25]));
  OBUF \out_OBUF[26]_inst 
       (.I(out_OBUF[26]),
        .O(out[26]));
  OBUF \out_OBUF[27]_inst 
       (.I(out_OBUF[27]),
        .O(out[27]));
  OBUF \out_OBUF[28]_inst 
       (.I(out_OBUF[28]),
        .O(out[28]));
  OBUF \out_OBUF[29]_inst 
       (.I(out_OBUF[29]),
        .O(out[29]));
  OBUF \out_OBUF[2]_inst 
       (.I(out_OBUF[2]),
        .O(out[2]));
  OBUF \out_OBUF[30]_inst 
       (.I(out_OBUF[30]),
        .O(out[30]));
  OBUF \out_OBUF[31]_inst 
       (.I(out_OBUF[31]),
        .O(out[31]));
  OBUF \out_OBUF[3]_inst 
       (.I(out_OBUF[3]),
        .O(out[3]));
  OBUF \out_OBUF[4]_inst 
       (.I(out_OBUF[4]),
        .O(out[4]));
  OBUF \out_OBUF[5]_inst 
       (.I(out_OBUF[5]),
        .O(out[5]));
  OBUF \out_OBUF[6]_inst 
       (.I(out_OBUF[6]),
        .O(out[6]));
  OBUF \out_OBUF[7]_inst 
       (.I(out_OBUF[7]),
        .O(out[7]));
  OBUF \out_OBUF[8]_inst 
       (.I(out_OBUF[8]),
        .O(out[8]));
  OBUF \out_OBUF[9]_inst 
       (.I(out_OBUF[9]),
        .O(out[9]));
  IBUF rst_IBUF_inst
       (.I(rst),
        .O(rst_IBUF));
endmodule

module comparator
   (CO,
    \rnout_reg[30] ,
    DI,
    S,
    a_gt_b0_carry__1_0,
    a_gt_b0_carry__1_1,
    a_gt_b0_carry__2_0,
    a_gt_b0_carry__2_1,
    \FSM_sequential_cState_reg[1] ,
    \FSM_sequential_cState_reg[1]_0 ,
    a_lt_b0_carry__0_0,
    a_lt_b0_carry__0_1,
    a_lt_b0_carry__1_0,
    a_lt_b0_carry__1_1,
    a_lt_b0_carry__2_0,
    a_lt_b0_carry__2_1,
    \FSM_sequential_cState_reg[1]_1 ,
    \FSM_sequential_cState_reg[1]_2 );
  output [0:0]CO;
  output [0:0]\rnout_reg[30] ;
  input [3:0]DI;
  input [3:0]S;
  input [3:0]a_gt_b0_carry__1_0;
  input [3:0]a_gt_b0_carry__1_1;
  input [3:0]a_gt_b0_carry__2_0;
  input [3:0]a_gt_b0_carry__2_1;
  input [3:0]\FSM_sequential_cState_reg[1] ;
  input [3:0]\FSM_sequential_cState_reg[1]_0 ;
  input [3:0]a_lt_b0_carry__0_0;
  input [3:0]a_lt_b0_carry__0_1;
  input [3:0]a_lt_b0_carry__1_0;
  input [3:0]a_lt_b0_carry__1_1;
  input [3:0]a_lt_b0_carry__2_0;
  input [3:0]a_lt_b0_carry__2_1;
  input [3:0]\FSM_sequential_cState_reg[1]_1 ;
  input [3:0]\FSM_sequential_cState_reg[1]_2 ;

  wire [0:0]CO;
  wire [3:0]DI;
  wire [3:0]\FSM_sequential_cState_reg[1] ;
  wire [3:0]\FSM_sequential_cState_reg[1]_0 ;
  wire [3:0]\FSM_sequential_cState_reg[1]_1 ;
  wire [3:0]\FSM_sequential_cState_reg[1]_2 ;
  wire [3:0]S;
  wire a_gt_b0_carry__0_n_0;
  wire [3:0]a_gt_b0_carry__1_0;
  wire [3:0]a_gt_b0_carry__1_1;
  wire a_gt_b0_carry__1_n_0;
  wire [3:0]a_gt_b0_carry__2_0;
  wire [3:0]a_gt_b0_carry__2_1;
  wire a_gt_b0_carry_n_0;
  wire [3:0]a_lt_b0_carry__0_0;
  wire [3:0]a_lt_b0_carry__0_1;
  wire a_lt_b0_carry__0_n_0;
  wire [3:0]a_lt_b0_carry__1_0;
  wire [3:0]a_lt_b0_carry__1_1;
  wire a_lt_b0_carry__1_n_0;
  wire [3:0]a_lt_b0_carry__2_0;
  wire [3:0]a_lt_b0_carry__2_1;
  wire a_lt_b0_carry_n_0;
  wire [0:0]\rnout_reg[30] ;
  wire [2:0]NLW_a_gt_b0_carry_CO_UNCONNECTED;
  wire [3:0]NLW_a_gt_b0_carry_O_UNCONNECTED;
  wire [2:0]NLW_a_gt_b0_carry__0_CO_UNCONNECTED;
  wire [3:0]NLW_a_gt_b0_carry__0_O_UNCONNECTED;
  wire [2:0]NLW_a_gt_b0_carry__1_CO_UNCONNECTED;
  wire [3:0]NLW_a_gt_b0_carry__1_O_UNCONNECTED;
  wire [2:0]NLW_a_gt_b0_carry__2_CO_UNCONNECTED;
  wire [3:0]NLW_a_gt_b0_carry__2_O_UNCONNECTED;
  wire [2:0]NLW_a_lt_b0_carry_CO_UNCONNECTED;
  wire [3:0]NLW_a_lt_b0_carry_O_UNCONNECTED;
  wire [2:0]NLW_a_lt_b0_carry__0_CO_UNCONNECTED;
  wire [3:0]NLW_a_lt_b0_carry__0_O_UNCONNECTED;
  wire [2:0]NLW_a_lt_b0_carry__1_CO_UNCONNECTED;
  wire [3:0]NLW_a_lt_b0_carry__1_O_UNCONNECTED;
  wire [2:0]NLW_a_lt_b0_carry__2_CO_UNCONNECTED;
  wire [3:0]NLW_a_lt_b0_carry__2_O_UNCONNECTED;

  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 a_gt_b0_carry
       (.CI(1'b0),
        .CO({a_gt_b0_carry_n_0,NLW_a_gt_b0_carry_CO_UNCONNECTED[2:0]}),
        .CYINIT(1'b0),
        .DI(DI),
        .O(NLW_a_gt_b0_carry_O_UNCONNECTED[3:0]),
        .S(S));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 a_gt_b0_carry__0
       (.CI(a_gt_b0_carry_n_0),
        .CO({a_gt_b0_carry__0_n_0,NLW_a_gt_b0_carry__0_CO_UNCONNECTED[2:0]}),
        .CYINIT(1'b0),
        .DI(a_gt_b0_carry__1_0),
        .O(NLW_a_gt_b0_carry__0_O_UNCONNECTED[3:0]),
        .S(a_gt_b0_carry__1_1));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 a_gt_b0_carry__1
       (.CI(a_gt_b0_carry__0_n_0),
        .CO({a_gt_b0_carry__1_n_0,NLW_a_gt_b0_carry__1_CO_UNCONNECTED[2:0]}),
        .CYINIT(1'b0),
        .DI(a_gt_b0_carry__2_0),
        .O(NLW_a_gt_b0_carry__1_O_UNCONNECTED[3:0]),
        .S(a_gt_b0_carry__2_1));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 a_gt_b0_carry__2
       (.CI(a_gt_b0_carry__1_n_0),
        .CO({CO,NLW_a_gt_b0_carry__2_CO_UNCONNECTED[2:0]}),
        .CYINIT(1'b0),
        .DI(\FSM_sequential_cState_reg[1] ),
        .O(NLW_a_gt_b0_carry__2_O_UNCONNECTED[3:0]),
        .S(\FSM_sequential_cState_reg[1]_0 ));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 a_lt_b0_carry
       (.CI(1'b0),
        .CO({a_lt_b0_carry_n_0,NLW_a_lt_b0_carry_CO_UNCONNECTED[2:0]}),
        .CYINIT(1'b0),
        .DI(a_lt_b0_carry__0_0),
        .O(NLW_a_lt_b0_carry_O_UNCONNECTED[3:0]),
        .S(a_lt_b0_carry__0_1));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 a_lt_b0_carry__0
       (.CI(a_lt_b0_carry_n_0),
        .CO({a_lt_b0_carry__0_n_0,NLW_a_lt_b0_carry__0_CO_UNCONNECTED[2:0]}),
        .CYINIT(1'b0),
        .DI(a_lt_b0_carry__1_0),
        .O(NLW_a_lt_b0_carry__0_O_UNCONNECTED[3:0]),
        .S(a_lt_b0_carry__1_1));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 a_lt_b0_carry__1
       (.CI(a_lt_b0_carry__0_n_0),
        .CO({a_lt_b0_carry__1_n_0,NLW_a_lt_b0_carry__1_CO_UNCONNECTED[2:0]}),
        .CYINIT(1'b0),
        .DI(a_lt_b0_carry__2_0),
        .O(NLW_a_lt_b0_carry__1_O_UNCONNECTED[3:0]),
        .S(a_lt_b0_carry__2_1));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 a_lt_b0_carry__2
       (.CI(a_lt_b0_carry__1_n_0),
        .CO({\rnout_reg[30] ,NLW_a_lt_b0_carry__2_CO_UNCONNECTED[2:0]}),
        .CYINIT(1'b0),
        .DI(\FSM_sequential_cState_reg[1]_1 ),
        .O(NLW_a_lt_b0_carry__2_O_UNCONNECTED[3:0]),
        .S(\FSM_sequential_cState_reg[1]_2 ));
endmodule

module controller
   (E,
    \FSM_sequential_cState_reg[2]_0 ,
    \FSM_sequential_cState_reg[0]_0 ,
    out,
    \FSM_sequential_cState_reg[2]_1 ,
    Q,
    \rnout_reg[31] ,
    CO,
    \FSM_sequential_cState_reg[1]_0 ,
    rst_IBUF,
    go_IBUF,
    CLK,
    in1_IBUF,
    in2_IBUF);
  output [0:0]E;
  output [0:0]\FSM_sequential_cState_reg[2]_0 ;
  output [0:0]\FSM_sequential_cState_reg[0]_0 ;
  output [31:0]out;
  output [31:0]\FSM_sequential_cState_reg[2]_1 ;
  input [31:0]Q;
  input [31:0]\rnout_reg[31] ;
  input [0:0]CO;
  input [0:0]\FSM_sequential_cState_reg[1]_0 ;
  input rst_IBUF;
  input go_IBUF;
  input CLK;
  input [31:0]in1_IBUF;
  input [31:0]in2_IBUF;

  wire CLK;
  wire [0:0]CO;
  wire [0:0]E;
  wire \FSM_sequential_cState[0]_i_1_n_0 ;
  wire \FSM_sequential_cState[1]_i_1_n_0 ;
  wire \FSM_sequential_cState[2]_i_1_n_0 ;
  wire [0:0]\FSM_sequential_cState_reg[0]_0 ;
  wire [0:0]\FSM_sequential_cState_reg[1]_0 ;
  wire [0:0]\FSM_sequential_cState_reg[2]_0 ;
  wire [31:0]\FSM_sequential_cState_reg[2]_1 ;
  wire \FSM_sequential_cState_reg_n_0_[0] ;
  wire \FSM_sequential_cState_reg_n_0_[1] ;
  wire \FSM_sequential_cState_reg_n_0_[2] ;
  wire [31:0]Q;
  wire b_sel;
  wire go_IBUF;
  wire [31:0]in1_IBUF;
  wire [31:0]in2_IBUF;
  wire [31:0]out;
  wire \rnout[11]_i_2__0_n_0 ;
  wire \rnout[11]_i_2_n_0 ;
  wire \rnout[11]_i_3__0_n_0 ;
  wire \rnout[11]_i_3_n_0 ;
  wire \rnout[11]_i_4__0_n_0 ;
  wire \rnout[11]_i_4_n_0 ;
  wire \rnout[11]_i_5__0_n_0 ;
  wire \rnout[11]_i_5_n_0 ;
  wire \rnout[11]_i_6__0_n_0 ;
  wire \rnout[11]_i_6_n_0 ;
  wire \rnout[11]_i_7__0_n_0 ;
  wire \rnout[11]_i_7_n_0 ;
  wire \rnout[11]_i_8__0_n_0 ;
  wire \rnout[11]_i_8_n_0 ;
  wire \rnout[11]_i_9__0_n_0 ;
  wire \rnout[11]_i_9_n_0 ;
  wire \rnout[15]_i_2__0_n_0 ;
  wire \rnout[15]_i_2_n_0 ;
  wire \rnout[15]_i_3__0_n_0 ;
  wire \rnout[15]_i_3_n_0 ;
  wire \rnout[15]_i_4__0_n_0 ;
  wire \rnout[15]_i_4_n_0 ;
  wire \rnout[15]_i_5__0_n_0 ;
  wire \rnout[15]_i_5_n_0 ;
  wire \rnout[15]_i_6__0_n_0 ;
  wire \rnout[15]_i_6_n_0 ;
  wire \rnout[15]_i_7__0_n_0 ;
  wire \rnout[15]_i_7_n_0 ;
  wire \rnout[15]_i_8__0_n_0 ;
  wire \rnout[15]_i_8_n_0 ;
  wire \rnout[15]_i_9__0_n_0 ;
  wire \rnout[15]_i_9_n_0 ;
  wire \rnout[19]_i_2__0_n_0 ;
  wire \rnout[19]_i_2_n_0 ;
  wire \rnout[19]_i_3__0_n_0 ;
  wire \rnout[19]_i_3_n_0 ;
  wire \rnout[19]_i_4__0_n_0 ;
  wire \rnout[19]_i_4_n_0 ;
  wire \rnout[19]_i_5__0_n_0 ;
  wire \rnout[19]_i_5_n_0 ;
  wire \rnout[19]_i_6__0_n_0 ;
  wire \rnout[19]_i_6_n_0 ;
  wire \rnout[19]_i_7__0_n_0 ;
  wire \rnout[19]_i_7_n_0 ;
  wire \rnout[19]_i_8__0_n_0 ;
  wire \rnout[19]_i_8_n_0 ;
  wire \rnout[19]_i_9__0_n_0 ;
  wire \rnout[19]_i_9_n_0 ;
  wire \rnout[23]_i_2__0_n_0 ;
  wire \rnout[23]_i_2_n_0 ;
  wire \rnout[23]_i_3__0_n_0 ;
  wire \rnout[23]_i_3_n_0 ;
  wire \rnout[23]_i_4__0_n_0 ;
  wire \rnout[23]_i_4_n_0 ;
  wire \rnout[23]_i_5__0_n_0 ;
  wire \rnout[23]_i_5_n_0 ;
  wire \rnout[23]_i_6__0_n_0 ;
  wire \rnout[23]_i_6_n_0 ;
  wire \rnout[23]_i_7__0_n_0 ;
  wire \rnout[23]_i_7_n_0 ;
  wire \rnout[23]_i_8__0_n_0 ;
  wire \rnout[23]_i_8_n_0 ;
  wire \rnout[23]_i_9__0_n_0 ;
  wire \rnout[23]_i_9_n_0 ;
  wire \rnout[27]_i_2__0_n_0 ;
  wire \rnout[27]_i_2_n_0 ;
  wire \rnout[27]_i_3__0_n_0 ;
  wire \rnout[27]_i_3_n_0 ;
  wire \rnout[27]_i_4__0_n_0 ;
  wire \rnout[27]_i_4_n_0 ;
  wire \rnout[27]_i_5__0_n_0 ;
  wire \rnout[27]_i_5_n_0 ;
  wire \rnout[27]_i_6__0_n_0 ;
  wire \rnout[27]_i_6_n_0 ;
  wire \rnout[27]_i_7__0_n_0 ;
  wire \rnout[27]_i_7_n_0 ;
  wire \rnout[27]_i_8__0_n_0 ;
  wire \rnout[27]_i_8_n_0 ;
  wire \rnout[27]_i_9__0_n_0 ;
  wire \rnout[27]_i_9_n_0 ;
  wire \rnout[31]_i_3__0_n_0 ;
  wire \rnout[31]_i_3_n_0 ;
  wire \rnout[31]_i_4__0_n_0 ;
  wire \rnout[31]_i_4_n_0 ;
  wire \rnout[31]_i_5__0_n_0 ;
  wire \rnout[31]_i_5_n_0 ;
  wire \rnout[31]_i_6__0_n_0 ;
  wire \rnout[31]_i_6_n_0 ;
  wire \rnout[31]_i_7__0_n_0 ;
  wire \rnout[31]_i_7_n_0 ;
  wire \rnout[31]_i_8__0_n_0 ;
  wire \rnout[31]_i_8_n_0 ;
  wire \rnout[31]_i_9__0_n_0 ;
  wire \rnout[31]_i_9_n_0 ;
  wire \rnout[3]_i_10__0_n_0 ;
  wire \rnout[3]_i_10_n_0 ;
  wire \rnout[3]_i_2__0_n_0 ;
  wire \rnout[3]_i_3__0_n_0 ;
  wire \rnout[3]_i_3_n_0 ;
  wire \rnout[3]_i_4__0_n_0 ;
  wire \rnout[3]_i_4_n_0 ;
  wire \rnout[3]_i_5__0_n_0 ;
  wire \rnout[3]_i_5_n_0 ;
  wire \rnout[3]_i_6__0_n_0 ;
  wire \rnout[3]_i_6_n_0 ;
  wire \rnout[3]_i_7__0_n_0 ;
  wire \rnout[3]_i_7_n_0 ;
  wire \rnout[3]_i_8__0_n_0 ;
  wire \rnout[3]_i_8_n_0 ;
  wire \rnout[3]_i_9__0_n_0 ;
  wire \rnout[3]_i_9_n_0 ;
  wire \rnout[7]_i_2__0_n_0 ;
  wire \rnout[7]_i_2_n_0 ;
  wire \rnout[7]_i_3__0_n_0 ;
  wire \rnout[7]_i_3_n_0 ;
  wire \rnout[7]_i_4__0_n_0 ;
  wire \rnout[7]_i_4_n_0 ;
  wire \rnout[7]_i_5__0_n_0 ;
  wire \rnout[7]_i_5_n_0 ;
  wire \rnout[7]_i_6__0_n_0 ;
  wire \rnout[7]_i_6_n_0 ;
  wire \rnout[7]_i_7__0_n_0 ;
  wire \rnout[7]_i_7_n_0 ;
  wire \rnout[7]_i_8__0_n_0 ;
  wire \rnout[7]_i_8_n_0 ;
  wire \rnout[7]_i_9__0_n_0 ;
  wire \rnout[7]_i_9_n_0 ;
  wire \rnout_reg[11]_i_1__0_n_0 ;
  wire \rnout_reg[11]_i_1_n_0 ;
  wire \rnout_reg[15]_i_1__0_n_0 ;
  wire \rnout_reg[15]_i_1_n_0 ;
  wire \rnout_reg[19]_i_1__0_n_0 ;
  wire \rnout_reg[19]_i_1_n_0 ;
  wire \rnout_reg[23]_i_1__0_n_0 ;
  wire \rnout_reg[23]_i_1_n_0 ;
  wire \rnout_reg[27]_i_1__0_n_0 ;
  wire \rnout_reg[27]_i_1_n_0 ;
  wire [31:0]\rnout_reg[31] ;
  wire \rnout_reg[3]_i_1__0_n_0 ;
  wire \rnout_reg[3]_i_1_n_0 ;
  wire \rnout_reg[7]_i_1__0_n_0 ;
  wire \rnout_reg[7]_i_1_n_0 ;
  wire rst_IBUF;
  wire [2:0]\NLW_rnout_reg[11]_i_1_CO_UNCONNECTED ;
  wire [2:0]\NLW_rnout_reg[11]_i_1__0_CO_UNCONNECTED ;
  wire [2:0]\NLW_rnout_reg[15]_i_1_CO_UNCONNECTED ;
  wire [2:0]\NLW_rnout_reg[15]_i_1__0_CO_UNCONNECTED ;
  wire [2:0]\NLW_rnout_reg[19]_i_1_CO_UNCONNECTED ;
  wire [2:0]\NLW_rnout_reg[19]_i_1__0_CO_UNCONNECTED ;
  wire [2:0]\NLW_rnout_reg[23]_i_1_CO_UNCONNECTED ;
  wire [2:0]\NLW_rnout_reg[23]_i_1__0_CO_UNCONNECTED ;
  wire [2:0]\NLW_rnout_reg[27]_i_1_CO_UNCONNECTED ;
  wire [2:0]\NLW_rnout_reg[27]_i_1__0_CO_UNCONNECTED ;
  wire [3:0]\NLW_rnout_reg[31]_i_2_CO_UNCONNECTED ;
  wire [3:0]\NLW_rnout_reg[31]_i_2__0_CO_UNCONNECTED ;
  wire [2:0]\NLW_rnout_reg[3]_i_1_CO_UNCONNECTED ;
  wire [2:0]\NLW_rnout_reg[3]_i_1__0_CO_UNCONNECTED ;
  wire [2:0]\NLW_rnout_reg[7]_i_1_CO_UNCONNECTED ;
  wire [2:0]\NLW_rnout_reg[7]_i_1__0_CO_UNCONNECTED ;

  LUT6 #(
    .INIT(64'h0000000055005F44)) 
    \FSM_sequential_cState[0]_i_1 
       (.I0(\FSM_sequential_cState_reg_n_0_[0] ),
        .I1(go_IBUF),
        .I2(CO),
        .I3(\FSM_sequential_cState_reg_n_0_[1] ),
        .I4(\FSM_sequential_cState_reg_n_0_[2] ),
        .I5(rst_IBUF),
        .O(\FSM_sequential_cState[0]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h000000005E5E5E7E)) 
    \FSM_sequential_cState[1]_i_1 
       (.I0(\FSM_sequential_cState_reg_n_0_[0] ),
        .I1(\FSM_sequential_cState_reg_n_0_[2] ),
        .I2(\FSM_sequential_cState_reg_n_0_[1] ),
        .I3(CO),
        .I4(\FSM_sequential_cState_reg[1]_0 ),
        .I5(rst_IBUF),
        .O(\FSM_sequential_cState[1]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'h0038)) 
    \FSM_sequential_cState[2]_i_1 
       (.I0(\FSM_sequential_cState_reg_n_0_[0] ),
        .I1(\FSM_sequential_cState_reg_n_0_[1] ),
        .I2(\FSM_sequential_cState_reg_n_0_[2] ),
        .I3(rst_IBUF),
        .O(\FSM_sequential_cState[2]_i_1_n_0 ));
  (* FSM_ENCODED_STATES = "c:010,d:011,g:110,a:000,b:001,h:111,f:101,e:100" *) 
  FDRE #(
    .INIT(1'b0)) 
    \FSM_sequential_cState_reg[0] 
       (.C(CLK),
        .CE(1'b1),
        .D(\FSM_sequential_cState[0]_i_1_n_0 ),
        .Q(\FSM_sequential_cState_reg_n_0_[0] ),
        .R(1'b0));
  (* FSM_ENCODED_STATES = "c:010,d:011,g:110,a:000,b:001,h:111,f:101,e:100" *) 
  FDRE #(
    .INIT(1'b0)) 
    \FSM_sequential_cState_reg[1] 
       (.C(CLK),
        .CE(1'b1),
        .D(\FSM_sequential_cState[1]_i_1_n_0 ),
        .Q(\FSM_sequential_cState_reg_n_0_[1] ),
        .R(1'b0));
  (* FSM_ENCODED_STATES = "c:010,d:011,g:110,a:000,b:001,h:111,f:101,e:100" *) 
  FDRE #(
    .INIT(1'b0)) 
    \FSM_sequential_cState_reg[2] 
       (.C(CLK),
        .CE(1'b1),
        .D(\FSM_sequential_cState[2]_i_1_n_0 ),
        .Q(\FSM_sequential_cState_reg_n_0_[2] ),
        .R(1'b0));
  LUT3 #(
    .INIT(8'h80)) 
    output_en
       (.I0(\FSM_sequential_cState_reg_n_0_[1] ),
        .I1(\FSM_sequential_cState_reg_n_0_[0] ),
        .I2(\FSM_sequential_cState_reg_n_0_[2] ),
        .O(E));
  LUT4 #(
    .INIT(16'h0024)) 
    \rnout[11]_i_2 
       (.I0(\FSM_sequential_cState_reg_n_0_[2] ),
        .I1(\FSM_sequential_cState_reg_n_0_[1] ),
        .I2(\FSM_sequential_cState_reg_n_0_[0] ),
        .I3(Q[11]),
        .O(\rnout[11]_i_2_n_0 ));
  LUT4 #(
    .INIT(16'h0014)) 
    \rnout[11]_i_2__0 
       (.I0(\FSM_sequential_cState_reg_n_0_[0] ),
        .I1(\FSM_sequential_cState_reg_n_0_[1] ),
        .I2(\FSM_sequential_cState_reg_n_0_[2] ),
        .I3(\rnout_reg[31] [11]),
        .O(\rnout[11]_i_2__0_n_0 ));
  LUT4 #(
    .INIT(16'h0024)) 
    \rnout[11]_i_3 
       (.I0(\FSM_sequential_cState_reg_n_0_[2] ),
        .I1(\FSM_sequential_cState_reg_n_0_[1] ),
        .I2(\FSM_sequential_cState_reg_n_0_[0] ),
        .I3(Q[10]),
        .O(\rnout[11]_i_3_n_0 ));
  LUT4 #(
    .INIT(16'h0014)) 
    \rnout[11]_i_3__0 
       (.I0(\FSM_sequential_cState_reg_n_0_[0] ),
        .I1(\FSM_sequential_cState_reg_n_0_[1] ),
        .I2(\FSM_sequential_cState_reg_n_0_[2] ),
        .I3(\rnout_reg[31] [10]),
        .O(\rnout[11]_i_3__0_n_0 ));
  LUT4 #(
    .INIT(16'h0024)) 
    \rnout[11]_i_4 
       (.I0(\FSM_sequential_cState_reg_n_0_[2] ),
        .I1(\FSM_sequential_cState_reg_n_0_[1] ),
        .I2(\FSM_sequential_cState_reg_n_0_[0] ),
        .I3(Q[9]),
        .O(\rnout[11]_i_4_n_0 ));
  LUT4 #(
    .INIT(16'h0014)) 
    \rnout[11]_i_4__0 
       (.I0(\FSM_sequential_cState_reg_n_0_[0] ),
        .I1(\FSM_sequential_cState_reg_n_0_[1] ),
        .I2(\FSM_sequential_cState_reg_n_0_[2] ),
        .I3(\rnout_reg[31] [9]),
        .O(\rnout[11]_i_4__0_n_0 ));
  LUT4 #(
    .INIT(16'h0024)) 
    \rnout[11]_i_5 
       (.I0(\FSM_sequential_cState_reg_n_0_[2] ),
        .I1(\FSM_sequential_cState_reg_n_0_[1] ),
        .I2(\FSM_sequential_cState_reg_n_0_[0] ),
        .I3(Q[8]),
        .O(\rnout[11]_i_5_n_0 ));
  LUT4 #(
    .INIT(16'h0014)) 
    \rnout[11]_i_5__0 
       (.I0(\FSM_sequential_cState_reg_n_0_[0] ),
        .I1(\FSM_sequential_cState_reg_n_0_[1] ),
        .I2(\FSM_sequential_cState_reg_n_0_[2] ),
        .I3(\rnout_reg[31] [8]),
        .O(\rnout[11]_i_5__0_n_0 ));
  LUT6 #(
    .INIT(64'hCCCACACCCCC5C5CC)) 
    \rnout[11]_i_6 
       (.I0(\rnout_reg[31] [11]),
        .I1(in1_IBUF[11]),
        .I2(\FSM_sequential_cState_reg_n_0_[0] ),
        .I3(\FSM_sequential_cState_reg_n_0_[1] ),
        .I4(\FSM_sequential_cState_reg_n_0_[2] ),
        .I5(Q[11]),
        .O(\rnout[11]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'hCCACCACCCC5CC5CC)) 
    \rnout[11]_i_6__0 
       (.I0(Q[11]),
        .I1(in2_IBUF[11]),
        .I2(\FSM_sequential_cState_reg_n_0_[2] ),
        .I3(\FSM_sequential_cState_reg_n_0_[1] ),
        .I4(\FSM_sequential_cState_reg_n_0_[0] ),
        .I5(\rnout_reg[31] [11]),
        .O(\rnout[11]_i_6__0_n_0 ));
  LUT6 #(
    .INIT(64'hCCCACACCCCC5C5CC)) 
    \rnout[11]_i_7 
       (.I0(\rnout_reg[31] [10]),
        .I1(in1_IBUF[10]),
        .I2(\FSM_sequential_cState_reg_n_0_[0] ),
        .I3(\FSM_sequential_cState_reg_n_0_[1] ),
        .I4(\FSM_sequential_cState_reg_n_0_[2] ),
        .I5(Q[10]),
        .O(\rnout[11]_i_7_n_0 ));
  LUT6 #(
    .INIT(64'hCCACCACCCC5CC5CC)) 
    \rnout[11]_i_7__0 
       (.I0(Q[10]),
        .I1(in2_IBUF[10]),
        .I2(\FSM_sequential_cState_reg_n_0_[2] ),
        .I3(\FSM_sequential_cState_reg_n_0_[1] ),
        .I4(\FSM_sequential_cState_reg_n_0_[0] ),
        .I5(\rnout_reg[31] [10]),
        .O(\rnout[11]_i_7__0_n_0 ));
  LUT6 #(
    .INIT(64'hCCCACACCCCC5C5CC)) 
    \rnout[11]_i_8 
       (.I0(\rnout_reg[31] [9]),
        .I1(in1_IBUF[9]),
        .I2(\FSM_sequential_cState_reg_n_0_[0] ),
        .I3(\FSM_sequential_cState_reg_n_0_[1] ),
        .I4(\FSM_sequential_cState_reg_n_0_[2] ),
        .I5(Q[9]),
        .O(\rnout[11]_i_8_n_0 ));
  LUT6 #(
    .INIT(64'hCCACCACCCC5CC5CC)) 
    \rnout[11]_i_8__0 
       (.I0(Q[9]),
        .I1(in2_IBUF[9]),
        .I2(\FSM_sequential_cState_reg_n_0_[2] ),
        .I3(\FSM_sequential_cState_reg_n_0_[1] ),
        .I4(\FSM_sequential_cState_reg_n_0_[0] ),
        .I5(\rnout_reg[31] [9]),
        .O(\rnout[11]_i_8__0_n_0 ));
  LUT6 #(
    .INIT(64'hCCCACACCCCC5C5CC)) 
    \rnout[11]_i_9 
       (.I0(\rnout_reg[31] [8]),
        .I1(in1_IBUF[8]),
        .I2(\FSM_sequential_cState_reg_n_0_[0] ),
        .I3(\FSM_sequential_cState_reg_n_0_[1] ),
        .I4(\FSM_sequential_cState_reg_n_0_[2] ),
        .I5(Q[8]),
        .O(\rnout[11]_i_9_n_0 ));
  LUT6 #(
    .INIT(64'hCCACCACCCC5CC5CC)) 
    \rnout[11]_i_9__0 
       (.I0(Q[8]),
        .I1(in2_IBUF[8]),
        .I2(\FSM_sequential_cState_reg_n_0_[2] ),
        .I3(\FSM_sequential_cState_reg_n_0_[1] ),
        .I4(\FSM_sequential_cState_reg_n_0_[0] ),
        .I5(\rnout_reg[31] [8]),
        .O(\rnout[11]_i_9__0_n_0 ));
  LUT4 #(
    .INIT(16'h0024)) 
    \rnout[15]_i_2 
       (.I0(\FSM_sequential_cState_reg_n_0_[2] ),
        .I1(\FSM_sequential_cState_reg_n_0_[1] ),
        .I2(\FSM_sequential_cState_reg_n_0_[0] ),
        .I3(Q[15]),
        .O(\rnout[15]_i_2_n_0 ));
  LUT4 #(
    .INIT(16'h0014)) 
    \rnout[15]_i_2__0 
       (.I0(\FSM_sequential_cState_reg_n_0_[0] ),
        .I1(\FSM_sequential_cState_reg_n_0_[1] ),
        .I2(\FSM_sequential_cState_reg_n_0_[2] ),
        .I3(\rnout_reg[31] [15]),
        .O(\rnout[15]_i_2__0_n_0 ));
  LUT4 #(
    .INIT(16'h0024)) 
    \rnout[15]_i_3 
       (.I0(\FSM_sequential_cState_reg_n_0_[2] ),
        .I1(\FSM_sequential_cState_reg_n_0_[1] ),
        .I2(\FSM_sequential_cState_reg_n_0_[0] ),
        .I3(Q[14]),
        .O(\rnout[15]_i_3_n_0 ));
  LUT4 #(
    .INIT(16'h0014)) 
    \rnout[15]_i_3__0 
       (.I0(\FSM_sequential_cState_reg_n_0_[0] ),
        .I1(\FSM_sequential_cState_reg_n_0_[1] ),
        .I2(\FSM_sequential_cState_reg_n_0_[2] ),
        .I3(\rnout_reg[31] [14]),
        .O(\rnout[15]_i_3__0_n_0 ));
  LUT4 #(
    .INIT(16'h0024)) 
    \rnout[15]_i_4 
       (.I0(\FSM_sequential_cState_reg_n_0_[2] ),
        .I1(\FSM_sequential_cState_reg_n_0_[1] ),
        .I2(\FSM_sequential_cState_reg_n_0_[0] ),
        .I3(Q[13]),
        .O(\rnout[15]_i_4_n_0 ));
  LUT4 #(
    .INIT(16'h0014)) 
    \rnout[15]_i_4__0 
       (.I0(\FSM_sequential_cState_reg_n_0_[0] ),
        .I1(\FSM_sequential_cState_reg_n_0_[1] ),
        .I2(\FSM_sequential_cState_reg_n_0_[2] ),
        .I3(\rnout_reg[31] [13]),
        .O(\rnout[15]_i_4__0_n_0 ));
  LUT4 #(
    .INIT(16'h0024)) 
    \rnout[15]_i_5 
       (.I0(\FSM_sequential_cState_reg_n_0_[2] ),
        .I1(\FSM_sequential_cState_reg_n_0_[1] ),
        .I2(\FSM_sequential_cState_reg_n_0_[0] ),
        .I3(Q[12]),
        .O(\rnout[15]_i_5_n_0 ));
  LUT4 #(
    .INIT(16'h0014)) 
    \rnout[15]_i_5__0 
       (.I0(\FSM_sequential_cState_reg_n_0_[0] ),
        .I1(\FSM_sequential_cState_reg_n_0_[1] ),
        .I2(\FSM_sequential_cState_reg_n_0_[2] ),
        .I3(\rnout_reg[31] [12]),
        .O(\rnout[15]_i_5__0_n_0 ));
  LUT6 #(
    .INIT(64'hCCCACACCCCC5C5CC)) 
    \rnout[15]_i_6 
       (.I0(\rnout_reg[31] [15]),
        .I1(in1_IBUF[15]),
        .I2(\FSM_sequential_cState_reg_n_0_[0] ),
        .I3(\FSM_sequential_cState_reg_n_0_[1] ),
        .I4(\FSM_sequential_cState_reg_n_0_[2] ),
        .I5(Q[15]),
        .O(\rnout[15]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'hCCACCACCCC5CC5CC)) 
    \rnout[15]_i_6__0 
       (.I0(Q[15]),
        .I1(in2_IBUF[15]),
        .I2(\FSM_sequential_cState_reg_n_0_[2] ),
        .I3(\FSM_sequential_cState_reg_n_0_[1] ),
        .I4(\FSM_sequential_cState_reg_n_0_[0] ),
        .I5(\rnout_reg[31] [15]),
        .O(\rnout[15]_i_6__0_n_0 ));
  LUT6 #(
    .INIT(64'hCCCACACCCCC5C5CC)) 
    \rnout[15]_i_7 
       (.I0(\rnout_reg[31] [14]),
        .I1(in1_IBUF[14]),
        .I2(\FSM_sequential_cState_reg_n_0_[0] ),
        .I3(\FSM_sequential_cState_reg_n_0_[1] ),
        .I4(\FSM_sequential_cState_reg_n_0_[2] ),
        .I5(Q[14]),
        .O(\rnout[15]_i_7_n_0 ));
  LUT6 #(
    .INIT(64'hCCACCACCCC5CC5CC)) 
    \rnout[15]_i_7__0 
       (.I0(Q[14]),
        .I1(in2_IBUF[14]),
        .I2(\FSM_sequential_cState_reg_n_0_[2] ),
        .I3(\FSM_sequential_cState_reg_n_0_[1] ),
        .I4(\FSM_sequential_cState_reg_n_0_[0] ),
        .I5(\rnout_reg[31] [14]),
        .O(\rnout[15]_i_7__0_n_0 ));
  LUT6 #(
    .INIT(64'hCCCACACCCCC5C5CC)) 
    \rnout[15]_i_8 
       (.I0(\rnout_reg[31] [13]),
        .I1(in1_IBUF[13]),
        .I2(\FSM_sequential_cState_reg_n_0_[0] ),
        .I3(\FSM_sequential_cState_reg_n_0_[1] ),
        .I4(\FSM_sequential_cState_reg_n_0_[2] ),
        .I5(Q[13]),
        .O(\rnout[15]_i_8_n_0 ));
  LUT6 #(
    .INIT(64'hCCACCACCCC5CC5CC)) 
    \rnout[15]_i_8__0 
       (.I0(Q[13]),
        .I1(in2_IBUF[13]),
        .I2(\FSM_sequential_cState_reg_n_0_[2] ),
        .I3(\FSM_sequential_cState_reg_n_0_[1] ),
        .I4(\FSM_sequential_cState_reg_n_0_[0] ),
        .I5(\rnout_reg[31] [13]),
        .O(\rnout[15]_i_8__0_n_0 ));
  LUT6 #(
    .INIT(64'hCCCACACCCCC5C5CC)) 
    \rnout[15]_i_9 
       (.I0(\rnout_reg[31] [12]),
        .I1(in1_IBUF[12]),
        .I2(\FSM_sequential_cState_reg_n_0_[0] ),
        .I3(\FSM_sequential_cState_reg_n_0_[1] ),
        .I4(\FSM_sequential_cState_reg_n_0_[2] ),
        .I5(Q[12]),
        .O(\rnout[15]_i_9_n_0 ));
  LUT6 #(
    .INIT(64'hCCACCACCCC5CC5CC)) 
    \rnout[15]_i_9__0 
       (.I0(Q[12]),
        .I1(in2_IBUF[12]),
        .I2(\FSM_sequential_cState_reg_n_0_[2] ),
        .I3(\FSM_sequential_cState_reg_n_0_[1] ),
        .I4(\FSM_sequential_cState_reg_n_0_[0] ),
        .I5(\rnout_reg[31] [12]),
        .O(\rnout[15]_i_9__0_n_0 ));
  LUT4 #(
    .INIT(16'h0024)) 
    \rnout[19]_i_2 
       (.I0(\FSM_sequential_cState_reg_n_0_[2] ),
        .I1(\FSM_sequential_cState_reg_n_0_[1] ),
        .I2(\FSM_sequential_cState_reg_n_0_[0] ),
        .I3(Q[19]),
        .O(\rnout[19]_i_2_n_0 ));
  LUT4 #(
    .INIT(16'h0014)) 
    \rnout[19]_i_2__0 
       (.I0(\FSM_sequential_cState_reg_n_0_[0] ),
        .I1(\FSM_sequential_cState_reg_n_0_[1] ),
        .I2(\FSM_sequential_cState_reg_n_0_[2] ),
        .I3(\rnout_reg[31] [19]),
        .O(\rnout[19]_i_2__0_n_0 ));
  LUT4 #(
    .INIT(16'h0024)) 
    \rnout[19]_i_3 
       (.I0(\FSM_sequential_cState_reg_n_0_[2] ),
        .I1(\FSM_sequential_cState_reg_n_0_[1] ),
        .I2(\FSM_sequential_cState_reg_n_0_[0] ),
        .I3(Q[18]),
        .O(\rnout[19]_i_3_n_0 ));
  LUT4 #(
    .INIT(16'h0014)) 
    \rnout[19]_i_3__0 
       (.I0(\FSM_sequential_cState_reg_n_0_[0] ),
        .I1(\FSM_sequential_cState_reg_n_0_[1] ),
        .I2(\FSM_sequential_cState_reg_n_0_[2] ),
        .I3(\rnout_reg[31] [18]),
        .O(\rnout[19]_i_3__0_n_0 ));
  LUT4 #(
    .INIT(16'h0024)) 
    \rnout[19]_i_4 
       (.I0(\FSM_sequential_cState_reg_n_0_[2] ),
        .I1(\FSM_sequential_cState_reg_n_0_[1] ),
        .I2(\FSM_sequential_cState_reg_n_0_[0] ),
        .I3(Q[17]),
        .O(\rnout[19]_i_4_n_0 ));
  LUT4 #(
    .INIT(16'h0014)) 
    \rnout[19]_i_4__0 
       (.I0(\FSM_sequential_cState_reg_n_0_[0] ),
        .I1(\FSM_sequential_cState_reg_n_0_[1] ),
        .I2(\FSM_sequential_cState_reg_n_0_[2] ),
        .I3(\rnout_reg[31] [17]),
        .O(\rnout[19]_i_4__0_n_0 ));
  LUT4 #(
    .INIT(16'h0024)) 
    \rnout[19]_i_5 
       (.I0(\FSM_sequential_cState_reg_n_0_[2] ),
        .I1(\FSM_sequential_cState_reg_n_0_[1] ),
        .I2(\FSM_sequential_cState_reg_n_0_[0] ),
        .I3(Q[16]),
        .O(\rnout[19]_i_5_n_0 ));
  LUT4 #(
    .INIT(16'h0014)) 
    \rnout[19]_i_5__0 
       (.I0(\FSM_sequential_cState_reg_n_0_[0] ),
        .I1(\FSM_sequential_cState_reg_n_0_[1] ),
        .I2(\FSM_sequential_cState_reg_n_0_[2] ),
        .I3(\rnout_reg[31] [16]),
        .O(\rnout[19]_i_5__0_n_0 ));
  LUT6 #(
    .INIT(64'hCCCACACCCCC5C5CC)) 
    \rnout[19]_i_6 
       (.I0(\rnout_reg[31] [19]),
        .I1(in1_IBUF[19]),
        .I2(\FSM_sequential_cState_reg_n_0_[0] ),
        .I3(\FSM_sequential_cState_reg_n_0_[1] ),
        .I4(\FSM_sequential_cState_reg_n_0_[2] ),
        .I5(Q[19]),
        .O(\rnout[19]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'hCCACCACCCC5CC5CC)) 
    \rnout[19]_i_6__0 
       (.I0(Q[19]),
        .I1(in2_IBUF[19]),
        .I2(\FSM_sequential_cState_reg_n_0_[2] ),
        .I3(\FSM_sequential_cState_reg_n_0_[1] ),
        .I4(\FSM_sequential_cState_reg_n_0_[0] ),
        .I5(\rnout_reg[31] [19]),
        .O(\rnout[19]_i_6__0_n_0 ));
  LUT6 #(
    .INIT(64'hCCCACACCCCC5C5CC)) 
    \rnout[19]_i_7 
       (.I0(\rnout_reg[31] [18]),
        .I1(in1_IBUF[18]),
        .I2(\FSM_sequential_cState_reg_n_0_[0] ),
        .I3(\FSM_sequential_cState_reg_n_0_[1] ),
        .I4(\FSM_sequential_cState_reg_n_0_[2] ),
        .I5(Q[18]),
        .O(\rnout[19]_i_7_n_0 ));
  LUT6 #(
    .INIT(64'hCCACCACCCC5CC5CC)) 
    \rnout[19]_i_7__0 
       (.I0(Q[18]),
        .I1(in2_IBUF[18]),
        .I2(\FSM_sequential_cState_reg_n_0_[2] ),
        .I3(\FSM_sequential_cState_reg_n_0_[1] ),
        .I4(\FSM_sequential_cState_reg_n_0_[0] ),
        .I5(\rnout_reg[31] [18]),
        .O(\rnout[19]_i_7__0_n_0 ));
  LUT6 #(
    .INIT(64'hCCCACACCCCC5C5CC)) 
    \rnout[19]_i_8 
       (.I0(\rnout_reg[31] [17]),
        .I1(in1_IBUF[17]),
        .I2(\FSM_sequential_cState_reg_n_0_[0] ),
        .I3(\FSM_sequential_cState_reg_n_0_[1] ),
        .I4(\FSM_sequential_cState_reg_n_0_[2] ),
        .I5(Q[17]),
        .O(\rnout[19]_i_8_n_0 ));
  LUT6 #(
    .INIT(64'hCCACCACCCC5CC5CC)) 
    \rnout[19]_i_8__0 
       (.I0(Q[17]),
        .I1(in2_IBUF[17]),
        .I2(\FSM_sequential_cState_reg_n_0_[2] ),
        .I3(\FSM_sequential_cState_reg_n_0_[1] ),
        .I4(\FSM_sequential_cState_reg_n_0_[0] ),
        .I5(\rnout_reg[31] [17]),
        .O(\rnout[19]_i_8__0_n_0 ));
  LUT6 #(
    .INIT(64'hCCCACACCCCC5C5CC)) 
    \rnout[19]_i_9 
       (.I0(\rnout_reg[31] [16]),
        .I1(in1_IBUF[16]),
        .I2(\FSM_sequential_cState_reg_n_0_[0] ),
        .I3(\FSM_sequential_cState_reg_n_0_[1] ),
        .I4(\FSM_sequential_cState_reg_n_0_[2] ),
        .I5(Q[16]),
        .O(\rnout[19]_i_9_n_0 ));
  LUT6 #(
    .INIT(64'hCCACCACCCC5CC5CC)) 
    \rnout[19]_i_9__0 
       (.I0(Q[16]),
        .I1(in2_IBUF[16]),
        .I2(\FSM_sequential_cState_reg_n_0_[2] ),
        .I3(\FSM_sequential_cState_reg_n_0_[1] ),
        .I4(\FSM_sequential_cState_reg_n_0_[0] ),
        .I5(\rnout_reg[31] [16]),
        .O(\rnout[19]_i_9__0_n_0 ));
  LUT4 #(
    .INIT(16'h0024)) 
    \rnout[23]_i_2 
       (.I0(\FSM_sequential_cState_reg_n_0_[2] ),
        .I1(\FSM_sequential_cState_reg_n_0_[1] ),
        .I2(\FSM_sequential_cState_reg_n_0_[0] ),
        .I3(Q[23]),
        .O(\rnout[23]_i_2_n_0 ));
  LUT4 #(
    .INIT(16'h0014)) 
    \rnout[23]_i_2__0 
       (.I0(\FSM_sequential_cState_reg_n_0_[0] ),
        .I1(\FSM_sequential_cState_reg_n_0_[1] ),
        .I2(\FSM_sequential_cState_reg_n_0_[2] ),
        .I3(\rnout_reg[31] [23]),
        .O(\rnout[23]_i_2__0_n_0 ));
  LUT4 #(
    .INIT(16'h0024)) 
    \rnout[23]_i_3 
       (.I0(\FSM_sequential_cState_reg_n_0_[2] ),
        .I1(\FSM_sequential_cState_reg_n_0_[1] ),
        .I2(\FSM_sequential_cState_reg_n_0_[0] ),
        .I3(Q[22]),
        .O(\rnout[23]_i_3_n_0 ));
  LUT4 #(
    .INIT(16'h0014)) 
    \rnout[23]_i_3__0 
       (.I0(\FSM_sequential_cState_reg_n_0_[0] ),
        .I1(\FSM_sequential_cState_reg_n_0_[1] ),
        .I2(\FSM_sequential_cState_reg_n_0_[2] ),
        .I3(\rnout_reg[31] [22]),
        .O(\rnout[23]_i_3__0_n_0 ));
  LUT4 #(
    .INIT(16'h0024)) 
    \rnout[23]_i_4 
       (.I0(\FSM_sequential_cState_reg_n_0_[2] ),
        .I1(\FSM_sequential_cState_reg_n_0_[1] ),
        .I2(\FSM_sequential_cState_reg_n_0_[0] ),
        .I3(Q[21]),
        .O(\rnout[23]_i_4_n_0 ));
  LUT4 #(
    .INIT(16'h0014)) 
    \rnout[23]_i_4__0 
       (.I0(\FSM_sequential_cState_reg_n_0_[0] ),
        .I1(\FSM_sequential_cState_reg_n_0_[1] ),
        .I2(\FSM_sequential_cState_reg_n_0_[2] ),
        .I3(\rnout_reg[31] [21]),
        .O(\rnout[23]_i_4__0_n_0 ));
  LUT4 #(
    .INIT(16'h0024)) 
    \rnout[23]_i_5 
       (.I0(\FSM_sequential_cState_reg_n_0_[2] ),
        .I1(\FSM_sequential_cState_reg_n_0_[1] ),
        .I2(\FSM_sequential_cState_reg_n_0_[0] ),
        .I3(Q[20]),
        .O(\rnout[23]_i_5_n_0 ));
  LUT4 #(
    .INIT(16'h0014)) 
    \rnout[23]_i_5__0 
       (.I0(\FSM_sequential_cState_reg_n_0_[0] ),
        .I1(\FSM_sequential_cState_reg_n_0_[1] ),
        .I2(\FSM_sequential_cState_reg_n_0_[2] ),
        .I3(\rnout_reg[31] [20]),
        .O(\rnout[23]_i_5__0_n_0 ));
  LUT6 #(
    .INIT(64'hCCCACACCCCC5C5CC)) 
    \rnout[23]_i_6 
       (.I0(\rnout_reg[31] [23]),
        .I1(in1_IBUF[23]),
        .I2(\FSM_sequential_cState_reg_n_0_[0] ),
        .I3(\FSM_sequential_cState_reg_n_0_[1] ),
        .I4(\FSM_sequential_cState_reg_n_0_[2] ),
        .I5(Q[23]),
        .O(\rnout[23]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'hCCACCACCCC5CC5CC)) 
    \rnout[23]_i_6__0 
       (.I0(Q[23]),
        .I1(in2_IBUF[23]),
        .I2(\FSM_sequential_cState_reg_n_0_[2] ),
        .I3(\FSM_sequential_cState_reg_n_0_[1] ),
        .I4(\FSM_sequential_cState_reg_n_0_[0] ),
        .I5(\rnout_reg[31] [23]),
        .O(\rnout[23]_i_6__0_n_0 ));
  (* \PinAttr:I1:HOLD_DETOUR  = "1460" *) 
  LUT6 #(
    .INIT(64'hCCCACACCCCC5C5CC)) 
    \rnout[23]_i_7 
       (.I0(\rnout_reg[31] [22]),
        .I1(in1_IBUF[22]),
        .I2(\FSM_sequential_cState_reg_n_0_[0] ),
        .I3(\FSM_sequential_cState_reg_n_0_[1] ),
        .I4(\FSM_sequential_cState_reg_n_0_[2] ),
        .I5(Q[22]),
        .O(\rnout[23]_i_7_n_0 ));
  LUT6 #(
    .INIT(64'hCCACCACCCC5CC5CC)) 
    \rnout[23]_i_7__0 
       (.I0(Q[22]),
        .I1(in2_IBUF[22]),
        .I2(\FSM_sequential_cState_reg_n_0_[2] ),
        .I3(\FSM_sequential_cState_reg_n_0_[1] ),
        .I4(\FSM_sequential_cState_reg_n_0_[0] ),
        .I5(\rnout_reg[31] [22]),
        .O(\rnout[23]_i_7__0_n_0 ));
  LUT6 #(
    .INIT(64'hCCCACACCCCC5C5CC)) 
    \rnout[23]_i_8 
       (.I0(\rnout_reg[31] [21]),
        .I1(in1_IBUF[21]),
        .I2(\FSM_sequential_cState_reg_n_0_[0] ),
        .I3(\FSM_sequential_cState_reg_n_0_[1] ),
        .I4(\FSM_sequential_cState_reg_n_0_[2] ),
        .I5(Q[21]),
        .O(\rnout[23]_i_8_n_0 ));
  LUT6 #(
    .INIT(64'hCCACCACCCC5CC5CC)) 
    \rnout[23]_i_8__0 
       (.I0(Q[21]),
        .I1(in2_IBUF[21]),
        .I2(\FSM_sequential_cState_reg_n_0_[2] ),
        .I3(\FSM_sequential_cState_reg_n_0_[1] ),
        .I4(\FSM_sequential_cState_reg_n_0_[0] ),
        .I5(\rnout_reg[31] [21]),
        .O(\rnout[23]_i_8__0_n_0 ));
  LUT6 #(
    .INIT(64'hCCCACACCCCC5C5CC)) 
    \rnout[23]_i_9 
       (.I0(\rnout_reg[31] [20]),
        .I1(in1_IBUF[20]),
        .I2(\FSM_sequential_cState_reg_n_0_[0] ),
        .I3(\FSM_sequential_cState_reg_n_0_[1] ),
        .I4(\FSM_sequential_cState_reg_n_0_[2] ),
        .I5(Q[20]),
        .O(\rnout[23]_i_9_n_0 ));
  LUT6 #(
    .INIT(64'hCCACCACCCC5CC5CC)) 
    \rnout[23]_i_9__0 
       (.I0(Q[20]),
        .I1(in2_IBUF[20]),
        .I2(\FSM_sequential_cState_reg_n_0_[2] ),
        .I3(\FSM_sequential_cState_reg_n_0_[1] ),
        .I4(\FSM_sequential_cState_reg_n_0_[0] ),
        .I5(\rnout_reg[31] [20]),
        .O(\rnout[23]_i_9__0_n_0 ));
  LUT4 #(
    .INIT(16'h0024)) 
    \rnout[27]_i_2 
       (.I0(\FSM_sequential_cState_reg_n_0_[2] ),
        .I1(\FSM_sequential_cState_reg_n_0_[1] ),
        .I2(\FSM_sequential_cState_reg_n_0_[0] ),
        .I3(Q[27]),
        .O(\rnout[27]_i_2_n_0 ));
  LUT4 #(
    .INIT(16'h0014)) 
    \rnout[27]_i_2__0 
       (.I0(\FSM_sequential_cState_reg_n_0_[0] ),
        .I1(\FSM_sequential_cState_reg_n_0_[1] ),
        .I2(\FSM_sequential_cState_reg_n_0_[2] ),
        .I3(\rnout_reg[31] [27]),
        .O(\rnout[27]_i_2__0_n_0 ));
  LUT4 #(
    .INIT(16'h0024)) 
    \rnout[27]_i_3 
       (.I0(\FSM_sequential_cState_reg_n_0_[2] ),
        .I1(\FSM_sequential_cState_reg_n_0_[1] ),
        .I2(\FSM_sequential_cState_reg_n_0_[0] ),
        .I3(Q[26]),
        .O(\rnout[27]_i_3_n_0 ));
  LUT4 #(
    .INIT(16'h0014)) 
    \rnout[27]_i_3__0 
       (.I0(\FSM_sequential_cState_reg_n_0_[0] ),
        .I1(\FSM_sequential_cState_reg_n_0_[1] ),
        .I2(\FSM_sequential_cState_reg_n_0_[2] ),
        .I3(\rnout_reg[31] [26]),
        .O(\rnout[27]_i_3__0_n_0 ));
  LUT4 #(
    .INIT(16'h0024)) 
    \rnout[27]_i_4 
       (.I0(\FSM_sequential_cState_reg_n_0_[2] ),
        .I1(\FSM_sequential_cState_reg_n_0_[1] ),
        .I2(\FSM_sequential_cState_reg_n_0_[0] ),
        .I3(Q[25]),
        .O(\rnout[27]_i_4_n_0 ));
  LUT4 #(
    .INIT(16'h0014)) 
    \rnout[27]_i_4__0 
       (.I0(\FSM_sequential_cState_reg_n_0_[0] ),
        .I1(\FSM_sequential_cState_reg_n_0_[1] ),
        .I2(\FSM_sequential_cState_reg_n_0_[2] ),
        .I3(\rnout_reg[31] [25]),
        .O(\rnout[27]_i_4__0_n_0 ));
  LUT4 #(
    .INIT(16'h0024)) 
    \rnout[27]_i_5 
       (.I0(\FSM_sequential_cState_reg_n_0_[2] ),
        .I1(\FSM_sequential_cState_reg_n_0_[1] ),
        .I2(\FSM_sequential_cState_reg_n_0_[0] ),
        .I3(Q[24]),
        .O(\rnout[27]_i_5_n_0 ));
  LUT4 #(
    .INIT(16'h0014)) 
    \rnout[27]_i_5__0 
       (.I0(\FSM_sequential_cState_reg_n_0_[0] ),
        .I1(\FSM_sequential_cState_reg_n_0_[1] ),
        .I2(\FSM_sequential_cState_reg_n_0_[2] ),
        .I3(\rnout_reg[31] [24]),
        .O(\rnout[27]_i_5__0_n_0 ));
  LUT6 #(
    .INIT(64'hCCCACACCCCC5C5CC)) 
    \rnout[27]_i_6 
       (.I0(\rnout_reg[31] [27]),
        .I1(in1_IBUF[27]),
        .I2(\FSM_sequential_cState_reg_n_0_[0] ),
        .I3(\FSM_sequential_cState_reg_n_0_[1] ),
        .I4(\FSM_sequential_cState_reg_n_0_[2] ),
        .I5(Q[27]),
        .O(\rnout[27]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'hCCACCACCCC5CC5CC)) 
    \rnout[27]_i_6__0 
       (.I0(Q[27]),
        .I1(in2_IBUF[27]),
        .I2(\FSM_sequential_cState_reg_n_0_[2] ),
        .I3(\FSM_sequential_cState_reg_n_0_[1] ),
        .I4(\FSM_sequential_cState_reg_n_0_[0] ),
        .I5(\rnout_reg[31] [27]),
        .O(\rnout[27]_i_6__0_n_0 ));
  LUT6 #(
    .INIT(64'hCCCACACCCCC5C5CC)) 
    \rnout[27]_i_7 
       (.I0(\rnout_reg[31] [26]),
        .I1(in1_IBUF[26]),
        .I2(\FSM_sequential_cState_reg_n_0_[0] ),
        .I3(\FSM_sequential_cState_reg_n_0_[1] ),
        .I4(\FSM_sequential_cState_reg_n_0_[2] ),
        .I5(Q[26]),
        .O(\rnout[27]_i_7_n_0 ));
  LUT6 #(
    .INIT(64'hCCACCACCCC5CC5CC)) 
    \rnout[27]_i_7__0 
       (.I0(Q[26]),
        .I1(in2_IBUF[26]),
        .I2(\FSM_sequential_cState_reg_n_0_[2] ),
        .I3(\FSM_sequential_cState_reg_n_0_[1] ),
        .I4(\FSM_sequential_cState_reg_n_0_[0] ),
        .I5(\rnout_reg[31] [26]),
        .O(\rnout[27]_i_7__0_n_0 ));
  LUT6 #(
    .INIT(64'hCCCACACCCCC5C5CC)) 
    \rnout[27]_i_8 
       (.I0(\rnout_reg[31] [25]),
        .I1(in1_IBUF[25]),
        .I2(\FSM_sequential_cState_reg_n_0_[0] ),
        .I3(\FSM_sequential_cState_reg_n_0_[1] ),
        .I4(\FSM_sequential_cState_reg_n_0_[2] ),
        .I5(Q[25]),
        .O(\rnout[27]_i_8_n_0 ));
  LUT6 #(
    .INIT(64'hCCACCACCCC5CC5CC)) 
    \rnout[27]_i_8__0 
       (.I0(Q[25]),
        .I1(in2_IBUF[25]),
        .I2(\FSM_sequential_cState_reg_n_0_[2] ),
        .I3(\FSM_sequential_cState_reg_n_0_[1] ),
        .I4(\FSM_sequential_cState_reg_n_0_[0] ),
        .I5(\rnout_reg[31] [25]),
        .O(\rnout[27]_i_8__0_n_0 ));
  LUT6 #(
    .INIT(64'hCCCACACCCCC5C5CC)) 
    \rnout[27]_i_9 
       (.I0(\rnout_reg[31] [24]),
        .I1(in1_IBUF[24]),
        .I2(\FSM_sequential_cState_reg_n_0_[0] ),
        .I3(\FSM_sequential_cState_reg_n_0_[1] ),
        .I4(\FSM_sequential_cState_reg_n_0_[2] ),
        .I5(Q[24]),
        .O(\rnout[27]_i_9_n_0 ));
  LUT6 #(
    .INIT(64'hCCACCACCCC5CC5CC)) 
    \rnout[27]_i_9__0 
       (.I0(Q[24]),
        .I1(in2_IBUF[24]),
        .I2(\FSM_sequential_cState_reg_n_0_[2] ),
        .I3(\FSM_sequential_cState_reg_n_0_[1] ),
        .I4(\FSM_sequential_cState_reg_n_0_[0] ),
        .I5(\rnout_reg[31] [24]),
        .O(\rnout[27]_i_9__0_n_0 ));
  LUT3 #(
    .INIT(8'h06)) 
    \rnout[31]_i_1 
       (.I0(\FSM_sequential_cState_reg_n_0_[2] ),
        .I1(\FSM_sequential_cState_reg_n_0_[0] ),
        .I2(\FSM_sequential_cState_reg_n_0_[1] ),
        .O(\FSM_sequential_cState_reg[2]_0 ));
  LUT2 #(
    .INIT(4'h2)) 
    \rnout[31]_i_1__0 
       (.I0(\FSM_sequential_cState_reg_n_0_[0] ),
        .I1(\FSM_sequential_cState_reg_n_0_[1] ),
        .O(\FSM_sequential_cState_reg[0]_0 ));
  LUT4 #(
    .INIT(16'h0024)) 
    \rnout[31]_i_3 
       (.I0(\FSM_sequential_cState_reg_n_0_[2] ),
        .I1(\FSM_sequential_cState_reg_n_0_[1] ),
        .I2(\FSM_sequential_cState_reg_n_0_[0] ),
        .I3(Q[30]),
        .O(\rnout[31]_i_3_n_0 ));
  LUT4 #(
    .INIT(16'h0014)) 
    \rnout[31]_i_3__0 
       (.I0(\FSM_sequential_cState_reg_n_0_[0] ),
        .I1(\FSM_sequential_cState_reg_n_0_[1] ),
        .I2(\FSM_sequential_cState_reg_n_0_[2] ),
        .I3(\rnout_reg[31] [30]),
        .O(\rnout[31]_i_3__0_n_0 ));
  LUT4 #(
    .INIT(16'h0024)) 
    \rnout[31]_i_4 
       (.I0(\FSM_sequential_cState_reg_n_0_[2] ),
        .I1(\FSM_sequential_cState_reg_n_0_[1] ),
        .I2(\FSM_sequential_cState_reg_n_0_[0] ),
        .I3(Q[29]),
        .O(\rnout[31]_i_4_n_0 ));
  LUT4 #(
    .INIT(16'h0014)) 
    \rnout[31]_i_4__0 
       (.I0(\FSM_sequential_cState_reg_n_0_[0] ),
        .I1(\FSM_sequential_cState_reg_n_0_[1] ),
        .I2(\FSM_sequential_cState_reg_n_0_[2] ),
        .I3(\rnout_reg[31] [29]),
        .O(\rnout[31]_i_4__0_n_0 ));
  LUT4 #(
    .INIT(16'h0024)) 
    \rnout[31]_i_5 
       (.I0(\FSM_sequential_cState_reg_n_0_[2] ),
        .I1(\FSM_sequential_cState_reg_n_0_[1] ),
        .I2(\FSM_sequential_cState_reg_n_0_[0] ),
        .I3(Q[28]),
        .O(\rnout[31]_i_5_n_0 ));
  LUT4 #(
    .INIT(16'h0014)) 
    \rnout[31]_i_5__0 
       (.I0(\FSM_sequential_cState_reg_n_0_[0] ),
        .I1(\FSM_sequential_cState_reg_n_0_[1] ),
        .I2(\FSM_sequential_cState_reg_n_0_[2] ),
        .I3(\rnout_reg[31] [28]),
        .O(\rnout[31]_i_5__0_n_0 ));
  (* \PinAttr:I1:HOLD_DETOUR  = "1489" *) 
  LUT6 #(
    .INIT(64'hCCCACACCCCC5C5CC)) 
    \rnout[31]_i_6 
       (.I0(\rnout_reg[31] [31]),
        .I1(in1_IBUF[31]),
        .I2(\FSM_sequential_cState_reg_n_0_[0] ),
        .I3(\FSM_sequential_cState_reg_n_0_[1] ),
        .I4(\FSM_sequential_cState_reg_n_0_[2] ),
        .I5(Q[31]),
        .O(\rnout[31]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'hCCACCACCCC5CC5CC)) 
    \rnout[31]_i_6__0 
       (.I0(Q[31]),
        .I1(in2_IBUF[31]),
        .I2(\FSM_sequential_cState_reg_n_0_[2] ),
        .I3(\FSM_sequential_cState_reg_n_0_[1] ),
        .I4(\FSM_sequential_cState_reg_n_0_[0] ),
        .I5(\rnout_reg[31] [31]),
        .O(\rnout[31]_i_6__0_n_0 ));
  LUT6 #(
    .INIT(64'hCCCACACCCCC5C5CC)) 
    \rnout[31]_i_7 
       (.I0(\rnout_reg[31] [30]),
        .I1(in1_IBUF[30]),
        .I2(\FSM_sequential_cState_reg_n_0_[0] ),
        .I3(\FSM_sequential_cState_reg_n_0_[1] ),
        .I4(\FSM_sequential_cState_reg_n_0_[2] ),
        .I5(Q[30]),
        .O(\rnout[31]_i_7_n_0 ));
  LUT6 #(
    .INIT(64'hCCACCACCCC5CC5CC)) 
    \rnout[31]_i_7__0 
       (.I0(Q[30]),
        .I1(in2_IBUF[30]),
        .I2(\FSM_sequential_cState_reg_n_0_[2] ),
        .I3(\FSM_sequential_cState_reg_n_0_[1] ),
        .I4(\FSM_sequential_cState_reg_n_0_[0] ),
        .I5(\rnout_reg[31] [30]),
        .O(\rnout[31]_i_7__0_n_0 ));
  LUT6 #(
    .INIT(64'hCCCACACCCCC5C5CC)) 
    \rnout[31]_i_8 
       (.I0(\rnout_reg[31] [29]),
        .I1(in1_IBUF[29]),
        .I2(\FSM_sequential_cState_reg_n_0_[0] ),
        .I3(\FSM_sequential_cState_reg_n_0_[1] ),
        .I4(\FSM_sequential_cState_reg_n_0_[2] ),
        .I5(Q[29]),
        .O(\rnout[31]_i_8_n_0 ));
  LUT6 #(
    .INIT(64'hCCACCACCCC5CC5CC)) 
    \rnout[31]_i_8__0 
       (.I0(Q[29]),
        .I1(in2_IBUF[29]),
        .I2(\FSM_sequential_cState_reg_n_0_[2] ),
        .I3(\FSM_sequential_cState_reg_n_0_[1] ),
        .I4(\FSM_sequential_cState_reg_n_0_[0] ),
        .I5(\rnout_reg[31] [29]),
        .O(\rnout[31]_i_8__0_n_0 ));
  LUT6 #(
    .INIT(64'hCCCACACCCCC5C5CC)) 
    \rnout[31]_i_9 
       (.I0(\rnout_reg[31] [28]),
        .I1(in1_IBUF[28]),
        .I2(\FSM_sequential_cState_reg_n_0_[0] ),
        .I3(\FSM_sequential_cState_reg_n_0_[1] ),
        .I4(\FSM_sequential_cState_reg_n_0_[2] ),
        .I5(Q[28]),
        .O(\rnout[31]_i_9_n_0 ));
  LUT6 #(
    .INIT(64'hCCACCACCCC5CC5CC)) 
    \rnout[31]_i_9__0 
       (.I0(Q[28]),
        .I1(in2_IBUF[28]),
        .I2(\FSM_sequential_cState_reg_n_0_[2] ),
        .I3(\FSM_sequential_cState_reg_n_0_[1] ),
        .I4(\FSM_sequential_cState_reg_n_0_[0] ),
        .I5(\rnout_reg[31] [28]),
        .O(\rnout[31]_i_9__0_n_0 ));
  LUT6 #(
    .INIT(64'hCCCACACCCCC5C5CC)) 
    \rnout[3]_i_10 
       (.I0(\rnout_reg[31] [0]),
        .I1(in1_IBUF[0]),
        .I2(\FSM_sequential_cState_reg_n_0_[0] ),
        .I3(\FSM_sequential_cState_reg_n_0_[1] ),
        .I4(\FSM_sequential_cState_reg_n_0_[2] ),
        .I5(Q[0]),
        .O(\rnout[3]_i_10_n_0 ));
  LUT6 #(
    .INIT(64'hCCACCACCCC5CC5CC)) 
    \rnout[3]_i_10__0 
       (.I0(Q[0]),
        .I1(in2_IBUF[0]),
        .I2(\FSM_sequential_cState_reg_n_0_[2] ),
        .I3(\FSM_sequential_cState_reg_n_0_[1] ),
        .I4(\FSM_sequential_cState_reg_n_0_[0] ),
        .I5(\rnout_reg[31] [0]),
        .O(\rnout[3]_i_10__0_n_0 ));
  LUT3 #(
    .INIT(8'h24)) 
    \rnout[3]_i_2 
       (.I0(\FSM_sequential_cState_reg_n_0_[0] ),
        .I1(\FSM_sequential_cState_reg_n_0_[1] ),
        .I2(\FSM_sequential_cState_reg_n_0_[2] ),
        .O(b_sel));
  LUT3 #(
    .INIT(8'h06)) 
    \rnout[3]_i_2__0 
       (.I0(\FSM_sequential_cState_reg_n_0_[2] ),
        .I1(\FSM_sequential_cState_reg_n_0_[1] ),
        .I2(\FSM_sequential_cState_reg_n_0_[0] ),
        .O(\rnout[3]_i_2__0_n_0 ));
  LUT4 #(
    .INIT(16'h0024)) 
    \rnout[3]_i_3 
       (.I0(\FSM_sequential_cState_reg_n_0_[2] ),
        .I1(\FSM_sequential_cState_reg_n_0_[1] ),
        .I2(\FSM_sequential_cState_reg_n_0_[0] ),
        .I3(Q[3]),
        .O(\rnout[3]_i_3_n_0 ));
  LUT4 #(
    .INIT(16'h0014)) 
    \rnout[3]_i_3__0 
       (.I0(\FSM_sequential_cState_reg_n_0_[0] ),
        .I1(\FSM_sequential_cState_reg_n_0_[1] ),
        .I2(\FSM_sequential_cState_reg_n_0_[2] ),
        .I3(\rnout_reg[31] [3]),
        .O(\rnout[3]_i_3__0_n_0 ));
  LUT4 #(
    .INIT(16'h0024)) 
    \rnout[3]_i_4 
       (.I0(\FSM_sequential_cState_reg_n_0_[2] ),
        .I1(\FSM_sequential_cState_reg_n_0_[1] ),
        .I2(\FSM_sequential_cState_reg_n_0_[0] ),
        .I3(Q[2]),
        .O(\rnout[3]_i_4_n_0 ));
  LUT4 #(
    .INIT(16'h0014)) 
    \rnout[3]_i_4__0 
       (.I0(\FSM_sequential_cState_reg_n_0_[0] ),
        .I1(\FSM_sequential_cState_reg_n_0_[1] ),
        .I2(\FSM_sequential_cState_reg_n_0_[2] ),
        .I3(\rnout_reg[31] [2]),
        .O(\rnout[3]_i_4__0_n_0 ));
  LUT4 #(
    .INIT(16'h0024)) 
    \rnout[3]_i_5 
       (.I0(\FSM_sequential_cState_reg_n_0_[2] ),
        .I1(\FSM_sequential_cState_reg_n_0_[1] ),
        .I2(\FSM_sequential_cState_reg_n_0_[0] ),
        .I3(Q[1]),
        .O(\rnout[3]_i_5_n_0 ));
  LUT4 #(
    .INIT(16'h0014)) 
    \rnout[3]_i_5__0 
       (.I0(\FSM_sequential_cState_reg_n_0_[0] ),
        .I1(\FSM_sequential_cState_reg_n_0_[1] ),
        .I2(\FSM_sequential_cState_reg_n_0_[2] ),
        .I3(\rnout_reg[31] [1]),
        .O(\rnout[3]_i_5__0_n_0 ));
  LUT4 #(
    .INIT(16'h0024)) 
    \rnout[3]_i_6 
       (.I0(\FSM_sequential_cState_reg_n_0_[2] ),
        .I1(\FSM_sequential_cState_reg_n_0_[1] ),
        .I2(\FSM_sequential_cState_reg_n_0_[0] ),
        .I3(Q[0]),
        .O(\rnout[3]_i_6_n_0 ));
  LUT4 #(
    .INIT(16'h0014)) 
    \rnout[3]_i_6__0 
       (.I0(\FSM_sequential_cState_reg_n_0_[0] ),
        .I1(\FSM_sequential_cState_reg_n_0_[1] ),
        .I2(\FSM_sequential_cState_reg_n_0_[2] ),
        .I3(\rnout_reg[31] [0]),
        .O(\rnout[3]_i_6__0_n_0 ));
  LUT6 #(
    .INIT(64'hCCCACACCCCC5C5CC)) 
    \rnout[3]_i_7 
       (.I0(\rnout_reg[31] [3]),
        .I1(in1_IBUF[3]),
        .I2(\FSM_sequential_cState_reg_n_0_[0] ),
        .I3(\FSM_sequential_cState_reg_n_0_[1] ),
        .I4(\FSM_sequential_cState_reg_n_0_[2] ),
        .I5(Q[3]),
        .O(\rnout[3]_i_7_n_0 ));
  LUT6 #(
    .INIT(64'hCCACCACCCC5CC5CC)) 
    \rnout[3]_i_7__0 
       (.I0(Q[3]),
        .I1(in2_IBUF[3]),
        .I2(\FSM_sequential_cState_reg_n_0_[2] ),
        .I3(\FSM_sequential_cState_reg_n_0_[1] ),
        .I4(\FSM_sequential_cState_reg_n_0_[0] ),
        .I5(\rnout_reg[31] [3]),
        .O(\rnout[3]_i_7__0_n_0 ));
  LUT6 #(
    .INIT(64'hCCCACACCCCC5C5CC)) 
    \rnout[3]_i_8 
       (.I0(\rnout_reg[31] [2]),
        .I1(in1_IBUF[2]),
        .I2(\FSM_sequential_cState_reg_n_0_[0] ),
        .I3(\FSM_sequential_cState_reg_n_0_[1] ),
        .I4(\FSM_sequential_cState_reg_n_0_[2] ),
        .I5(Q[2]),
        .O(\rnout[3]_i_8_n_0 ));
  LUT6 #(
    .INIT(64'hCCACCACCCC5CC5CC)) 
    \rnout[3]_i_8__0 
       (.I0(Q[2]),
        .I1(in2_IBUF[2]),
        .I2(\FSM_sequential_cState_reg_n_0_[2] ),
        .I3(\FSM_sequential_cState_reg_n_0_[1] ),
        .I4(\FSM_sequential_cState_reg_n_0_[0] ),
        .I5(\rnout_reg[31] [2]),
        .O(\rnout[3]_i_8__0_n_0 ));
  LUT6 #(
    .INIT(64'hCCCACACCCCC5C5CC)) 
    \rnout[3]_i_9 
       (.I0(\rnout_reg[31] [1]),
        .I1(in1_IBUF[1]),
        .I2(\FSM_sequential_cState_reg_n_0_[0] ),
        .I3(\FSM_sequential_cState_reg_n_0_[1] ),
        .I4(\FSM_sequential_cState_reg_n_0_[2] ),
        .I5(Q[1]),
        .O(\rnout[3]_i_9_n_0 ));
  LUT6 #(
    .INIT(64'hCCACCACCCC5CC5CC)) 
    \rnout[3]_i_9__0 
       (.I0(Q[1]),
        .I1(in2_IBUF[1]),
        .I2(\FSM_sequential_cState_reg_n_0_[2] ),
        .I3(\FSM_sequential_cState_reg_n_0_[1] ),
        .I4(\FSM_sequential_cState_reg_n_0_[0] ),
        .I5(\rnout_reg[31] [1]),
        .O(\rnout[3]_i_9__0_n_0 ));
  LUT4 #(
    .INIT(16'h0024)) 
    \rnout[7]_i_2 
       (.I0(\FSM_sequential_cState_reg_n_0_[2] ),
        .I1(\FSM_sequential_cState_reg_n_0_[1] ),
        .I2(\FSM_sequential_cState_reg_n_0_[0] ),
        .I3(Q[7]),
        .O(\rnout[7]_i_2_n_0 ));
  LUT4 #(
    .INIT(16'h0014)) 
    \rnout[7]_i_2__0 
       (.I0(\FSM_sequential_cState_reg_n_0_[0] ),
        .I1(\FSM_sequential_cState_reg_n_0_[1] ),
        .I2(\FSM_sequential_cState_reg_n_0_[2] ),
        .I3(\rnout_reg[31] [7]),
        .O(\rnout[7]_i_2__0_n_0 ));
  LUT4 #(
    .INIT(16'h0024)) 
    \rnout[7]_i_3 
       (.I0(\FSM_sequential_cState_reg_n_0_[2] ),
        .I1(\FSM_sequential_cState_reg_n_0_[1] ),
        .I2(\FSM_sequential_cState_reg_n_0_[0] ),
        .I3(Q[6]),
        .O(\rnout[7]_i_3_n_0 ));
  LUT4 #(
    .INIT(16'h0014)) 
    \rnout[7]_i_3__0 
       (.I0(\FSM_sequential_cState_reg_n_0_[0] ),
        .I1(\FSM_sequential_cState_reg_n_0_[1] ),
        .I2(\FSM_sequential_cState_reg_n_0_[2] ),
        .I3(\rnout_reg[31] [6]),
        .O(\rnout[7]_i_3__0_n_0 ));
  LUT4 #(
    .INIT(16'h0024)) 
    \rnout[7]_i_4 
       (.I0(\FSM_sequential_cState_reg_n_0_[2] ),
        .I1(\FSM_sequential_cState_reg_n_0_[1] ),
        .I2(\FSM_sequential_cState_reg_n_0_[0] ),
        .I3(Q[5]),
        .O(\rnout[7]_i_4_n_0 ));
  LUT4 #(
    .INIT(16'h0014)) 
    \rnout[7]_i_4__0 
       (.I0(\FSM_sequential_cState_reg_n_0_[0] ),
        .I1(\FSM_sequential_cState_reg_n_0_[1] ),
        .I2(\FSM_sequential_cState_reg_n_0_[2] ),
        .I3(\rnout_reg[31] [5]),
        .O(\rnout[7]_i_4__0_n_0 ));
  LUT4 #(
    .INIT(16'h0024)) 
    \rnout[7]_i_5 
       (.I0(\FSM_sequential_cState_reg_n_0_[2] ),
        .I1(\FSM_sequential_cState_reg_n_0_[1] ),
        .I2(\FSM_sequential_cState_reg_n_0_[0] ),
        .I3(Q[4]),
        .O(\rnout[7]_i_5_n_0 ));
  LUT4 #(
    .INIT(16'h0014)) 
    \rnout[7]_i_5__0 
       (.I0(\FSM_sequential_cState_reg_n_0_[0] ),
        .I1(\FSM_sequential_cState_reg_n_0_[1] ),
        .I2(\FSM_sequential_cState_reg_n_0_[2] ),
        .I3(\rnout_reg[31] [4]),
        .O(\rnout[7]_i_5__0_n_0 ));
  LUT6 #(
    .INIT(64'hCCCACACCCCC5C5CC)) 
    \rnout[7]_i_6 
       (.I0(\rnout_reg[31] [7]),
        .I1(in1_IBUF[7]),
        .I2(\FSM_sequential_cState_reg_n_0_[0] ),
        .I3(\FSM_sequential_cState_reg_n_0_[1] ),
        .I4(\FSM_sequential_cState_reg_n_0_[2] ),
        .I5(Q[7]),
        .O(\rnout[7]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'hCCACCACCCC5CC5CC)) 
    \rnout[7]_i_6__0 
       (.I0(Q[7]),
        .I1(in2_IBUF[7]),
        .I2(\FSM_sequential_cState_reg_n_0_[2] ),
        .I3(\FSM_sequential_cState_reg_n_0_[1] ),
        .I4(\FSM_sequential_cState_reg_n_0_[0] ),
        .I5(\rnout_reg[31] [7]),
        .O(\rnout[7]_i_6__0_n_0 ));
  LUT6 #(
    .INIT(64'hCCCACACCCCC5C5CC)) 
    \rnout[7]_i_7 
       (.I0(\rnout_reg[31] [6]),
        .I1(in1_IBUF[6]),
        .I2(\FSM_sequential_cState_reg_n_0_[0] ),
        .I3(\FSM_sequential_cState_reg_n_0_[1] ),
        .I4(\FSM_sequential_cState_reg_n_0_[2] ),
        .I5(Q[6]),
        .O(\rnout[7]_i_7_n_0 ));
  LUT6 #(
    .INIT(64'hCCACCACCCC5CC5CC)) 
    \rnout[7]_i_7__0 
       (.I0(Q[6]),
        .I1(in2_IBUF[6]),
        .I2(\FSM_sequential_cState_reg_n_0_[2] ),
        .I3(\FSM_sequential_cState_reg_n_0_[1] ),
        .I4(\FSM_sequential_cState_reg_n_0_[0] ),
        .I5(\rnout_reg[31] [6]),
        .O(\rnout[7]_i_7__0_n_0 ));
  LUT6 #(
    .INIT(64'hCCCACACCCCC5C5CC)) 
    \rnout[7]_i_8 
       (.I0(\rnout_reg[31] [5]),
        .I1(in1_IBUF[5]),
        .I2(\FSM_sequential_cState_reg_n_0_[0] ),
        .I3(\FSM_sequential_cState_reg_n_0_[1] ),
        .I4(\FSM_sequential_cState_reg_n_0_[2] ),
        .I5(Q[5]),
        .O(\rnout[7]_i_8_n_0 ));
  LUT6 #(
    .INIT(64'hCCACCACCCC5CC5CC)) 
    \rnout[7]_i_8__0 
       (.I0(Q[5]),
        .I1(in2_IBUF[5]),
        .I2(\FSM_sequential_cState_reg_n_0_[2] ),
        .I3(\FSM_sequential_cState_reg_n_0_[1] ),
        .I4(\FSM_sequential_cState_reg_n_0_[0] ),
        .I5(\rnout_reg[31] [5]),
        .O(\rnout[7]_i_8__0_n_0 ));
  LUT6 #(
    .INIT(64'hCCCACACCCCC5C5CC)) 
    \rnout[7]_i_9 
       (.I0(\rnout_reg[31] [4]),
        .I1(in1_IBUF[4]),
        .I2(\FSM_sequential_cState_reg_n_0_[0] ),
        .I3(\FSM_sequential_cState_reg_n_0_[1] ),
        .I4(\FSM_sequential_cState_reg_n_0_[2] ),
        .I5(Q[4]),
        .O(\rnout[7]_i_9_n_0 ));
  LUT6 #(
    .INIT(64'hCCACCACCCC5CC5CC)) 
    \rnout[7]_i_9__0 
       (.I0(Q[4]),
        .I1(in2_IBUF[4]),
        .I2(\FSM_sequential_cState_reg_n_0_[2] ),
        .I3(\FSM_sequential_cState_reg_n_0_[1] ),
        .I4(\FSM_sequential_cState_reg_n_0_[0] ),
        .I5(\rnout_reg[31] [4]),
        .O(\rnout[7]_i_9__0_n_0 ));
  CARRY4 \rnout_reg[11]_i_1 
       (.CI(\rnout_reg[7]_i_1_n_0 ),
        .CO({\rnout_reg[11]_i_1_n_0 ,\NLW_rnout_reg[11]_i_1_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({\rnout[11]_i_2__0_n_0 ,\rnout[11]_i_3__0_n_0 ,\rnout[11]_i_4__0_n_0 ,\rnout[11]_i_5__0_n_0 }),
        .O(out[11:8]),
        .S({\rnout[11]_i_6_n_0 ,\rnout[11]_i_7_n_0 ,\rnout[11]_i_8_n_0 ,\rnout[11]_i_9_n_0 }));
  CARRY4 \rnout_reg[11]_i_1__0 
       (.CI(\rnout_reg[7]_i_1__0_n_0 ),
        .CO({\rnout_reg[11]_i_1__0_n_0 ,\NLW_rnout_reg[11]_i_1__0_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({\rnout[11]_i_2_n_0 ,\rnout[11]_i_3_n_0 ,\rnout[11]_i_4_n_0 ,\rnout[11]_i_5_n_0 }),
        .O(\FSM_sequential_cState_reg[2]_1 [11:8]),
        .S({\rnout[11]_i_6__0_n_0 ,\rnout[11]_i_7__0_n_0 ,\rnout[11]_i_8__0_n_0 ,\rnout[11]_i_9__0_n_0 }));
  CARRY4 \rnout_reg[15]_i_1 
       (.CI(\rnout_reg[11]_i_1_n_0 ),
        .CO({\rnout_reg[15]_i_1_n_0 ,\NLW_rnout_reg[15]_i_1_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({\rnout[15]_i_2__0_n_0 ,\rnout[15]_i_3__0_n_0 ,\rnout[15]_i_4__0_n_0 ,\rnout[15]_i_5__0_n_0 }),
        .O(out[15:12]),
        .S({\rnout[15]_i_6_n_0 ,\rnout[15]_i_7_n_0 ,\rnout[15]_i_8_n_0 ,\rnout[15]_i_9_n_0 }));
  CARRY4 \rnout_reg[15]_i_1__0 
       (.CI(\rnout_reg[11]_i_1__0_n_0 ),
        .CO({\rnout_reg[15]_i_1__0_n_0 ,\NLW_rnout_reg[15]_i_1__0_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({\rnout[15]_i_2_n_0 ,\rnout[15]_i_3_n_0 ,\rnout[15]_i_4_n_0 ,\rnout[15]_i_5_n_0 }),
        .O(\FSM_sequential_cState_reg[2]_1 [15:12]),
        .S({\rnout[15]_i_6__0_n_0 ,\rnout[15]_i_7__0_n_0 ,\rnout[15]_i_8__0_n_0 ,\rnout[15]_i_9__0_n_0 }));
  CARRY4 \rnout_reg[19]_i_1 
       (.CI(\rnout_reg[15]_i_1_n_0 ),
        .CO({\rnout_reg[19]_i_1_n_0 ,\NLW_rnout_reg[19]_i_1_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({\rnout[19]_i_2__0_n_0 ,\rnout[19]_i_3__0_n_0 ,\rnout[19]_i_4__0_n_0 ,\rnout[19]_i_5__0_n_0 }),
        .O(out[19:16]),
        .S({\rnout[19]_i_6_n_0 ,\rnout[19]_i_7_n_0 ,\rnout[19]_i_8_n_0 ,\rnout[19]_i_9_n_0 }));
  CARRY4 \rnout_reg[19]_i_1__0 
       (.CI(\rnout_reg[15]_i_1__0_n_0 ),
        .CO({\rnout_reg[19]_i_1__0_n_0 ,\NLW_rnout_reg[19]_i_1__0_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({\rnout[19]_i_2_n_0 ,\rnout[19]_i_3_n_0 ,\rnout[19]_i_4_n_0 ,\rnout[19]_i_5_n_0 }),
        .O(\FSM_sequential_cState_reg[2]_1 [19:16]),
        .S({\rnout[19]_i_6__0_n_0 ,\rnout[19]_i_7__0_n_0 ,\rnout[19]_i_8__0_n_0 ,\rnout[19]_i_9__0_n_0 }));
  CARRY4 \rnout_reg[23]_i_1 
       (.CI(\rnout_reg[19]_i_1_n_0 ),
        .CO({\rnout_reg[23]_i_1_n_0 ,\NLW_rnout_reg[23]_i_1_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({\rnout[23]_i_2__0_n_0 ,\rnout[23]_i_3__0_n_0 ,\rnout[23]_i_4__0_n_0 ,\rnout[23]_i_5__0_n_0 }),
        .O(out[23:20]),
        .S({\rnout[23]_i_6_n_0 ,\rnout[23]_i_7_n_0 ,\rnout[23]_i_8_n_0 ,\rnout[23]_i_9_n_0 }));
  CARRY4 \rnout_reg[23]_i_1__0 
       (.CI(\rnout_reg[19]_i_1__0_n_0 ),
        .CO({\rnout_reg[23]_i_1__0_n_0 ,\NLW_rnout_reg[23]_i_1__0_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({\rnout[23]_i_2_n_0 ,\rnout[23]_i_3_n_0 ,\rnout[23]_i_4_n_0 ,\rnout[23]_i_5_n_0 }),
        .O(\FSM_sequential_cState_reg[2]_1 [23:20]),
        .S({\rnout[23]_i_6__0_n_0 ,\rnout[23]_i_7__0_n_0 ,\rnout[23]_i_8__0_n_0 ,\rnout[23]_i_9__0_n_0 }));
  CARRY4 \rnout_reg[27]_i_1 
       (.CI(\rnout_reg[23]_i_1_n_0 ),
        .CO({\rnout_reg[27]_i_1_n_0 ,\NLW_rnout_reg[27]_i_1_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({\rnout[27]_i_2__0_n_0 ,\rnout[27]_i_3__0_n_0 ,\rnout[27]_i_4__0_n_0 ,\rnout[27]_i_5__0_n_0 }),
        .O(out[27:24]),
        .S({\rnout[27]_i_6_n_0 ,\rnout[27]_i_7_n_0 ,\rnout[27]_i_8_n_0 ,\rnout[27]_i_9_n_0 }));
  CARRY4 \rnout_reg[27]_i_1__0 
       (.CI(\rnout_reg[23]_i_1__0_n_0 ),
        .CO({\rnout_reg[27]_i_1__0_n_0 ,\NLW_rnout_reg[27]_i_1__0_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({\rnout[27]_i_2_n_0 ,\rnout[27]_i_3_n_0 ,\rnout[27]_i_4_n_0 ,\rnout[27]_i_5_n_0 }),
        .O(\FSM_sequential_cState_reg[2]_1 [27:24]),
        .S({\rnout[27]_i_6__0_n_0 ,\rnout[27]_i_7__0_n_0 ,\rnout[27]_i_8__0_n_0 ,\rnout[27]_i_9__0_n_0 }));
  CARRY4 \rnout_reg[31]_i_2 
       (.CI(\rnout_reg[27]_i_1_n_0 ),
        .CO(\NLW_rnout_reg[31]_i_2_CO_UNCONNECTED [3:0]),
        .CYINIT(1'b0),
        .DI({1'b0,\rnout[31]_i_3__0_n_0 ,\rnout[31]_i_4__0_n_0 ,\rnout[31]_i_5__0_n_0 }),
        .O(out[31:28]),
        .S({\rnout[31]_i_6_n_0 ,\rnout[31]_i_7_n_0 ,\rnout[31]_i_8_n_0 ,\rnout[31]_i_9_n_0 }));
  CARRY4 \rnout_reg[31]_i_2__0 
       (.CI(\rnout_reg[27]_i_1__0_n_0 ),
        .CO(\NLW_rnout_reg[31]_i_2__0_CO_UNCONNECTED [3:0]),
        .CYINIT(1'b0),
        .DI({1'b0,\rnout[31]_i_3_n_0 ,\rnout[31]_i_4_n_0 ,\rnout[31]_i_5_n_0 }),
        .O(\FSM_sequential_cState_reg[2]_1 [31:28]),
        .S({\rnout[31]_i_6__0_n_0 ,\rnout[31]_i_7__0_n_0 ,\rnout[31]_i_8__0_n_0 ,\rnout[31]_i_9__0_n_0 }));
  CARRY4 \rnout_reg[3]_i_1 
       (.CI(1'b0),
        .CO({\rnout_reg[3]_i_1_n_0 ,\NLW_rnout_reg[3]_i_1_CO_UNCONNECTED [2:0]}),
        .CYINIT(\rnout[3]_i_2__0_n_0 ),
        .DI({\rnout[3]_i_3__0_n_0 ,\rnout[3]_i_4__0_n_0 ,\rnout[3]_i_5__0_n_0 ,\rnout[3]_i_6__0_n_0 }),
        .O(out[3:0]),
        .S({\rnout[3]_i_7_n_0 ,\rnout[3]_i_8_n_0 ,\rnout[3]_i_9_n_0 ,\rnout[3]_i_10_n_0 }));
  CARRY4 \rnout_reg[3]_i_1__0 
       (.CI(1'b0),
        .CO({\rnout_reg[3]_i_1__0_n_0 ,\NLW_rnout_reg[3]_i_1__0_CO_UNCONNECTED [2:0]}),
        .CYINIT(b_sel),
        .DI({\rnout[3]_i_3_n_0 ,\rnout[3]_i_4_n_0 ,\rnout[3]_i_5_n_0 ,\rnout[3]_i_6_n_0 }),
        .O(\FSM_sequential_cState_reg[2]_1 [3:0]),
        .S({\rnout[3]_i_7__0_n_0 ,\rnout[3]_i_8__0_n_0 ,\rnout[3]_i_9__0_n_0 ,\rnout[3]_i_10__0_n_0 }));
  CARRY4 \rnout_reg[7]_i_1 
       (.CI(\rnout_reg[3]_i_1_n_0 ),
        .CO({\rnout_reg[7]_i_1_n_0 ,\NLW_rnout_reg[7]_i_1_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({\rnout[7]_i_2__0_n_0 ,\rnout[7]_i_3__0_n_0 ,\rnout[7]_i_4__0_n_0 ,\rnout[7]_i_5__0_n_0 }),
        .O(out[7:4]),
        .S({\rnout[7]_i_6_n_0 ,\rnout[7]_i_7_n_0 ,\rnout[7]_i_8_n_0 ,\rnout[7]_i_9_n_0 }));
  CARRY4 \rnout_reg[7]_i_1__0 
       (.CI(\rnout_reg[3]_i_1__0_n_0 ),
        .CO({\rnout_reg[7]_i_1__0_n_0 ,\NLW_rnout_reg[7]_i_1__0_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({\rnout[7]_i_2_n_0 ,\rnout[7]_i_3_n_0 ,\rnout[7]_i_4_n_0 ,\rnout[7]_i_5_n_0 }),
        .O(\FSM_sequential_cState_reg[2]_1 [7:4]),
        .S({\rnout[7]_i_6__0_n_0 ,\rnout[7]_i_7__0_n_0 ,\rnout[7]_i_8__0_n_0 ,\rnout[7]_i_9__0_n_0 }));
endmodule

module datapath
   (CO,
    \rnout_reg[30] ,
    Q,
    \rnout_reg[31] ,
    \rnout_reg[31]_0 ,
    SR,
    E,
    D,
    CLK,
    \rnout_reg[31]_1 ,
    \rnout_reg[31]_2 ,
    \rnout_reg[0] );
  output [0:0]CO;
  output [0:0]\rnout_reg[30] ;
  output [31:0]Q;
  output [31:0]\rnout_reg[31] ;
  output [31:0]\rnout_reg[31]_0 ;
  input [0:0]SR;
  input [0:0]E;
  input [31:0]D;
  input CLK;
  input [0:0]\rnout_reg[31]_1 ;
  input [31:0]\rnout_reg[31]_2 ;
  input [0:0]\rnout_reg[0] ;

  wire CLK;
  wire [0:0]CO;
  wire [31:0]D;
  wire [0:0]E;
  wire [31:0]Q;
  wire [0:0]SR;
  wire ra_n_0;
  wire ra_n_1;
  wire ra_n_2;
  wire ra_n_3;
  wire ra_n_36;
  wire ra_n_37;
  wire ra_n_38;
  wire ra_n_39;
  wire ra_n_40;
  wire ra_n_41;
  wire ra_n_42;
  wire ra_n_43;
  wire ra_n_44;
  wire ra_n_45;
  wire ra_n_46;
  wire ra_n_47;
  wire ra_n_48;
  wire ra_n_49;
  wire ra_n_50;
  wire ra_n_51;
  wire ra_n_52;
  wire ra_n_53;
  wire ra_n_54;
  wire ra_n_55;
  wire ra_n_56;
  wire ra_n_57;
  wire ra_n_58;
  wire ra_n_59;
  wire ra_n_60;
  wire ra_n_61;
  wire ra_n_62;
  wire ra_n_63;
  wire rb_n_0;
  wire rb_n_1;
  wire rb_n_2;
  wire rb_n_3;
  wire rb_n_36;
  wire rb_n_37;
  wire rb_n_38;
  wire rb_n_39;
  wire rb_n_40;
  wire rb_n_41;
  wire rb_n_42;
  wire rb_n_43;
  wire rb_n_44;
  wire rb_n_45;
  wire rb_n_46;
  wire rb_n_47;
  wire rb_n_48;
  wire rb_n_49;
  wire rb_n_50;
  wire rb_n_51;
  wire rb_n_52;
  wire rb_n_53;
  wire rb_n_54;
  wire rb_n_55;
  wire rb_n_56;
  wire rb_n_57;
  wire rb_n_58;
  wire rb_n_59;
  wire rb_n_60;
  wire rb_n_61;
  wire rb_n_62;
  wire rb_n_63;
  wire [0:0]\rnout_reg[0] ;
  wire [0:0]\rnout_reg[30] ;
  wire [31:0]\rnout_reg[31] ;
  wire [31:0]\rnout_reg[31]_0 ;
  wire [0:0]\rnout_reg[31]_1 ;
  wire [31:0]\rnout_reg[31]_2 ;

  comparator com
       (.CO(CO),
        .DI({ra_n_36,ra_n_37,ra_n_38,ra_n_39}),
        .\FSM_sequential_cState_reg[1] ({ra_n_60,ra_n_61,ra_n_62,ra_n_63}),
        .\FSM_sequential_cState_reg[1]_0 ({ra_n_56,ra_n_57,ra_n_58,ra_n_59}),
        .\FSM_sequential_cState_reg[1]_1 ({rb_n_60,rb_n_61,rb_n_62,rb_n_63}),
        .\FSM_sequential_cState_reg[1]_2 ({rb_n_56,rb_n_57,rb_n_58,rb_n_59}),
        .S({ra_n_0,ra_n_1,ra_n_2,ra_n_3}),
        .a_gt_b0_carry__1_0({ra_n_44,ra_n_45,ra_n_46,ra_n_47}),
        .a_gt_b0_carry__1_1({ra_n_40,ra_n_41,ra_n_42,ra_n_43}),
        .a_gt_b0_carry__2_0({ra_n_52,ra_n_53,ra_n_54,ra_n_55}),
        .a_gt_b0_carry__2_1({ra_n_48,ra_n_49,ra_n_50,ra_n_51}),
        .a_lt_b0_carry__0_0({rb_n_36,rb_n_37,rb_n_38,rb_n_39}),
        .a_lt_b0_carry__0_1({rb_n_0,rb_n_1,rb_n_2,rb_n_3}),
        .a_lt_b0_carry__1_0({rb_n_44,rb_n_45,rb_n_46,rb_n_47}),
        .a_lt_b0_carry__1_1({rb_n_40,rb_n_41,rb_n_42,rb_n_43}),
        .a_lt_b0_carry__2_0({rb_n_52,rb_n_53,rb_n_54,rb_n_55}),
        .a_lt_b0_carry__2_1({rb_n_48,rb_n_49,rb_n_50,rb_n_51}),
        .\rnout_reg[30] (\rnout_reg[30] ));
  register ra
       (.CLK(CLK),
        .D(D),
        .DI({ra_n_36,ra_n_37,ra_n_38,ra_n_39}),
        .E(E),
        .Q(Q),
        .S({ra_n_0,ra_n_1,ra_n_2,ra_n_3}),
        .SR(SR),
        .a_gt_b0_carry__2(\rnout_reg[31] ),
        .\rnout_reg[14]_0 ({ra_n_40,ra_n_41,ra_n_42,ra_n_43}),
        .\rnout_reg[14]_1 ({ra_n_44,ra_n_45,ra_n_46,ra_n_47}),
        .\rnout_reg[22]_0 ({ra_n_48,ra_n_49,ra_n_50,ra_n_51}),
        .\rnout_reg[22]_1 ({ra_n_52,ra_n_53,ra_n_54,ra_n_55}),
        .\rnout_reg[30]_0 ({ra_n_56,ra_n_57,ra_n_58,ra_n_59}),
        .\rnout_reg[30]_1 ({ra_n_60,ra_n_61,ra_n_62,ra_n_63}));
  register_0 rb
       (.CLK(CLK),
        .Q(\rnout_reg[31] ),
        .SR(SR),
        .a_lt_b0_carry__2(Q),
        .\rnout_reg[14]_0 ({rb_n_40,rb_n_41,rb_n_42,rb_n_43}),
        .\rnout_reg[14]_1 ({rb_n_44,rb_n_45,rb_n_46,rb_n_47}),
        .\rnout_reg[22]_0 ({rb_n_48,rb_n_49,rb_n_50,rb_n_51}),
        .\rnout_reg[22]_1 ({rb_n_52,rb_n_53,rb_n_54,rb_n_55}),
        .\rnout_reg[30]_0 ({rb_n_56,rb_n_57,rb_n_58,rb_n_59}),
        .\rnout_reg[30]_1 ({rb_n_60,rb_n_61,rb_n_62,rb_n_63}),
        .\rnout_reg[31]_0 (\rnout_reg[31]_1 ),
        .\rnout_reg[31]_1 (\rnout_reg[31]_2 ),
        .\rnout_reg[6]_0 ({rb_n_0,rb_n_1,rb_n_2,rb_n_3}),
        .\rnout_reg[6]_1 ({rb_n_36,rb_n_37,rb_n_38,rb_n_39}));
  register_1 rout
       (.CLK(CLK),
        .SR(SR),
        .\rnout_reg[0]_0 (\rnout_reg[0] ),
        .\rnout_reg[31]_0 (\rnout_reg[31]_0 ),
        .\rnout_reg[31]_1 (\rnout_reg[31] ));
endmodule

module register
   (S,
    Q,
    DI,
    \rnout_reg[14]_0 ,
    \rnout_reg[14]_1 ,
    \rnout_reg[22]_0 ,
    \rnout_reg[22]_1 ,
    \rnout_reg[30]_0 ,
    \rnout_reg[30]_1 ,
    a_gt_b0_carry__2,
    SR,
    E,
    D,
    CLK);
  output [3:0]S;
  output [31:0]Q;
  output [3:0]DI;
  output [3:0]\rnout_reg[14]_0 ;
  output [3:0]\rnout_reg[14]_1 ;
  output [3:0]\rnout_reg[22]_0 ;
  output [3:0]\rnout_reg[22]_1 ;
  output [3:0]\rnout_reg[30]_0 ;
  output [3:0]\rnout_reg[30]_1 ;
  input [31:0]a_gt_b0_carry__2;
  input [0:0]SR;
  input [0:0]E;
  input [31:0]D;
  input CLK;

  wire CLK;
  wire [31:0]D;
  wire [3:0]DI;
  wire [0:0]E;
  wire [31:0]Q;
  wire [3:0]S;
  wire [0:0]SR;
  wire [31:0]a_gt_b0_carry__2;
  wire [3:0]\rnout_reg[14]_0 ;
  wire [3:0]\rnout_reg[14]_1 ;
  wire [3:0]\rnout_reg[22]_0 ;
  wire [3:0]\rnout_reg[22]_1 ;
  wire [3:0]\rnout_reg[30]_0 ;
  wire [3:0]\rnout_reg[30]_1 ;

  LUT4 #(
    .INIT(16'h2F02)) 
    a_gt_b0_carry__0_i_1
       (.I0(Q[14]),
        .I1(a_gt_b0_carry__2[14]),
        .I2(a_gt_b0_carry__2[15]),
        .I3(Q[15]),
        .O(\rnout_reg[14]_1 [3]));
  LUT4 #(
    .INIT(16'h2F02)) 
    a_gt_b0_carry__0_i_2
       (.I0(Q[12]),
        .I1(a_gt_b0_carry__2[12]),
        .I2(a_gt_b0_carry__2[13]),
        .I3(Q[13]),
        .O(\rnout_reg[14]_1 [2]));
  LUT4 #(
    .INIT(16'h2F02)) 
    a_gt_b0_carry__0_i_3
       (.I0(Q[10]),
        .I1(a_gt_b0_carry__2[10]),
        .I2(a_gt_b0_carry__2[11]),
        .I3(Q[11]),
        .O(\rnout_reg[14]_1 [1]));
  LUT4 #(
    .INIT(16'h2F02)) 
    a_gt_b0_carry__0_i_4
       (.I0(Q[8]),
        .I1(a_gt_b0_carry__2[8]),
        .I2(a_gt_b0_carry__2[9]),
        .I3(Q[9]),
        .O(\rnout_reg[14]_1 [0]));
  LUT4 #(
    .INIT(16'h9009)) 
    a_gt_b0_carry__0_i_5
       (.I0(Q[14]),
        .I1(a_gt_b0_carry__2[14]),
        .I2(Q[15]),
        .I3(a_gt_b0_carry__2[15]),
        .O(\rnout_reg[14]_0 [3]));
  LUT4 #(
    .INIT(16'h9009)) 
    a_gt_b0_carry__0_i_6
       (.I0(Q[12]),
        .I1(a_gt_b0_carry__2[12]),
        .I2(Q[13]),
        .I3(a_gt_b0_carry__2[13]),
        .O(\rnout_reg[14]_0 [2]));
  LUT4 #(
    .INIT(16'h9009)) 
    a_gt_b0_carry__0_i_7
       (.I0(Q[10]),
        .I1(a_gt_b0_carry__2[10]),
        .I2(Q[11]),
        .I3(a_gt_b0_carry__2[11]),
        .O(\rnout_reg[14]_0 [1]));
  LUT4 #(
    .INIT(16'h9009)) 
    a_gt_b0_carry__0_i_8
       (.I0(Q[8]),
        .I1(a_gt_b0_carry__2[8]),
        .I2(Q[9]),
        .I3(a_gt_b0_carry__2[9]),
        .O(\rnout_reg[14]_0 [0]));
  LUT4 #(
    .INIT(16'h2F02)) 
    a_gt_b0_carry__1_i_1
       (.I0(Q[22]),
        .I1(a_gt_b0_carry__2[22]),
        .I2(a_gt_b0_carry__2[23]),
        .I3(Q[23]),
        .O(\rnout_reg[22]_1 [3]));
  LUT4 #(
    .INIT(16'h2F02)) 
    a_gt_b0_carry__1_i_2
       (.I0(Q[20]),
        .I1(a_gt_b0_carry__2[20]),
        .I2(a_gt_b0_carry__2[21]),
        .I3(Q[21]),
        .O(\rnout_reg[22]_1 [2]));
  LUT4 #(
    .INIT(16'h2F02)) 
    a_gt_b0_carry__1_i_3
       (.I0(Q[18]),
        .I1(a_gt_b0_carry__2[18]),
        .I2(a_gt_b0_carry__2[19]),
        .I3(Q[19]),
        .O(\rnout_reg[22]_1 [1]));
  LUT4 #(
    .INIT(16'h2F02)) 
    a_gt_b0_carry__1_i_4
       (.I0(Q[16]),
        .I1(a_gt_b0_carry__2[16]),
        .I2(a_gt_b0_carry__2[17]),
        .I3(Q[17]),
        .O(\rnout_reg[22]_1 [0]));
  LUT4 #(
    .INIT(16'h9009)) 
    a_gt_b0_carry__1_i_5
       (.I0(Q[22]),
        .I1(a_gt_b0_carry__2[22]),
        .I2(Q[23]),
        .I3(a_gt_b0_carry__2[23]),
        .O(\rnout_reg[22]_0 [3]));
  LUT4 #(
    .INIT(16'h9009)) 
    a_gt_b0_carry__1_i_6
       (.I0(Q[20]),
        .I1(a_gt_b0_carry__2[20]),
        .I2(Q[21]),
        .I3(a_gt_b0_carry__2[21]),
        .O(\rnout_reg[22]_0 [2]));
  LUT4 #(
    .INIT(16'h9009)) 
    a_gt_b0_carry__1_i_7
       (.I0(Q[18]),
        .I1(a_gt_b0_carry__2[18]),
        .I2(Q[19]),
        .I3(a_gt_b0_carry__2[19]),
        .O(\rnout_reg[22]_0 [1]));
  LUT4 #(
    .INIT(16'h9009)) 
    a_gt_b0_carry__1_i_8
       (.I0(Q[16]),
        .I1(a_gt_b0_carry__2[16]),
        .I2(Q[17]),
        .I3(a_gt_b0_carry__2[17]),
        .O(\rnout_reg[22]_0 [0]));
  LUT4 #(
    .INIT(16'h2F02)) 
    a_gt_b0_carry__2_i_1
       (.I0(Q[30]),
        .I1(a_gt_b0_carry__2[30]),
        .I2(a_gt_b0_carry__2[31]),
        .I3(Q[31]),
        .O(\rnout_reg[30]_1 [3]));
  LUT4 #(
    .INIT(16'h2F02)) 
    a_gt_b0_carry__2_i_2
       (.I0(Q[28]),
        .I1(a_gt_b0_carry__2[28]),
        .I2(a_gt_b0_carry__2[29]),
        .I3(Q[29]),
        .O(\rnout_reg[30]_1 [2]));
  LUT4 #(
    .INIT(16'h2F02)) 
    a_gt_b0_carry__2_i_3
       (.I0(Q[26]),
        .I1(a_gt_b0_carry__2[26]),
        .I2(a_gt_b0_carry__2[27]),
        .I3(Q[27]),
        .O(\rnout_reg[30]_1 [1]));
  LUT4 #(
    .INIT(16'h2F02)) 
    a_gt_b0_carry__2_i_4
       (.I0(Q[24]),
        .I1(a_gt_b0_carry__2[24]),
        .I2(a_gt_b0_carry__2[25]),
        .I3(Q[25]),
        .O(\rnout_reg[30]_1 [0]));
  LUT4 #(
    .INIT(16'h9009)) 
    a_gt_b0_carry__2_i_5
       (.I0(Q[30]),
        .I1(a_gt_b0_carry__2[30]),
        .I2(Q[31]),
        .I3(a_gt_b0_carry__2[31]),
        .O(\rnout_reg[30]_0 [3]));
  LUT4 #(
    .INIT(16'h9009)) 
    a_gt_b0_carry__2_i_6
       (.I0(Q[28]),
        .I1(a_gt_b0_carry__2[28]),
        .I2(Q[29]),
        .I3(a_gt_b0_carry__2[29]),
        .O(\rnout_reg[30]_0 [2]));
  LUT4 #(
    .INIT(16'h9009)) 
    a_gt_b0_carry__2_i_7
       (.I0(Q[26]),
        .I1(a_gt_b0_carry__2[26]),
        .I2(Q[27]),
        .I3(a_gt_b0_carry__2[27]),
        .O(\rnout_reg[30]_0 [1]));
  LUT4 #(
    .INIT(16'h9009)) 
    a_gt_b0_carry__2_i_8
       (.I0(Q[24]),
        .I1(a_gt_b0_carry__2[24]),
        .I2(Q[25]),
        .I3(a_gt_b0_carry__2[25]),
        .O(\rnout_reg[30]_0 [0]));
  LUT4 #(
    .INIT(16'h2F02)) 
    a_gt_b0_carry_i_1
       (.I0(Q[6]),
        .I1(a_gt_b0_carry__2[6]),
        .I2(a_gt_b0_carry__2[7]),
        .I3(Q[7]),
        .O(DI[3]));
  LUT4 #(
    .INIT(16'h2F02)) 
    a_gt_b0_carry_i_2
       (.I0(Q[4]),
        .I1(a_gt_b0_carry__2[4]),
        .I2(a_gt_b0_carry__2[5]),
        .I3(Q[5]),
        .O(DI[2]));
  LUT4 #(
    .INIT(16'h2F02)) 
    a_gt_b0_carry_i_3
       (.I0(Q[2]),
        .I1(a_gt_b0_carry__2[2]),
        .I2(a_gt_b0_carry__2[3]),
        .I3(Q[3]),
        .O(DI[1]));
  LUT4 #(
    .INIT(16'h2F02)) 
    a_gt_b0_carry_i_4
       (.I0(Q[0]),
        .I1(a_gt_b0_carry__2[0]),
        .I2(a_gt_b0_carry__2[1]),
        .I3(Q[1]),
        .O(DI[0]));
  LUT4 #(
    .INIT(16'h9009)) 
    a_gt_b0_carry_i_5
       (.I0(Q[6]),
        .I1(a_gt_b0_carry__2[6]),
        .I2(Q[7]),
        .I3(a_gt_b0_carry__2[7]),
        .O(S[3]));
  LUT4 #(
    .INIT(16'h9009)) 
    a_gt_b0_carry_i_6
       (.I0(Q[4]),
        .I1(a_gt_b0_carry__2[4]),
        .I2(Q[5]),
        .I3(a_gt_b0_carry__2[5]),
        .O(S[2]));
  LUT4 #(
    .INIT(16'h9009)) 
    a_gt_b0_carry_i_7
       (.I0(Q[2]),
        .I1(a_gt_b0_carry__2[2]),
        .I2(Q[3]),
        .I3(a_gt_b0_carry__2[3]),
        .O(S[1]));
  LUT4 #(
    .INIT(16'h9009)) 
    a_gt_b0_carry_i_8
       (.I0(Q[0]),
        .I1(a_gt_b0_carry__2[0]),
        .I2(Q[1]),
        .I3(a_gt_b0_carry__2[1]),
        .O(S[0]));
  FDRE #(
    .INIT(1'b0)) 
    \rnout_reg[0] 
       (.C(CLK),
        .CE(E),
        .D(D[0]),
        .Q(Q[0]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \rnout_reg[10] 
       (.C(CLK),
        .CE(E),
        .D(D[10]),
        .Q(Q[10]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \rnout_reg[11] 
       (.C(CLK),
        .CE(E),
        .D(D[11]),
        .Q(Q[11]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \rnout_reg[12] 
       (.C(CLK),
        .CE(E),
        .D(D[12]),
        .Q(Q[12]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \rnout_reg[13] 
       (.C(CLK),
        .CE(E),
        .D(D[13]),
        .Q(Q[13]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \rnout_reg[14] 
       (.C(CLK),
        .CE(E),
        .D(D[14]),
        .Q(Q[14]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \rnout_reg[15] 
       (.C(CLK),
        .CE(E),
        .D(D[15]),
        .Q(Q[15]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \rnout_reg[16] 
       (.C(CLK),
        .CE(E),
        .D(D[16]),
        .Q(Q[16]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \rnout_reg[17] 
       (.C(CLK),
        .CE(E),
        .D(D[17]),
        .Q(Q[17]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \rnout_reg[18] 
       (.C(CLK),
        .CE(E),
        .D(D[18]),
        .Q(Q[18]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \rnout_reg[19] 
       (.C(CLK),
        .CE(E),
        .D(D[19]),
        .Q(Q[19]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \rnout_reg[1] 
       (.C(CLK),
        .CE(E),
        .D(D[1]),
        .Q(Q[1]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \rnout_reg[20] 
       (.C(CLK),
        .CE(E),
        .D(D[20]),
        .Q(Q[20]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \rnout_reg[21] 
       (.C(CLK),
        .CE(E),
        .D(D[21]),
        .Q(Q[21]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \rnout_reg[22] 
       (.C(CLK),
        .CE(E),
        .D(D[22]),
        .Q(Q[22]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \rnout_reg[23] 
       (.C(CLK),
        .CE(E),
        .D(D[23]),
        .Q(Q[23]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \rnout_reg[24] 
       (.C(CLK),
        .CE(E),
        .D(D[24]),
        .Q(Q[24]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \rnout_reg[25] 
       (.C(CLK),
        .CE(E),
        .D(D[25]),
        .Q(Q[25]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \rnout_reg[26] 
       (.C(CLK),
        .CE(E),
        .D(D[26]),
        .Q(Q[26]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \rnout_reg[27] 
       (.C(CLK),
        .CE(E),
        .D(D[27]),
        .Q(Q[27]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \rnout_reg[28] 
       (.C(CLK),
        .CE(E),
        .D(D[28]),
        .Q(Q[28]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \rnout_reg[29] 
       (.C(CLK),
        .CE(E),
        .D(D[29]),
        .Q(Q[29]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \rnout_reg[2] 
       (.C(CLK),
        .CE(E),
        .D(D[2]),
        .Q(Q[2]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \rnout_reg[30] 
       (.C(CLK),
        .CE(E),
        .D(D[30]),
        .Q(Q[30]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \rnout_reg[31] 
       (.C(CLK),
        .CE(E),
        .D(D[31]),
        .Q(Q[31]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \rnout_reg[3] 
       (.C(CLK),
        .CE(E),
        .D(D[3]),
        .Q(Q[3]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \rnout_reg[4] 
       (.C(CLK),
        .CE(E),
        .D(D[4]),
        .Q(Q[4]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \rnout_reg[5] 
       (.C(CLK),
        .CE(E),
        .D(D[5]),
        .Q(Q[5]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \rnout_reg[6] 
       (.C(CLK),
        .CE(E),
        .D(D[6]),
        .Q(Q[6]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \rnout_reg[7] 
       (.C(CLK),
        .CE(E),
        .D(D[7]),
        .Q(Q[7]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \rnout_reg[8] 
       (.C(CLK),
        .CE(E),
        .D(D[8]),
        .Q(Q[8]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \rnout_reg[9] 
       (.C(CLK),
        .CE(E),
        .D(D[9]),
        .Q(Q[9]),
        .R(SR));
endmodule

(* ORIG_REF_NAME = "register" *) 
module register_0
   (\rnout_reg[6]_0 ,
    Q,
    \rnout_reg[6]_1 ,
    \rnout_reg[14]_0 ,
    \rnout_reg[14]_1 ,
    \rnout_reg[22]_0 ,
    \rnout_reg[22]_1 ,
    \rnout_reg[30]_0 ,
    \rnout_reg[30]_1 ,
    a_lt_b0_carry__2,
    SR,
    \rnout_reg[31]_0 ,
    \rnout_reg[31]_1 ,
    CLK);
  output [3:0]\rnout_reg[6]_0 ;
  output [31:0]Q;
  output [3:0]\rnout_reg[6]_1 ;
  output [3:0]\rnout_reg[14]_0 ;
  output [3:0]\rnout_reg[14]_1 ;
  output [3:0]\rnout_reg[22]_0 ;
  output [3:0]\rnout_reg[22]_1 ;
  output [3:0]\rnout_reg[30]_0 ;
  output [3:0]\rnout_reg[30]_1 ;
  input [31:0]a_lt_b0_carry__2;
  input [0:0]SR;
  input [0:0]\rnout_reg[31]_0 ;
  input [31:0]\rnout_reg[31]_1 ;
  input CLK;

  wire CLK;
  wire [31:0]Q;
  wire [0:0]SR;
  wire [31:0]a_lt_b0_carry__2;
  wire [3:0]\rnout_reg[14]_0 ;
  wire [3:0]\rnout_reg[14]_1 ;
  wire [3:0]\rnout_reg[22]_0 ;
  wire [3:0]\rnout_reg[22]_1 ;
  wire [3:0]\rnout_reg[30]_0 ;
  wire [3:0]\rnout_reg[30]_1 ;
  wire [0:0]\rnout_reg[31]_0 ;
  wire [31:0]\rnout_reg[31]_1 ;
  wire [3:0]\rnout_reg[6]_0 ;
  wire [3:0]\rnout_reg[6]_1 ;

  LUT4 #(
    .INIT(16'h2F02)) 
    a_lt_b0_carry__0_i_1
       (.I0(Q[14]),
        .I1(a_lt_b0_carry__2[14]),
        .I2(a_lt_b0_carry__2[15]),
        .I3(Q[15]),
        .O(\rnout_reg[14]_1 [3]));
  LUT4 #(
    .INIT(16'h2F02)) 
    a_lt_b0_carry__0_i_2
       (.I0(Q[12]),
        .I1(a_lt_b0_carry__2[12]),
        .I2(a_lt_b0_carry__2[13]),
        .I3(Q[13]),
        .O(\rnout_reg[14]_1 [2]));
  LUT4 #(
    .INIT(16'h2F02)) 
    a_lt_b0_carry__0_i_3
       (.I0(Q[10]),
        .I1(a_lt_b0_carry__2[10]),
        .I2(a_lt_b0_carry__2[11]),
        .I3(Q[11]),
        .O(\rnout_reg[14]_1 [1]));
  LUT4 #(
    .INIT(16'h2F02)) 
    a_lt_b0_carry__0_i_4
       (.I0(Q[8]),
        .I1(a_lt_b0_carry__2[8]),
        .I2(a_lt_b0_carry__2[9]),
        .I3(Q[9]),
        .O(\rnout_reg[14]_1 [0]));
  LUT4 #(
    .INIT(16'h9009)) 
    a_lt_b0_carry__0_i_5
       (.I0(Q[14]),
        .I1(a_lt_b0_carry__2[14]),
        .I2(Q[15]),
        .I3(a_lt_b0_carry__2[15]),
        .O(\rnout_reg[14]_0 [3]));
  LUT4 #(
    .INIT(16'h9009)) 
    a_lt_b0_carry__0_i_6
       (.I0(Q[12]),
        .I1(a_lt_b0_carry__2[12]),
        .I2(Q[13]),
        .I3(a_lt_b0_carry__2[13]),
        .O(\rnout_reg[14]_0 [2]));
  LUT4 #(
    .INIT(16'h9009)) 
    a_lt_b0_carry__0_i_7
       (.I0(Q[10]),
        .I1(a_lt_b0_carry__2[10]),
        .I2(Q[11]),
        .I3(a_lt_b0_carry__2[11]),
        .O(\rnout_reg[14]_0 [1]));
  LUT4 #(
    .INIT(16'h9009)) 
    a_lt_b0_carry__0_i_8
       (.I0(Q[8]),
        .I1(a_lt_b0_carry__2[8]),
        .I2(Q[9]),
        .I3(a_lt_b0_carry__2[9]),
        .O(\rnout_reg[14]_0 [0]));
  LUT4 #(
    .INIT(16'h2F02)) 
    a_lt_b0_carry__1_i_1
       (.I0(Q[22]),
        .I1(a_lt_b0_carry__2[22]),
        .I2(a_lt_b0_carry__2[23]),
        .I3(Q[23]),
        .O(\rnout_reg[22]_1 [3]));
  LUT4 #(
    .INIT(16'h2F02)) 
    a_lt_b0_carry__1_i_2
       (.I0(Q[20]),
        .I1(a_lt_b0_carry__2[20]),
        .I2(a_lt_b0_carry__2[21]),
        .I3(Q[21]),
        .O(\rnout_reg[22]_1 [2]));
  LUT4 #(
    .INIT(16'h2F02)) 
    a_lt_b0_carry__1_i_3
       (.I0(Q[18]),
        .I1(a_lt_b0_carry__2[18]),
        .I2(a_lt_b0_carry__2[19]),
        .I3(Q[19]),
        .O(\rnout_reg[22]_1 [1]));
  LUT4 #(
    .INIT(16'h2F02)) 
    a_lt_b0_carry__1_i_4
       (.I0(Q[16]),
        .I1(a_lt_b0_carry__2[16]),
        .I2(a_lt_b0_carry__2[17]),
        .I3(Q[17]),
        .O(\rnout_reg[22]_1 [0]));
  LUT4 #(
    .INIT(16'h9009)) 
    a_lt_b0_carry__1_i_5
       (.I0(Q[22]),
        .I1(a_lt_b0_carry__2[22]),
        .I2(Q[23]),
        .I3(a_lt_b0_carry__2[23]),
        .O(\rnout_reg[22]_0 [3]));
  LUT4 #(
    .INIT(16'h9009)) 
    a_lt_b0_carry__1_i_6
       (.I0(Q[20]),
        .I1(a_lt_b0_carry__2[20]),
        .I2(Q[21]),
        .I3(a_lt_b0_carry__2[21]),
        .O(\rnout_reg[22]_0 [2]));
  LUT4 #(
    .INIT(16'h9009)) 
    a_lt_b0_carry__1_i_7
       (.I0(Q[18]),
        .I1(a_lt_b0_carry__2[18]),
        .I2(Q[19]),
        .I3(a_lt_b0_carry__2[19]),
        .O(\rnout_reg[22]_0 [1]));
  LUT4 #(
    .INIT(16'h9009)) 
    a_lt_b0_carry__1_i_8
       (.I0(Q[16]),
        .I1(a_lt_b0_carry__2[16]),
        .I2(Q[17]),
        .I3(a_lt_b0_carry__2[17]),
        .O(\rnout_reg[22]_0 [0]));
  LUT4 #(
    .INIT(16'h2F02)) 
    a_lt_b0_carry__2_i_1
       (.I0(Q[30]),
        .I1(a_lt_b0_carry__2[30]),
        .I2(a_lt_b0_carry__2[31]),
        .I3(Q[31]),
        .O(\rnout_reg[30]_1 [3]));
  LUT4 #(
    .INIT(16'h2F02)) 
    a_lt_b0_carry__2_i_2
       (.I0(Q[28]),
        .I1(a_lt_b0_carry__2[28]),
        .I2(a_lt_b0_carry__2[29]),
        .I3(Q[29]),
        .O(\rnout_reg[30]_1 [2]));
  LUT4 #(
    .INIT(16'h2F02)) 
    a_lt_b0_carry__2_i_3
       (.I0(Q[26]),
        .I1(a_lt_b0_carry__2[26]),
        .I2(a_lt_b0_carry__2[27]),
        .I3(Q[27]),
        .O(\rnout_reg[30]_1 [1]));
  LUT4 #(
    .INIT(16'h2F02)) 
    a_lt_b0_carry__2_i_4
       (.I0(Q[24]),
        .I1(a_lt_b0_carry__2[24]),
        .I2(a_lt_b0_carry__2[25]),
        .I3(Q[25]),
        .O(\rnout_reg[30]_1 [0]));
  LUT4 #(
    .INIT(16'h9009)) 
    a_lt_b0_carry__2_i_5
       (.I0(Q[30]),
        .I1(a_lt_b0_carry__2[30]),
        .I2(Q[31]),
        .I3(a_lt_b0_carry__2[31]),
        .O(\rnout_reg[30]_0 [3]));
  LUT4 #(
    .INIT(16'h9009)) 
    a_lt_b0_carry__2_i_6
       (.I0(Q[28]),
        .I1(a_lt_b0_carry__2[28]),
        .I2(Q[29]),
        .I3(a_lt_b0_carry__2[29]),
        .O(\rnout_reg[30]_0 [2]));
  LUT4 #(
    .INIT(16'h9009)) 
    a_lt_b0_carry__2_i_7
       (.I0(Q[26]),
        .I1(a_lt_b0_carry__2[26]),
        .I2(Q[27]),
        .I3(a_lt_b0_carry__2[27]),
        .O(\rnout_reg[30]_0 [1]));
  LUT4 #(
    .INIT(16'h9009)) 
    a_lt_b0_carry__2_i_8
       (.I0(Q[24]),
        .I1(a_lt_b0_carry__2[24]),
        .I2(Q[25]),
        .I3(a_lt_b0_carry__2[25]),
        .O(\rnout_reg[30]_0 [0]));
  LUT4 #(
    .INIT(16'h2F02)) 
    a_lt_b0_carry_i_1
       (.I0(Q[6]),
        .I1(a_lt_b0_carry__2[6]),
        .I2(a_lt_b0_carry__2[7]),
        .I3(Q[7]),
        .O(\rnout_reg[6]_1 [3]));
  LUT4 #(
    .INIT(16'h2F02)) 
    a_lt_b0_carry_i_2
       (.I0(Q[4]),
        .I1(a_lt_b0_carry__2[4]),
        .I2(a_lt_b0_carry__2[5]),
        .I3(Q[5]),
        .O(\rnout_reg[6]_1 [2]));
  LUT4 #(
    .INIT(16'h2F02)) 
    a_lt_b0_carry_i_3
       (.I0(Q[2]),
        .I1(a_lt_b0_carry__2[2]),
        .I2(a_lt_b0_carry__2[3]),
        .I3(Q[3]),
        .O(\rnout_reg[6]_1 [1]));
  LUT4 #(
    .INIT(16'h2F02)) 
    a_lt_b0_carry_i_4
       (.I0(Q[0]),
        .I1(a_lt_b0_carry__2[0]),
        .I2(a_lt_b0_carry__2[1]),
        .I3(Q[1]),
        .O(\rnout_reg[6]_1 [0]));
  LUT4 #(
    .INIT(16'h9009)) 
    a_lt_b0_carry_i_5
       (.I0(Q[6]),
        .I1(a_lt_b0_carry__2[6]),
        .I2(Q[7]),
        .I3(a_lt_b0_carry__2[7]),
        .O(\rnout_reg[6]_0 [3]));
  LUT4 #(
    .INIT(16'h9009)) 
    a_lt_b0_carry_i_6
       (.I0(Q[4]),
        .I1(a_lt_b0_carry__2[4]),
        .I2(Q[5]),
        .I3(a_lt_b0_carry__2[5]),
        .O(\rnout_reg[6]_0 [2]));
  LUT4 #(
    .INIT(16'h9009)) 
    a_lt_b0_carry_i_7
       (.I0(Q[2]),
        .I1(a_lt_b0_carry__2[2]),
        .I2(Q[3]),
        .I3(a_lt_b0_carry__2[3]),
        .O(\rnout_reg[6]_0 [1]));
  LUT4 #(
    .INIT(16'h9009)) 
    a_lt_b0_carry_i_8
       (.I0(Q[0]),
        .I1(a_lt_b0_carry__2[0]),
        .I2(Q[1]),
        .I3(a_lt_b0_carry__2[1]),
        .O(\rnout_reg[6]_0 [0]));
  FDRE #(
    .INIT(1'b0)) 
    \rnout_reg[0] 
       (.C(CLK),
        .CE(\rnout_reg[31]_0 ),
        .D(\rnout_reg[31]_1 [0]),
        .Q(Q[0]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \rnout_reg[10] 
       (.C(CLK),
        .CE(\rnout_reg[31]_0 ),
        .D(\rnout_reg[31]_1 [10]),
        .Q(Q[10]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \rnout_reg[11] 
       (.C(CLK),
        .CE(\rnout_reg[31]_0 ),
        .D(\rnout_reg[31]_1 [11]),
        .Q(Q[11]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \rnout_reg[12] 
       (.C(CLK),
        .CE(\rnout_reg[31]_0 ),
        .D(\rnout_reg[31]_1 [12]),
        .Q(Q[12]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \rnout_reg[13] 
       (.C(CLK),
        .CE(\rnout_reg[31]_0 ),
        .D(\rnout_reg[31]_1 [13]),
        .Q(Q[13]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \rnout_reg[14] 
       (.C(CLK),
        .CE(\rnout_reg[31]_0 ),
        .D(\rnout_reg[31]_1 [14]),
        .Q(Q[14]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \rnout_reg[15] 
       (.C(CLK),
        .CE(\rnout_reg[31]_0 ),
        .D(\rnout_reg[31]_1 [15]),
        .Q(Q[15]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \rnout_reg[16] 
       (.C(CLK),
        .CE(\rnout_reg[31]_0 ),
        .D(\rnout_reg[31]_1 [16]),
        .Q(Q[16]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \rnout_reg[17] 
       (.C(CLK),
        .CE(\rnout_reg[31]_0 ),
        .D(\rnout_reg[31]_1 [17]),
        .Q(Q[17]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \rnout_reg[18] 
       (.C(CLK),
        .CE(\rnout_reg[31]_0 ),
        .D(\rnout_reg[31]_1 [18]),
        .Q(Q[18]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \rnout_reg[19] 
       (.C(CLK),
        .CE(\rnout_reg[31]_0 ),
        .D(\rnout_reg[31]_1 [19]),
        .Q(Q[19]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \rnout_reg[1] 
       (.C(CLK),
        .CE(\rnout_reg[31]_0 ),
        .D(\rnout_reg[31]_1 [1]),
        .Q(Q[1]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \rnout_reg[20] 
       (.C(CLK),
        .CE(\rnout_reg[31]_0 ),
        .D(\rnout_reg[31]_1 [20]),
        .Q(Q[20]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \rnout_reg[21] 
       (.C(CLK),
        .CE(\rnout_reg[31]_0 ),
        .D(\rnout_reg[31]_1 [21]),
        .Q(Q[21]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \rnout_reg[22] 
       (.C(CLK),
        .CE(\rnout_reg[31]_0 ),
        .D(\rnout_reg[31]_1 [22]),
        .Q(Q[22]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \rnout_reg[23] 
       (.C(CLK),
        .CE(\rnout_reg[31]_0 ),
        .D(\rnout_reg[31]_1 [23]),
        .Q(Q[23]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \rnout_reg[24] 
       (.C(CLK),
        .CE(\rnout_reg[31]_0 ),
        .D(\rnout_reg[31]_1 [24]),
        .Q(Q[24]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \rnout_reg[25] 
       (.C(CLK),
        .CE(\rnout_reg[31]_0 ),
        .D(\rnout_reg[31]_1 [25]),
        .Q(Q[25]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \rnout_reg[26] 
       (.C(CLK),
        .CE(\rnout_reg[31]_0 ),
        .D(\rnout_reg[31]_1 [26]),
        .Q(Q[26]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \rnout_reg[27] 
       (.C(CLK),
        .CE(\rnout_reg[31]_0 ),
        .D(\rnout_reg[31]_1 [27]),
        .Q(Q[27]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \rnout_reg[28] 
       (.C(CLK),
        .CE(\rnout_reg[31]_0 ),
        .D(\rnout_reg[31]_1 [28]),
        .Q(Q[28]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \rnout_reg[29] 
       (.C(CLK),
        .CE(\rnout_reg[31]_0 ),
        .D(\rnout_reg[31]_1 [29]),
        .Q(Q[29]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \rnout_reg[2] 
       (.C(CLK),
        .CE(\rnout_reg[31]_0 ),
        .D(\rnout_reg[31]_1 [2]),
        .Q(Q[2]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \rnout_reg[30] 
       (.C(CLK),
        .CE(\rnout_reg[31]_0 ),
        .D(\rnout_reg[31]_1 [30]),
        .Q(Q[30]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \rnout_reg[31] 
       (.C(CLK),
        .CE(\rnout_reg[31]_0 ),
        .D(\rnout_reg[31]_1 [31]),
        .Q(Q[31]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \rnout_reg[3] 
       (.C(CLK),
        .CE(\rnout_reg[31]_0 ),
        .D(\rnout_reg[31]_1 [3]),
        .Q(Q[3]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \rnout_reg[4] 
       (.C(CLK),
        .CE(\rnout_reg[31]_0 ),
        .D(\rnout_reg[31]_1 [4]),
        .Q(Q[4]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \rnout_reg[5] 
       (.C(CLK),
        .CE(\rnout_reg[31]_0 ),
        .D(\rnout_reg[31]_1 [5]),
        .Q(Q[5]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \rnout_reg[6] 
       (.C(CLK),
        .CE(\rnout_reg[31]_0 ),
        .D(\rnout_reg[31]_1 [6]),
        .Q(Q[6]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \rnout_reg[7] 
       (.C(CLK),
        .CE(\rnout_reg[31]_0 ),
        .D(\rnout_reg[31]_1 [7]),
        .Q(Q[7]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \rnout_reg[8] 
       (.C(CLK),
        .CE(\rnout_reg[31]_0 ),
        .D(\rnout_reg[31]_1 [8]),
        .Q(Q[8]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \rnout_reg[9] 
       (.C(CLK),
        .CE(\rnout_reg[31]_0 ),
        .D(\rnout_reg[31]_1 [9]),
        .Q(Q[9]),
        .R(SR));
endmodule

(* ORIG_REF_NAME = "register" *) 
module register_1
   (\rnout_reg[31]_0 ,
    SR,
    \rnout_reg[0]_0 ,
    \rnout_reg[31]_1 ,
    CLK);
  output [31:0]\rnout_reg[31]_0 ;
  input [0:0]SR;
  input [0:0]\rnout_reg[0]_0 ;
  input [31:0]\rnout_reg[31]_1 ;
  input CLK;

  wire CLK;
  wire [0:0]SR;
  wire [0:0]\rnout_reg[0]_0 ;
  wire [31:0]\rnout_reg[31]_0 ;
  wire [31:0]\rnout_reg[31]_1 ;

  FDRE #(
    .INIT(1'b0)) 
    \rnout_reg[0] 
       (.C(CLK),
        .CE(\rnout_reg[0]_0 ),
        .D(\rnout_reg[31]_1 [0]),
        .Q(\rnout_reg[31]_0 [0]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \rnout_reg[10] 
       (.C(CLK),
        .CE(\rnout_reg[0]_0 ),
        .D(\rnout_reg[31]_1 [10]),
        .Q(\rnout_reg[31]_0 [10]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \rnout_reg[11] 
       (.C(CLK),
        .CE(\rnout_reg[0]_0 ),
        .D(\rnout_reg[31]_1 [11]),
        .Q(\rnout_reg[31]_0 [11]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \rnout_reg[12] 
       (.C(CLK),
        .CE(\rnout_reg[0]_0 ),
        .D(\rnout_reg[31]_1 [12]),
        .Q(\rnout_reg[31]_0 [12]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \rnout_reg[13] 
       (.C(CLK),
        .CE(\rnout_reg[0]_0 ),
        .D(\rnout_reg[31]_1 [13]),
        .Q(\rnout_reg[31]_0 [13]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \rnout_reg[14] 
       (.C(CLK),
        .CE(\rnout_reg[0]_0 ),
        .D(\rnout_reg[31]_1 [14]),
        .Q(\rnout_reg[31]_0 [14]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \rnout_reg[15] 
       (.C(CLK),
        .CE(\rnout_reg[0]_0 ),
        .D(\rnout_reg[31]_1 [15]),
        .Q(\rnout_reg[31]_0 [15]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \rnout_reg[16] 
       (.C(CLK),
        .CE(\rnout_reg[0]_0 ),
        .D(\rnout_reg[31]_1 [16]),
        .Q(\rnout_reg[31]_0 [16]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \rnout_reg[17] 
       (.C(CLK),
        .CE(\rnout_reg[0]_0 ),
        .D(\rnout_reg[31]_1 [17]),
        .Q(\rnout_reg[31]_0 [17]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \rnout_reg[18] 
       (.C(CLK),
        .CE(\rnout_reg[0]_0 ),
        .D(\rnout_reg[31]_1 [18]),
        .Q(\rnout_reg[31]_0 [18]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \rnout_reg[19] 
       (.C(CLK),
        .CE(\rnout_reg[0]_0 ),
        .D(\rnout_reg[31]_1 [19]),
        .Q(\rnout_reg[31]_0 [19]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \rnout_reg[1] 
       (.C(CLK),
        .CE(\rnout_reg[0]_0 ),
        .D(\rnout_reg[31]_1 [1]),
        .Q(\rnout_reg[31]_0 [1]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \rnout_reg[20] 
       (.C(CLK),
        .CE(\rnout_reg[0]_0 ),
        .D(\rnout_reg[31]_1 [20]),
        .Q(\rnout_reg[31]_0 [20]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \rnout_reg[21] 
       (.C(CLK),
        .CE(\rnout_reg[0]_0 ),
        .D(\rnout_reg[31]_1 [21]),
        .Q(\rnout_reg[31]_0 [21]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \rnout_reg[22] 
       (.C(CLK),
        .CE(\rnout_reg[0]_0 ),
        .D(\rnout_reg[31]_1 [22]),
        .Q(\rnout_reg[31]_0 [22]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \rnout_reg[23] 
       (.C(CLK),
        .CE(\rnout_reg[0]_0 ),
        .D(\rnout_reg[31]_1 [23]),
        .Q(\rnout_reg[31]_0 [23]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \rnout_reg[24] 
       (.C(CLK),
        .CE(\rnout_reg[0]_0 ),
        .D(\rnout_reg[31]_1 [24]),
        .Q(\rnout_reg[31]_0 [24]),
        .R(SR));
  (* \PinAttr:R:HOLD_DETOUR  = "1504" *) 
  FDRE #(
    .INIT(1'b0)) 
    \rnout_reg[25] 
       (.C(CLK),
        .CE(\rnout_reg[0]_0 ),
        .D(\rnout_reg[31]_1 [25]),
        .Q(\rnout_reg[31]_0 [25]),
        .R(SR));
  (* \PinAttr:R:HOLD_DETOUR  = "1504" *) 
  FDRE #(
    .INIT(1'b0)) 
    \rnout_reg[26] 
       (.C(CLK),
        .CE(\rnout_reg[0]_0 ),
        .D(\rnout_reg[31]_1 [26]),
        .Q(\rnout_reg[31]_0 [26]),
        .R(SR));
  (* \PinAttr:R:HOLD_DETOUR  = "1509" *) 
  FDRE #(
    .INIT(1'b0)) 
    \rnout_reg[27] 
       (.C(CLK),
        .CE(\rnout_reg[0]_0 ),
        .D(\rnout_reg[31]_1 [27]),
        .Q(\rnout_reg[31]_0 [27]),
        .R(SR));
  (* \PinAttr:R:HOLD_DETOUR  = "1514" *) 
  FDRE #(
    .INIT(1'b0)) 
    \rnout_reg[28] 
       (.C(CLK),
        .CE(\rnout_reg[0]_0 ),
        .D(\rnout_reg[31]_1 [28]),
        .Q(\rnout_reg[31]_0 [28]),
        .R(SR));
  (* \PinAttr:R:HOLD_DETOUR  = "1514" *) 
  FDRE #(
    .INIT(1'b0)) 
    \rnout_reg[29] 
       (.C(CLK),
        .CE(\rnout_reg[0]_0 ),
        .D(\rnout_reg[31]_1 [29]),
        .Q(\rnout_reg[31]_0 [29]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \rnout_reg[2] 
       (.C(CLK),
        .CE(\rnout_reg[0]_0 ),
        .D(\rnout_reg[31]_1 [2]),
        .Q(\rnout_reg[31]_0 [2]),
        .R(SR));
  (* \PinAttr:R:HOLD_DETOUR  = "1518" *) 
  FDRE #(
    .INIT(1'b0)) 
    \rnout_reg[30] 
       (.C(CLK),
        .CE(\rnout_reg[0]_0 ),
        .D(\rnout_reg[31]_1 [30]),
        .Q(\rnout_reg[31]_0 [30]),
        .R(SR));
  (* \PinAttr:R:HOLD_DETOUR  = "1518" *) 
  FDRE #(
    .INIT(1'b0)) 
    \rnout_reg[31] 
       (.C(CLK),
        .CE(\rnout_reg[0]_0 ),
        .D(\rnout_reg[31]_1 [31]),
        .Q(\rnout_reg[31]_0 [31]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \rnout_reg[3] 
       (.C(CLK),
        .CE(\rnout_reg[0]_0 ),
        .D(\rnout_reg[31]_1 [3]),
        .Q(\rnout_reg[31]_0 [3]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \rnout_reg[4] 
       (.C(CLK),
        .CE(\rnout_reg[0]_0 ),
        .D(\rnout_reg[31]_1 [4]),
        .Q(\rnout_reg[31]_0 [4]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \rnout_reg[5] 
       (.C(CLK),
        .CE(\rnout_reg[0]_0 ),
        .D(\rnout_reg[31]_1 [5]),
        .Q(\rnout_reg[31]_0 [5]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \rnout_reg[6] 
       (.C(CLK),
        .CE(\rnout_reg[0]_0 ),
        .D(\rnout_reg[31]_1 [6]),
        .Q(\rnout_reg[31]_0 [6]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \rnout_reg[7] 
       (.C(CLK),
        .CE(\rnout_reg[0]_0 ),
        .D(\rnout_reg[31]_1 [7]),
        .Q(\rnout_reg[31]_0 [7]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \rnout_reg[8] 
       (.C(CLK),
        .CE(\rnout_reg[0]_0 ),
        .D(\rnout_reg[31]_1 [8]),
        .Q(\rnout_reg[31]_0 [8]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \rnout_reg[9] 
       (.C(CLK),
        .CE(\rnout_reg[0]_0 ),
        .D(\rnout_reg[31]_1 [9]),
        .Q(\rnout_reg[31]_0 [9]),
        .R(SR));
endmodule
`ifndef GLBL
`define GLBL
`timescale  1 ps / 1 ps

module glbl ();

    parameter ROC_WIDTH = 100000;
    parameter TOC_WIDTH = 0;
    parameter GRES_WIDTH = 10000;
    parameter GRES_START = 10000;

//--------   STARTUP Globals --------------
    wire GSR;
    wire GTS;
    wire GWE;
    wire PRLD;
    wire GRESTORE;
    tri1 p_up_tmp;
    tri (weak1, strong0) PLL_LOCKG = p_up_tmp;

    wire PROGB_GLBL;
    wire CCLKO_GLBL;
    wire FCSBO_GLBL;
    wire [3:0] DO_GLBL;
    wire [3:0] DI_GLBL;
   
    reg GSR_int;
    reg GTS_int;
    reg PRLD_int;
    reg GRESTORE_int;

//--------   JTAG Globals --------------
    wire JTAG_TDO_GLBL;
    wire JTAG_TCK_GLBL;
    wire JTAG_TDI_GLBL;
    wire JTAG_TMS_GLBL;
    wire JTAG_TRST_GLBL;

    reg JTAG_CAPTURE_GLBL;
    reg JTAG_RESET_GLBL;
    reg JTAG_SHIFT_GLBL;
    reg JTAG_UPDATE_GLBL;
    reg JTAG_RUNTEST_GLBL;

    reg JTAG_SEL1_GLBL = 0;
    reg JTAG_SEL2_GLBL = 0 ;
    reg JTAG_SEL3_GLBL = 0;
    reg JTAG_SEL4_GLBL = 0;

    reg JTAG_USER_TDO1_GLBL = 1'bz;
    reg JTAG_USER_TDO2_GLBL = 1'bz;
    reg JTAG_USER_TDO3_GLBL = 1'bz;
    reg JTAG_USER_TDO4_GLBL = 1'bz;

    assign (strong1, weak0) GSR = GSR_int;
    assign (strong1, weak0) GTS = GTS_int;
    assign (weak1, weak0) PRLD = PRLD_int;
    assign (strong1, weak0) GRESTORE = GRESTORE_int;

    initial begin
	GSR_int = 1'b1;
	PRLD_int = 1'b1;
	#(ROC_WIDTH)
	GSR_int = 1'b0;
	PRLD_int = 1'b0;
    end

    initial begin
	GTS_int = 1'b1;
	#(TOC_WIDTH)
	GTS_int = 1'b0;
    end

    initial begin 
	GRESTORE_int = 1'b0;
	#(GRES_START);
	GRESTORE_int = 1'b1;
	#(GRES_WIDTH);
	GRESTORE_int = 1'b0;
    end

endmodule
`endif
