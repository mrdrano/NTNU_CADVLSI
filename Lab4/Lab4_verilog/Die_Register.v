module Die_Register (
    input        clk,
    input        en,
    input  [2:0] mod_result_in,
    output reg [2:0] tossing_result
);

    initial tossing_result = 3'b000;

    always @(posedge clk) begin
        if (en)
            tossing_result <= mod_result_in;
    end

endmodule