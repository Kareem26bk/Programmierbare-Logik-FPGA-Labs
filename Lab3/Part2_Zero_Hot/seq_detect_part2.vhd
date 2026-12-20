library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity seq_detect_part2 is
    Port (
        clk     : in  STD_LOGIC;
        reset_n : in  STD_LOGIC;
        x       : in  STD_LOGIC;
        y       : out STD_LOGIC;
        ledr    : out STD_LOGIC_VECTOR (8 downto 0)
    );
end seq_detect_part2;

architecture Structural of seq_detect_part2 is
    signal z : STD_LOGIC_VECTOR(8 downto 0) := (others => '0');
    signal D : STD_LOGIC_VECTOR(8 downto 0);
begin
    D(0) <= '1';
    D(1) <= (not x) and ((not z(0)) or z(5) or z(6) or z(7) or z(8));
    D(2) <= (not x) and z(1);
    D(3) <= (not x) and z(2);
    D(4) <= (not x) and (z(3) or z(4));
    D(5) <= x and ((not z(0)) or z(1) or z(2) or z(3) or z(4));
    D(6) <= x and z(5);
    D(7) <= x and z(6);
    D(8) <= x and (z(7) or z(8));

    process(clk)
    begin
        if rising_edge(clk) then
            if reset_n = '0' then
                z <= (others => '0');
            else
                z <= D;
            end if;
        end if;
    end process;

    y    <= z(4) or z(8);
    ledr <= z;
end Structural;