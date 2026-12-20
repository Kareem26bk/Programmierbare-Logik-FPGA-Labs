library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity tb_seq_detect is
end tb_seq_detect;

architecture sim of tb_seq_detect is
    component seq_detect_part1
        Port (
            clk, reset_n, x : in  STD_LOGIC;
            y               : out STD_LOGIC;
            ledr            : out STD_LOGIC_VECTOR (8 downto 0)
        );
    end component;

    signal clk, reset_n, x : STD_LOGIC := '0';
    signal y               : STD_LOGIC;
    signal ledr            : STD_LOGIC_VECTOR (8 downto 0);
begin
    uut: seq_detect_part1 port map (clk, reset_n, x, y, ledr);

    process begin
        clk <= '0'; wait for 10 ns;
        clk <= '1'; wait for 10 ns;
    end process;

    process begin
        reset_n <= '0'; x <= '0'; wait for 25 ns;
        reset_n <= '1';
        x <= '0'; wait for 100 ns;
        x <= '1'; wait for 100 ns;
        x <= '0'; wait for 20 ns;
        x <= '1'; wait for 20 ns;
        x <= '0'; wait for 20 ns;
        wait;
    end process;
end sim;