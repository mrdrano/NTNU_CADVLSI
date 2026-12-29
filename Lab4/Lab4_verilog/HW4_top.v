module HW4_top (
    input         clk,
    input         sel,
    input         en,
    input  [63:0] seed,
    output [2:0]  tossing_results,

    // debug outputs
    output [63:0] rng_out_dbg,
    output [2:0]  mod_result_dbg
);

    wire [63:0] rng_out_sig;
    wire [2:0]  mod_result_sig;

    RNG_64 u_rng (
        .seed   (seed),
        .clk    (clk),
        .sel    (sel),
        .rng_out(rng_out_sig)
    );

    Modulo_Circuit u_mod (
        .rng_in    (rng_out_sig),
        .mod_result(mod_result_sig)
    );

    Die_Register u_reg (
        .clk           (clk),
        .en            (en),
        .mod_result_in (mod_result_sig),
        .tossing_result(tossing_results)
    );

    assign rng_out_dbg    = rng_out_sig;
    assign mod_result_dbg = mod_result_sig;

endmodule