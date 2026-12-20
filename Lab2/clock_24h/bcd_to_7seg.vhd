library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity bcd_to_7seg is
    Port ( LTN, BLN : in STD_LOGIC; b : in STD_LOGIC_VECTOR(3 downto 0); seg : out STD_LOGIC_VECTOR(6 downto 0));
end bcd_to_7seg;

architecture Behavioral of bcd_to_7seg is
begin
    process(LTN, BLN, b)
    begin
        if (LTN = '0' and BLN = '1') then seg <= "0000000"; 
        elsif (LTN = '0' and BLN = '0') then seg <= "1111111"; 
        elsif (BLN = '1') then seg <= "1111111"; 
        else
            case b is
                when "0000" => seg <= "1000000";
                when "0001" => seg <= "1111001";
                when "0010" => seg <= "0100100";
                when "0011" => seg <= "0110000";
                when "0100" => seg <= "0011001";
                when "0101" => seg <= "0010010";
                when "0110" => seg <= "0000010";
                when "0111" => seg <= "1111000";
                when "1000" => seg <= "0000000";
                when "1001" => seg <= "0010000";
                when others => seg <= "1111111";
            end case;
        end if;
    end process;
end Behavioral;