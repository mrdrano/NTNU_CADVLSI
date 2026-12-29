library ieee;
use std.textio.all;
use ieee.std_logic_1164.all;
use ieee.std_logic_textio.all;
use ieee.numeric_std.all;

entity tb_RNG_64 is
end tb_RNG_64;

architecture arch_test of tb_RNG_64 is

    signal clk     : std_logic := '0';
    signal sel     : std_logic := '0';
    signal seed    : std_logic_vector(63 downto 0) := (others => '0');
    signal rng_out : std_logic_vector(63 downto 0);

begin

    -- =====================================================
    -- Entity Under Test
    -- =====================================================
    uut: entity work.RNG_64
        port map (
            seed    => seed,
            clk     => clk,
            sel     => sel,
            rng_out => rng_out
        );

    -- =====================================================
    -- Clock generator: 100 ns period
    -- Same style as Chapter 8 example
    -- =====================================================
    clk <= '1' after 50 ns when clk = '0' else
           '0' after 50 ns;

    -- =====================================================
    -- Stimulus process
    -- 你的學號 11415040，末 6 碼 = 415040
    -- 這裡先把 seed 的低位設成 415040，其餘補 0
    -- =====================================================
    process
    begin
        -- load seed
        seed <= std_logic_vector(to_unsigned(415040, 64));
        sel  <= '0';
        wait for 100 ns;

        -- start RNG evolution
        sel <= '1';

        -- 讓 RNG 跑一段時間
        wait for 2000 ns;

        wait;
    end process;

    -- =====================================================
    -- Write RNG output to text file
    -- =====================================================
    process(rng_out)
        file output_data : text is out "output_data.txt";
        variable out_data : line;
    begin
        if (rng_out /= (rng_out'range => 'U')) then
            write(out_data, rng_out);
            writeline(output_data, out_data);
        end if;
    end process;

end arch_test;