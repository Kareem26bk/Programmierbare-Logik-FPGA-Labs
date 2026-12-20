library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity tb_bcd_counter is
end tb_bcd_counter;

architecture sim of tb_bcd_counter is
    component bcd_counter_top
        Port ( clk, reset : in STD_LOGIC; hex0, hex1, hex2 : out STD_LOGIC_VECTOR(6 downto 0) );
    end component;
    signal clk, reset : std_logic := '0';
    signal hex0, hex1, hex2 : std_logic_vector(6 downto 0);
begin
    uut: bcd_counter_top port map (clk, reset, hex0, hex1, hex2);
    
    process begin
        clk <= '0'; wait for 10 ns;
        clk <= '1'; wait for 10 ns;
    end process;
    
    process begin
        reset <= '0'; wait for 50 ns;
        reset <= '1'; wait;
    end process;
end sim;