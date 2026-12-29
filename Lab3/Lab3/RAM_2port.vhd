library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity RAM_2port is
    port (
        clk         : in  std_logic;
        W_En        : in  std_logic;
        R_En        : in  std_logic;
        W_Addr      : in  std_logic_vector(2 downto 0);
        R_Addr      : in  std_logic_vector(2 downto 0);
        Data_Input  : in  std_logic_vector(7 downto 0);
        Data_Output : out std_logic_vector(7 downto 0)
    );
end RAM_2port;

architecture Behavioral of RAM_2port is
    type ram_type is array (0 to 7) of std_logic_vector(7 downto 0);
    signal mem      : ram_type := (others => (others => '0'));
    signal data_reg : std_logic_vector(7 downto 0) := (others => '0');
begin

    process(clk)
    begin
        if rising_edge(clk) then
            -- write
            if W_En = '1' then
                mem(to_integer(unsigned(W_Addr))) <= Data_Input;
            end if;

            -- read only when controller is in read states
            if R_En = '1' then
                data_reg <= mem(to_integer(unsigned(R_Addr)));
            end if;
        end if;
    end process;

    Data_Output <= data_reg;

end Behavioral;