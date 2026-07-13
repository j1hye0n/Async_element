`include "defs.v"
module decoup_hs_reg
#(
    parameter PHASE_INIT_IN     = 0,
    parameter PHASE_INIT_OUT    = 0
)(
    input       i_rstn,
    
    input       i_in_req,
    output      o_in_ack,
    
    output      o_out_req,
    input       i_out_ack,

    output      o_click
);
    //////////////////////////// internal signal ////////////////////////////
    (* DONT_TOUCH="TRUE" *)reg         phase_in;
    (* DONT_TOUCH="TRUE" *)reg         phase_out;
    (* DONT_TOUCH="TRUE" *)wire        xor_out, xnor_out, click;
    //////////////////////////// click assign ////////////////////////////
    (* DONT_TOUCH="TRUE" *)assign      #(`XOR_DELAY)xor_out = i_in_req ^ phase_in;
    (* DONT_TOUCH="TRUE" *)assign      #(`XOR_DELAY)xnor_out = !(i_out_ack ^ phase_out);
    (* DONT_TOUCH="TRUE" *)assign      #(`AND2_DELAY)click = xor_out && xnor_out;
    //////////////////////////// click ////////////////////////////
    always @(posedge click or negedge i_rstn) begin
        if (!i_rstn) begin
            phase_in    <= PHASE_INIT_IN;
            phase_out   <= PHASE_INIT_OUT;
        end else begin
            phase_in <= #(`REG_CQ_DELAY)!phase_in;
            phase_out <= #(`REG_CQ_DELAY)!phase_out;
        end
    end
    //////////////////////////// output assingn ////////////////////////////
    assign      o_click = click;

    assign      o_in_ack  = phase_in;
    assign      o_out_req = phase_out;

endmodule
