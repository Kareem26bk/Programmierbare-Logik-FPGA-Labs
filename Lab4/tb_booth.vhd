library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity tb_booth is
end tb_booth;

architecture sim of tb_booth is
    component booth_top is
        Port (
            clk, reset_n, start_n : in  STD_LOGIC;
            in_x, in_y            : in  STD_LOGIC_VECTOR (3 downto 0);
            outbus                : out STD_LOGIC_VECTOR (7 downto 0);
            busy, done            : out STD_LOGIC
        );
    end component;

    signal clk, reset_n, start_n : STD_LOGIC := '1';
    signal in_x, in_y            : STD_LOGIC_VECTOR (3 downto 0) := (others => '0');
    signal outbus                : STD_LOGIC_VECTOR (7 downto 0);
    signal busy, done            : STD_LOGIC;
begin
    uut: booth_top port map (clk, reset_n, start_n, in_x, in_y, outbus, busy, done);

    process begin
        clk <= '0'; wait for 10 ns;
        clk <= '1'; wait for 10 ns;
    end process;

    process begin
        reset_n <= '0'; start_n <= '1'; wait for 40 ns;
        reset_n <= '1'; wait for 20 ns;

        in_x <= "0010"; in_y <= "0010";
        start_n <= '0'; wait for 40 ns; start_n <= '1';
        wait for 300 ns;

        in_x <= "0110"; in_y <= "0111";
        start_n <= '0'; wait for 40 ns; start_n <= '1';
        wait for 300 ns;

        in_x <= "0110"; in_y <= "1001";
        start_n <= '0'; wait for 40 ns; start_n <= '1';
        wait for 300 ns;

        in_x <= "1000"; in_y <= "1000";
        start_n <= '0'; wait for 40 ns; start_n <= '1';
        wait for 300 ns;

        wait;
    end process;
end sim;