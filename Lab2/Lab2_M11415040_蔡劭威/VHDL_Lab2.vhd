library ieee;
use ieee.std_logic_1164.all;

entity VHDL_Lab2 is
    port (
        ID   : in  std_logic_vector(16 downto 0);
        D_in : in  std_logic_vector(3 downto 0);
        D    : in  std_logic_vector(1 downto 0);
        clk  : in  std_logic;
        Y    : out std_logic_vector(3 downto 0)
    );
end VHDL_Lab2;

architecture Behavioral of VHDL_Lab2 is
    signal Reg_1 : std_logic_vector(3 downto 0);
    signal Reg_2 : std_logic_vector(3 downto 0);
    signal Reg_3 : std_logic_vector(16 downto 0);
begin

    process(clk)
    begin
        if rising_edge(clk) then
            Reg_1 <= D_in;
            Reg_2 <= Reg_1;
            Reg_3 <= ID;
        end if;
    end process;

    U1: entity work.VHDL_Lab1
        port map (
            A => Reg_3,
            B => Reg_2,
            C => Reg_1,
            D => D,
            Y => Y
        );

end Behavioral;