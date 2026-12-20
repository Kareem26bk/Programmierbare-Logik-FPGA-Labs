library ieee;
use ieee.std_logic_1164.all;

entity bcd_to_7seg is
    port (
        LTN : in std_logic;
        BLN : in std_logic;
        bcd : in std_logic_vector(3 downto 0);
        seg : out std_logic_vector(6 downto 0)
    );
end entity bcd_to_7seg;

architecture Behavioral of bcd_to_7seg is
begin

    p_decoder: process(LTN, BLN, bcd)
    begin
        if LTN = '0' and BLN = '1' then
            seg <= "0000000";

        elsif LTN = '0' and BLN = '0' then
            seg <= "1111111";

        elsif LTN = '1' and BLN = '0' then
            case bcd is
                when "0000" => seg <= "0000001"; -- 0
                when "0001" => seg <= "1001111"; -- 1
                when "0010" => seg <= "0010010"; -- 2
                when "0011" => seg <= "0000110"; -- 3
                when "0100" => seg <= "1001100"; -- 4
                when "0101" => seg <= "0100100"; -- 5
                when "0110" => seg <= "0100000"; -- 6
                when "0111" => seg <= "0001111"; -- 7
                when "1000" => seg <= "0000000"; -- 8
                when "1001" => seg <= "0000100"; -- 9
                when others => seg <= "1111111"; -- 10 bis 15
            end case;

        else
            seg <= "1111111";
        end if;
    end process p_decoder;

end architecture Behavioral;
