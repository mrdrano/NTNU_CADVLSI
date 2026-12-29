library verilog;
use verilog.vl_types.all;
entity CA is
    port(
        adr             : in     vl_logic_vector(3 downto 0);
        clk             : in     vl_logic;
        sel             : in     vl_logic;
        init            : in     vl_logic;
        Y               : out    vl_logic
    );
end CA;
