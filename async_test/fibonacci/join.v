`include "defs.v"

module join_type
#(
    parameter PHASE_INIT_OUT = 0
)
(
    input       i_rstn,
    
    input       i_inA_req,
    output      o_inA_ack,
    input       i_inB_req,
    output      o_inB_ack,
    
    output      o_outC_req,
    input       i_outC_ack
);
    //////////////////////////// internal signal ////////////////////////////
    (* DONT_TOUCH="TRUE" *)reg         phase_out;
    (* DONT_TOUCH="TRUE" *)wire        click;
    //////////////////////////// click assign ////////////////////////////
    (* DONT_TOUCH="TRUE" *)assign      #(`AND3_DELAY+`OR2_DELAY)click = (i_inA_req&&i_inB_req&&(!phase_out))||((!i_inA_req)&&(!i_inB_req)&&phase_out);
    //////////////////////////// click ////////////////////////////
    always @(posedge click or negedge i_rstn) begin
        if (!i_rstn) begin
            phase_out <= PHASE_INIT_OUT;
        end else begin
            phase_out <= #(`REG_CQ_DELAY)!phase_out;
        end
    end
    //////////////////////////// output assign ////////////////////////////
    assign  o_outC_req   = phase_out;

    assign  o_inA_ack   = i_outC_ack;
    assign  o_inB_ack   = i_outC_ack;

endmodule