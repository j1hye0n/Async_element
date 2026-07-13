module barrier
(
    input       i_start,
    input       i_in_req,
    output      o_in_ack,
    output      o_out_req,
    input       i_out_ack
);
    (*DONT_TOUCH="yes"*) assign o_out_req    = i_in_req && i_start;
    (*DONT_TOUCH="yes"*) assign o_in_ack     = i_out_ack;
    
endmodule
