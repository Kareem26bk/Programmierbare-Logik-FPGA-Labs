library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity tb_binary_to_bcd is
end entity;

architecture sim of tb_binary_to_bcd is

    constant C_INPUT_WIDTH : integer := 7;
    constant C_BCD_DIGITS  : integer := 3;

    signal clk_in    : std_logic := '0';
    signal rst_in    : std_logic := '0';
    signal binary_in : std_logic_vector(6 downto 0) := (others => '0');
    signal start_in  : std_logic := '0';

    signal bcd_out   : std_logic_vector(11 downto 0);
    signal busy_out  : std_logic;

begin

    -- Takt: 20 ns Periodendauer
    clk_in <= not clk_in after 10 ns;

    -- Zu testendes Modul
    uut: entity work.binary_to_bcd
        generic map (
            G_BCD_DIGITS  => C_BCD_DIGITS,
            G_INPUT_WIDTH => C_INPUT_WIDTH
        )
        port map (
            clk_in    => clk_in,
            rst_in    => rst_in,
            binary_in => binary_in,
            start_in  => start_in,
            bcd_out   => bcd_out,
            busy_out  => busy_out
        );

    -- Testablauf
    stimulus: process
    begin

        -- Reset
        rst_in <= '1';
        wait for 25 ns;
        rst_in <= '0';

        -- Test 1: 9
        binary_in <= std_logic_vector(to_unsigned(9, 7));
        wait until rising_edge(clk_in);
        start_in <= '1';
        wait until rising_edge(clk_in);
        start_in <= '0';
        wait until busy_out = '1';
        wait until busy_out = '0';
        wait for 21 ns;

        -- Test 2: 10
        binary_in <= std_logic_vector(to_unsigned(10, 7));
        wait until rising_edge(clk_in);
        start_in <= '1';
        wait until rising_edge(clk_in);
        start_in <= '0';
        wait until busy_out = '1';
        wait until busy_out = '0';
        wait for 21 ns;

        -- Test 3: 85
        binary_in <= std_logic_vector(to_unsigned(85, 7));
        wait until rising_edge(clk_in);
        start_in <= '1';
        wait until rising_edge(clk_in);
        start_in <= '0';
        wait until busy_out = '1';
        wait until busy_out = '0';
        wait for 21 ns;

        -- Test 4: 127
        binary_in <= std_logic_vector(to_unsigned(127, 7));
        wait until rising_edge(clk_in);
        start_in <= '1';
        wait until rising_edge(clk_in);
        start_in <= '0';
        wait until busy_out = '1';
        wait until busy_out = '0';
        wait for 21 ns;

        report "Alle Tests abgeschlossen." severity note;
        wait;

    end process;

end architecture;
