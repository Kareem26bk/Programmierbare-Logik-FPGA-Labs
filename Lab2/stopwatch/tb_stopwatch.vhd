library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity tb_stopwatch is
end tb_stopwatch;

architecture sim of tb_stopwatch is
    component stopwatch_top
        Port ( clk, reset, start_stop : in STD_LOGIC; hex0, hex1, hex2, hex3, hex4, hex5 : out STD_LOGIC_VECTOR(6 downto 0) );
    end component;
    signal clk, reset, start_stop : std_logic := '0';
    signal hex0, hex1, hex2, hex3, hex4, hex5 : std_logic_vector(6 downto 0);
begin
    uut: stopwatch_top port map (clk, reset, start_stop, hex0, hex1, hex2, hex3, hex4, hex5);
    
    process begin
        clk <= '0'; wait for 10 ns;
        clk <= '1'; wait for 10 ns;
    end process;
    
    process begin
        reset <= '0'; start_stop <= '1'; wait for 100 ns;
        reset <= '1'; wait for 100 ns;
        start_stop <= '0'; wait for 50 ns; start_stop <= '1';
        wait for 5000 ns;
        start_stop <= '0'; wait for 50 ns; start_stop <= '1';
        wait;
    end process;
end sim;