library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity tb_HW4_top is
end tb_HW4_top;

architecture Behavioral of tb_HW4_top is

    signal clk             : std_logic := '0';
    signal sel             : std_logic := '0';
    signal en              : std_logic := '0';
    signal seed            : std_logic_vector(63 downto 0) := (others => '0');
    signal tossing_results : std_logic_vector(2 downto 0);
    signal rng_out_dbg     : std_logic_vector(63 downto 0);
    signal mod_result_dbg  : std_logic_vector(2 downto 0);

begin

    -- DUT
    uut: entity work.HW4_top
        port map (
            clk             => clk,
            sel             => sel,
            en              => en,
            seed            => seed,
            tossing_results => tossing_results,
            rng_out_dbg     => rng_out_dbg,
            mod_result_dbg  => mod_result_dbg
        );

    -- clock: 100 ns period (same style as Chapter 8 example)
    clk_process: process
    begin
        while true loop
            clk <= '0';
            wait for 50 ns;
            clk <= '1';
            wait for 50 ns;
        end loop;
    end process;

    -- stimulus
    stim_proc: process
    begin
        -- =====================================================
        -- Step 1: load seed
        -- 你的學號 11415040，末 6 碼 = 415040
        -- 這裡先簡單把 seed 的低位放 415040，其餘補 0
        -- =====================================================
        seed <= std_logic_vector(to_unsigned(415040, 64));
        sel  <= '0';   -- load seed
        en   <= '0';
        wait for 120 ns;

        -- =====================================================
        -- Step 2: start RNG
        -- sel = 1 表示 CA 開始依規則更新
        -- =====================================================
        sel <= '1';
        wait for 300 ns;

        -- =====================================================
        -- Step 3: enable register to capture tossing results
        -- en = 1 時，將 mod_result 鎖進 register
        -- =====================================================
        en <= '1';
        wait for 100 ns;

        -- 保持一段時間觀察結果
        en <= '0';
        wait for 200 ns;

        -- 再次 capture 新結果
        en <= '1';
        wait for 100 ns;
        en <= '0';
        wait for 200 ns;

        wait;
    end process;

end Behavioral;