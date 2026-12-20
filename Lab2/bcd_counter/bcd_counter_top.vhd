library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity bcd_counter_top is
    Port (
        clk   : in  STD_LOGIC;
        reset : in  STD_LOGIC;
        hex0, hex1, hex2  : out STD_LOGIC_VECTOR (6 downto 0)
    );
end bcd_counter_top;

architecture Structural of bcd_counter_top is
    component bcd_to_7seg is
        Port ( LTN, BLN : in STD_LOGIC; b : in STD_LOGIC_VECTOR(3 downto 0); seg : out STD_LOGIC_VECTOR(6 downto 0));
    end component;
    
    signal clk_cnt : integer range 0 to 49999999 := 0;
    signal d0, d1, d2 : unsigned(3 downto 0) := (others => '0');
begin
    process(clk, reset)
    begin
        if reset = '0' then
            clk_cnt <= 0;
            d0 <= (others => '0'); d1 <= (others => '0'); d2 <= (others => '0');
        elsif rising_edge(clk) then
            if clk_cnt = 49999999 then
                clk_cnt <= 0;
                if d0 = 9 then
                    d0 <= (others => '0');
                    if d1 = 9 then
                        d1 <= (others => '0');
                        if d2 = 9 then
                            d2 <= (others => '0');
                        else
                            d2 <= d2 + 1;
                        end if;
                    else
                        d1 <= d1 + 1;
                    end if;
                else
                    d0 <= d0 + 1;
                end if;
            else
                clk_cnt <= clk_cnt + 1;
            end if;
        end if;
    end process;
    
    U_HEX0: bcd_to_7seg port map ('1', '0', std_logic_vector(d0), hex0);
    U_HEX1: bcd_to_7seg port map ('1', '0', std_logic_vector(d1), hex1);
    U_HEX2: bcd_to_7seg port map ('1', '0', std_logic_vector(d2), hex2);
end Structural;