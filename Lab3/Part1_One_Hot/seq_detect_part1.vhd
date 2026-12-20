library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity seq_detect_part1 is
    Port (
        clk     : in  STD_LOGIC;
        reset_n : in  STD_LOGIC;
        x       : in  STD_LOGIC;
        y       : out STD_LOGIC;
        ledr    : out STD_LOGIC_VECTOR (8 downto 0)
    );
end seq_detect_part1;

architecture Structural of seq_detect_part1 is
    signal Q : STD_LOGIC_VECTOR(8 downto 0) := "000000001";
    signal D : STD_LOGIC_VECTOR(8 downto 0);
begin
    D(0) <= '0';
    D(1) <= (not x) and (Q(0) or Q(5) or Q(6) or Q(7) or Q(8));
    D(2) <= (not x) and Q(1);
    D(3) <= (not x) and Q(2);
    D(4) <= (not x) and (Q(3) or Q(4));
    D(5) <= x and (Q(0) or Q(1) or Q(2) or Q(3) or Q(4));
    D(6) <= x and Q(5);
    D(7) <= x and Q(6);
    D(8) <= x and (Q(7) or Q(8));

    process(clk)
    begin
        if rising_edge(clk) then
            if reset_n = '0' then
                Q <= "000000001";
            else
                Q <= D;
            end if;
        end if;
    end process;

    y    <= Q(4) or Q(8);
    ledr <= Q;
end Structural;