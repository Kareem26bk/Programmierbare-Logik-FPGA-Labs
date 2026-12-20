library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity booth_control is
    Port (
        clk        : in  STD_LOGIC;
        reset_n    : in  STD_LOGIC;
        start      : in  STD_LOGIC;
        p_bits     : in  STD_LOGIC_VECTOR (1 downto 0);
        count_done : in  STD_LOGIC;
        load_en    : out STD_LOGIC;
        add_en     : out STD_LOGIC;
        sub_en     : out STD_LOGIC;
        shift_en   : out STD_LOGIC;
        busy       : out STD_LOGIC;
        done       : out STD_LOGIC
    );
end booth_control;

architecture Behavioral of booth_control is
    type state_type is (S_IDLE, S_LOAD, S_CHECK, S_ADD, S_SUB, S_SHIFT, S_DONE);
    signal state, next_state : state_type := S_IDLE;
begin
    process(clk)
    begin
        if rising_edge(clk) then
            if reset_n = '0' then
                state <= S_IDLE;
            else
                state <= next_state;
            end if;
        end if;
    end process;

    process(state, start, p_bits, count_done)
    begin
        next_state <= state;
        case state is
            when S_IDLE =>
                if start = '1' then
                    next_state <= S_LOAD;
                end if;
            when S_LOAD =>
                next_state <= S_CHECK;
            when S_CHECK =>
                if count_done = '1' then
                    next_state <= S_DONE;
                elsif p_bits = "01" then
                    next_state <= S_ADD;
                elsif p_bits = "10" then
                    next_state <= S_SUB;
                else
                    next_state <= S_SHIFT;
                end if;
            when S_ADD =>
                next_state <= S_SHIFT;
            when S_SUB =>
                next_state <= S_SHIFT;
            when S_SHIFT =>
                next_state <= S_CHECK;
            when S_DONE =>
                if start = '0' then
                    next_state <= S_IDLE;
                end if;
            when others =>
                next_state <= S_IDLE;
        end case;
    end process;

    load_en  <= '1' when state = S_LOAD  else '0';
    add_en   <= '1' when state = S_ADD   else '0';
    sub_en   <= '1' when state = S_SUB   else '0';
    shift_en <= '1' when state = S_SHIFT else '0';
    busy     <= '1' when (state /= S_IDLE and state /= S_DONE) else '0';
    done     <= '1' when state = S_DONE  else '0';
end Behavioral;