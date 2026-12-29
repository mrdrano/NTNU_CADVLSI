library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity Modulo_Circuit is
    port (
        rng_in     : in  std_logic_vector(63 downto 0);
        mod_result : out std_logic_vector(2 downto 0)
    );
end Modulo_Circuit;

architecture Behavioral of Modulo_Circuit is
begin
    process(rng_in)
        variable temp_mod : integer range 0 to 5;
    begin
        temp_mod := to_integer(unsigned(rng_in)) mod 6;
        mod_result <= std_logic_vector(to_unsigned(temp_mod, 3));
    end process;
end Behavioral;