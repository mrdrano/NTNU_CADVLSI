module Modulo_Circuit (
    input  [63:0] rng_in,
    output [2:0]  mod_result
);

    assign mod_result = rng_in % 6;

endmodule