`timescale 1ns / 1ps

// Constants
`define AES128
//`define AES192
//`define AES256


`define	STATE   	128
`define KEY         256
`define	SIZE        2
`define	ROUND_N		4

`define	KEY_128		128
`define DATA_WIDTH 16

// COMB DELAY SIZE
/*
`define D_IN        0
`define D_START     10
`define D_WH_SEL    15
`define D_IF_SBSR   15
`define D_IF_SEL    10
`define D_IF_MXC    20
`define D_IF_PASS   2
`define D_KS        20
`define D_ADD_RK    10
*/
`define D_START     2
`define D_WH_SEL    2
`define D_IF_SBSR   2
`define D_IF_SEL    2
`define D_IF_MXC    2
`define D_IF_PASS   2
`define D_KS        2
`define D_ADD_RK    2



// Delay size
`define ADD_DELAY 10
`define LUT_CHAIN_SIZE 10
`define AND2_DELAY 2  // 2 input AND gate
`define AND3_DELAY 3  // 3 input AND gate
`define NOT1_DELAY 1  // 1 input NOT gate
`define ANDOR3_DELAY 4 // Complex AND_OR gate
`define REG_CQ_DELAY 1 // Clk to Q delay
`define ADDER_DELAY 15 // Adder delay

`define OR2_DELAY 2   // 2 input OR gate
`define XOR_DELAY 3   // 2 input XOR gate
