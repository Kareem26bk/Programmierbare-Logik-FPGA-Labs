library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity tb_bcd_to_7seg is
end tb_bcd_to_7seg;

architecture sim of tb_bcd_to_7seg is

    signal LTN : std_logic := '1';
    signal BLN : std_logic := '0';
    signal bcd : std_logic_vector(3 downto 0) := "0000";
    signal seg : std_logic_vector(6 downto 0);

begin

    uut: entity work.bcd_to_7seg
        port map (
            LTN => LTN,
            BLN => BLN,
            bcd => bcd,
            seg => seg
        );

    process
    begin
        LTN <= '1';
        BLN <= '0';

        for i in 0 to 9 loop
            bcd <= std_logic_vector(to_unsigned(i, 4));
            wait for 10 ns;
        end loop;

        LTN <= '0';
        BLN <= '1';
        wait for 10 ns;

        LTN <= '0';
        BLN <= '0';
        wait for 10 ns;

        wait;
    end process;

end sim;
