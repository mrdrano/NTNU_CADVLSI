library ieee;
use ieee.std_logic_1164.all;

entity HW3_top is
    port (
        clk         : in  std_logic;
        Write       : in  std_logic;
        Read        : in  std_logic;
        ID          : in  std_logic_vector(16 downto 0);
        Data_Input  : in  std_logic_vector(7 downto 0);
        Data_Output : out std_logic_vector(7 downto 0);

        -- debug outputs
        R_Addr_dbg  : out std_logic_vector(2 downto 0);
        W_Addr_dbg  : out std_logic_vector(2 downto 0);
        W_En_dbg    : out std_logic;
        R_En_dbg    : out std_logic
    );
end HW3_top;

architecture Behavioral of HW3_top is
    signal R_Addr_sig : std_logic_vector(2 downto 0);
    signal W_Addr_sig : std_logic_vector(2 downto 0);
    signal W_En_sig   : std_logic;
    signal R_En_sig   : std_logic;
begin

    u_controller : entity work.Controller_HW3
        port map (
            clk    => clk,
            ID     => ID,
            Write  => Write,
            Read   => Read,
            R_Addr => R_Addr_sig,
            W_Addr => W_Addr_sig,
            W_En   => W_En_sig,
            R_En   => R_En_sig
        );

    u_ram : entity work.RAM_2port
        port map (
            clk         => clk,
            W_En        => W_En_sig,
            R_En        => R_En_sig,
            W_Addr      => W_Addr_sig,
            R_Addr      => R_Addr_sig,
            Data_Input  => Data_Input,
            Data_Output => Data_Output
        );

    R_Addr_dbg <= R_Addr_sig;
    W_Addr_dbg <= W_Addr_sig;
    W_En_dbg   <= W_En_sig;
    R_En_dbg   <= R_En_sig;

end Behavioral;