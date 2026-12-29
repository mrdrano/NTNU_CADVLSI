library verilog;
use verilog.vl_types.all;
entity HW4_top is
    port(
        clk             : in     vl_logic;
        sel             : in     vl_logic;
        en              : in     vl_logic;
        seed            : in     vl_logic_vector(63 downto 0);
        tossing_results : out    vl_logic_vector(2 downto 0);
        rng_out_dbg     : out    vl_logic_vector(63 downto 0);
        mod_result_dbg  : out    vl_logic_vector(2 downto 0)
    );
end HW4_top;
