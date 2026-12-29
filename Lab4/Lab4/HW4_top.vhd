library ieee;
use ieee.std_logic_1164.all;

entity HW4_top is
    port (
        clk             : in  std_logic;
        sel             : in  std_logic;
        en              : in  std_logic;
        seed            : in  std_logic_vector(63 downto 0);
        tossing_results : out std_logic_vector(2 downto 0);

        -- debug outputs
        rng_out_dbg     : out std_logic_vector(63 downto 0);
        mod_result_dbg  : out std_logic_vector(2 downto 0)
    );
end HW4_top;

architecture Structural of HW4_top is
    signal rng_out_sig    : std_logic_vector(63 downto 0);
    signal mod_result_sig : std_logic_vector(2 downto 0);
begin

    u_rng : entity work.RNG_64
        port map (
            seed    => seed,
            clk     => clk,
            sel     => sel,
            rng_out => rng_out_sig
        );

    u_mod : entity work.Modulo_Circuit
        port map (
            rng_in     => rng_out_sig,
            mod_result => mod_result_sig
        );

    u_reg : entity work.Die_Register
        port map (
            clk            => clk,
            en             => en,
            mod_result_in  => mod_result_sig,
            tossing_result => tossing_results
        );

    rng_out_dbg    <= rng_out_sig;
    mod_result_dbg <= mod_result_sig;

end Structural;