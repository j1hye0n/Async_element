(* DONT_TOUCH = "true" *)
module delay_element #(
    parameter SIZE = 20  // LUT 개수 조정 (1개당 + 1ns)
)(
    input   i_d,
    output  o_z
);
    (* DONT_TOUCH = "true" *)wire [SIZE:0] chain;
    assign chain[0] = i_d;

    // LUT1을 이용한 지연 체인 생성 for implementation
    genvar i;
    generate
        for (i = 0; i < SIZE; i = i + 1) begin : delay_chain
            (* DONT_TOUCH = "true" *) 
            LUT1 #(.INIT(2'b10)) lut_inst (
                .I0(chain[i]),
                .O(chain[i+1])
            );
        end
    endgenerate

    // 최종 출력에 지연 시간 적용 for simulation
    assign #(SIZE)o_z = chain[SIZE];

endmodule
