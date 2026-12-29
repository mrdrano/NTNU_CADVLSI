library verilog;
use verilog.vl_types.all;
entity RNG_64 is
    port(
        seed            : in     vl_logic_vector(63 downto 0);
        clk             : in     vl_logic;
        sel             : in     vl_logic;
        rng_out         : out    vl_logic_vector(63 downto 0)
    );
end RNG_64;
