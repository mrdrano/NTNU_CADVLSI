library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity Controller_HW3 is
    port (
        clk    : in  std_logic;
        ID     : in  std_logic_vector(16 downto 0);
        Write  : in  std_logic;
        Read   : in  std_logic;
        R_Addr : out std_logic_vector(2 downto 0);
        W_Addr : out std_logic_vector(2 downto 0);
        W_En   : out std_logic;
        R_En   : out std_logic
    );
end Controller_HW3;

architecture Behavioral of Controller_HW3 is
    constant ID_LAST5 : std_logic_vector(16 downto 0) :=
        std_logic_vector(to_unsigned(15040, 17));

    type state_type is (
        IDLE,
        WSTATE1, WSTATE2, WSTATE3, WSTATE4, WSTATE5, WSTATE6, WSTATE7, WSTATE8,
        RSTATE1, RSTATE2, RSTATE3, RSTATE4, RSTATE5, RSTATE6, RSTATE7, RSTATE8
    );

    signal state, next_state : state_type := IDLE;
begin

    -- state register
    process(clk)
    begin
        if rising_edge(clk) then
            state <= next_state;
        end if;
    end process;

    -- next state logic
    process(state, ID, Write, Read)
    begin
        next_state <= state;

        case state is
            when IDLE =>
                if ID = ID_LAST5 then
                    if Write = '1' then           -- write priority
                        next_state <= WSTATE1;
                    elsif Read = '1' then
                        next_state <= RSTATE1;
                    else
                        next_state <= IDLE;
                    end if;
                else
                    next_state <= IDLE;
                end if;

            when WSTATE1 => next_state <= WSTATE2;
            when WSTATE2 => next_state <= WSTATE3;
            when WSTATE3 => next_state <= WSTATE4;
            when WSTATE4 => next_state <= WSTATE5;
            when WSTATE5 => next_state <= WSTATE6;
            when WSTATE6 => next_state <= WSTATE7;
            when WSTATE7 => next_state <= WSTATE8;
            when WSTATE8 => next_state <= IDLE;

            when RSTATE1 => next_state <= RSTATE2;
            when RSTATE2 => next_state <= RSTATE3;
            when RSTATE3 => next_state <= RSTATE4;
            when RSTATE4 => next_state <= RSTATE5;
            when RSTATE5 => next_state <= RSTATE6;
            when RSTATE6 => next_state <= RSTATE7;
            when RSTATE7 => next_state <= RSTATE8;
            when RSTATE8 => next_state <= IDLE;
        end case;
    end process;

    -- output logic
    process(state)
    begin
        R_Addr <= "000";
        W_Addr <= "000";
        W_En   <= '0';
        R_En   <= '0';

        case state is
            when IDLE =>
                R_Addr <= "000";
                W_Addr <= "000";
                W_En   <= '0';
                R_En   <= '0';

            when WSTATE1 => W_Addr <= "000"; W_En <= '1'; R_En <= '0';
            when WSTATE2 => W_Addr <= "001"; W_En <= '1'; R_En <= '0';
            when WSTATE3 => W_Addr <= "010"; W_En <= '1'; R_En <= '0';
            when WSTATE4 => W_Addr <= "011"; W_En <= '1'; R_En <= '0';
            when WSTATE5 => W_Addr <= "100"; W_En <= '1'; R_En <= '0';
            when WSTATE6 => W_Addr <= "101"; W_En <= '1'; R_En <= '0';
            when WSTATE7 => W_Addr <= "110"; W_En <= '1'; R_En <= '0';
            when WSTATE8 => W_Addr <= "111"; W_En <= '1'; R_En <= '0';

            when RSTATE1 => R_Addr <= "000"; W_En <= '0'; R_En <= '1';
            when RSTATE2 => R_Addr <= "001"; W_En <= '0'; R_En <= '1';
            when RSTATE3 => R_Addr <= "010"; W_En <= '0'; R_En <= '1';
            when RSTATE4 => R_Addr <= "011"; W_En <= '0'; R_En <= '1';
            when RSTATE5 => R_Addr <= "100"; W_En <= '0'; R_En <= '1';
            when RSTATE6 => R_Addr <= "101"; W_En <= '0'; R_En <= '1';
            when RSTATE7 => R_Addr <= "110"; W_En <= '0'; R_En <= '1';
            when RSTATE8 => R_Addr <= "111"; W_En <= '0'; R_En <= '1';
        end case;
    end process;

end Behavioral;