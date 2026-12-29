library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity VHDL_Lab1 is
    port (
        A : in  std_logic_vector(16 downto 0);
        B : in  std_logic_vector(3 downto 0);
        C : in  std_logic_vector(3 downto 0);
        D : in  std_logic_vector(1 downto 0);
        Y : out std_logic_vector(3 downto 0)
    );
end VHDL_Lab1;

architecture Behavioral of VHDL_Lab1 is
    constant ID_LAST5 : std_logic_vector(16 downto 0) := std_logic_vector(to_unsigned(15040, 17));
begin
    process(A, B, C, D)
    begin
        Y <= "0000";

        if A = ID_LAST5 then
            case D is
                when "00" =>
                    if unsigned(B) < unsigned(C) then
                        Y <= B;
                    else
                        Y <= C;
                    end if;
                when "01" =>
                    Y <= B and C;

                when "10" =>
                    Y <= std_logic_vector(unsigned(B) + unsigned(C));

                when "11" =>
                    Y <= B(2 downto 0) & B(3);

                when others =>
                    Y <= "0000";
            end case;
        end if;
    end process;
end Behavioral;