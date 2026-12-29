library ieee;
use ieee.std_logic_1164.all;

entity Die_Register is
    port (
        clk            : in  std_logic;
        en             : in  std_logic;
        mod_result_in  : in  std_logic_vector(2 downto 0);
        tossing_result : out std_logic_vector(2 downto 0)
    );
end Die_Register;

architecture Behavioral of Die_Register is
    signal reg_data : std_logic_vector(2 downto 0) := (others => '0');
begin
    process(clk)
    begin
        if rising_edge(clk) then
            if en = '1' then
                reg_data <= mod_result_in;
            end if;
        end if;
    end process;

    tossing_result <= reg_data;
end Behavioral;