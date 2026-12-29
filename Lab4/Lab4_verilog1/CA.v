module CA (
    input  [3:0] adr,
    input        clk,
    input        sel,
    input        init,
    output reg   Y
);

    reg X;

    always @(*) begin
        case (adr)
            4'b0000: X = 1'b0;
            4'b0001: X = 1'b1;
            4'b0010: X = 1'b1;
            4'b0011: X = 1'b0;
            4'b0100: X = 1'b0;
            4'b0101: X = 1'b0;
            4'b0110: X = 1'b0;
            4'b0111: X = 1'b1;
            4'b1000: X = 1'b1;
            4'b1001: X = 1'b1;
            4'b1010: X = 1'b1;
            4'b1011: X = 1'b0;
            4'b1100: X = 1'b0;
            4'b1101: X = 1'b1;
            4'b1110: X = 1'b0;
            4'b1111: X = 1'b1;
            default: X = 1'b1;
        endcase
    end

    always @(posedge clk) begin
        if (sel == 1'b0)
            Y <= init;   // load seed bit
        else
            Y <= X;      // CA update
    end

endmodule