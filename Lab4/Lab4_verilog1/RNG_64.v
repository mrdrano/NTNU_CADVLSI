module RNG_64 (
    input  [63:0] seed,
    input         clk,
    input         sel,
    output [63:0] rng_out
);

    wire [63:0] my_CA_output;
    wire [3:0]  my_CA_input [63:0];

    genvar n;
    generate
        for (n = 0; n < 64; n = n + 1) begin : CA_GEN
            localparam integer J = (n == 0)  ? 63 : (n - 1);
            localparam integer K = (n >= 62) ? (n - 62) : (n + 2);
            localparam integer L = (n == 63) ? 0 : (n + 1);

            assign my_CA_input[n] = {
                my_CA_output[n],   // d1 = 0
                my_CA_output[J],   // d2 = -1
                my_CA_output[K],   // d3 = +2
                my_CA_output[L]    // d4 = +1
            };

            CA u_ca (
                .adr (my_CA_input[n]),
                .clk (clk),
                .sel (sel),
                .init(seed[n]),
                .Y   (my_CA_output[n])
            );
        end
    endgenerate

    assign rng_out = my_CA_output;

endmodule