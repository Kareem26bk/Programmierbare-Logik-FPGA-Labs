library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity seq_detect_part3 is
    Port (
        clk     : in  STD_LOGIC;
        reset_n : in  STD_LOGIC;
        x       : in  STD_LOGIC;
        y       : out STD_LOGIC;
        ledr    : out STD_LOGIC_VECTOR (8 downto 0)
    );
end seq_detect_part3;

architecture Behavior of seq_detect_part3 is
    type State_type is (A, B, C, D, E, F, G, H, I);
    signal z_Q, z_D : State_type := A;
begin
    process(x, z_Q)
    begin
        case z_Q is
            when A =>
                if (x = '0') then z_D <= B; else z_D <= F; end if;
            when B =>
                if (x = '0') then z_D <= C; else z_D <= F; end if;
            when C =>
                if (x = '0') then z_D <= D; else z_D <= F; end if;
            when D =>
                if (x = '0') then z_D <= E; else z_D <= F; end if;
            when E =>
                if (x = '0') then z_D <= E; else z_D <= F; end if;
            when F =>
                if (x = '0') then z_D <= B; else z_D <= G; end if;
            when G =>
                if (x = '0') then z_D <= B; else z_D <= H; end if;
            when H =>
                if (x = '0') then z_D <= B; else z_D <= I; end if;
            when I =>
                if (x = '0') then z_D <= B; else z_D <= I; end if;
            when others =>
                z_D <= A;
        end case;
    end process;

    process(clk)
    begin
        if rising_edge(clk) then
            if reset_n = '0' then
                z_Q <= A;
            else
                z_Q <= z_D;
            end if;
        end if;
    end process;

    y <= '1' when (z_Q = E or z_Q = I) else '0';

    with z_Q select
        ledr <= "000000001" when A,
                "000000010" when B,
                "000000100" when C,
                "000001000" when D,
                "000010000" when E,
                "000100000" when F,
                "001000000" when G,
                "010000000" when H,
                "100000000" when I,
                "000000000" when others;
end Behavior;