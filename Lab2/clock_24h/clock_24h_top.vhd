library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity clock_24h_top is
    Port (
        clk, reset, set_btn : in  STD_LOGIC;
        sw    : in  STD_LOGIC_VECTOR (9 downto 0); 
        hex0, hex1, hex2, hex3, hex4, hex5 : out STD_LOGIC_VECTOR (6 downto 0)
    );
end clock_24h_top;

architecture Structural of clock_24h_top is
    component bcd_to_7seg is
        Port ( LTN, BLN : in STD_LOGIC; b : in STD_LOGIC_VECTOR(3 downto 0); seg : out STD_LOGIC_VECTOR(6 downto 0));
    end component;
    
    signal clk_cnt : integer range 0 to 49999999 := 0;
    signal su, st, mu, mt, hu, ht : unsigned(3 downto 0) := (others => '0');
begin
    process(clk, reset)
    begin
        if reset = '0' then
            clk_cnt <= 0;
            su <= (others=>'0'); st <= (others=>'0');
            mu <= (others=>'0'); mt <= (others=>'0');
            hu <= (others=>'0'); ht <= (others=>'0');
        elsif rising_edge(clk) then
            if set_btn = '0' then
                if sw(9) = '1' then
                    ht <= unsigned(sw(5 downto 4)) & "00";
                    hu <= unsigned(sw(3 downto 0));
                else
                    mt <= unsigned(sw(6 downto 4)) & '0';
                    mu <= unsigned(sw(3 downto 0));
                end if;
                su <= (others=>'0'); st <= (others=>'0');
            else
                if clk_cnt = 49999999 then
                    clk_cnt <= 0;
                    if su = 9 then
                        su <= (others => '0');
                        if st = 5 then
                            st <= (others => '0');
                            if mu = 9 then
                                mu <= (others => '0');
                                if mt = 5 then
                                    mt <= (others => '0');
                                    if ht = 2 and hu = 3 then
                                        hu <= (others => '0'); ht <= (others => '0');
                                    elsif hu = 9 then
                                        hu <= (others => '0'); ht <= ht + 1;
                                    else
                                        hu <= hu + 1;
                                    end if;
                                else mt <= mt + 1; end if;
                            else mu <= mu + 1; end if;
                        else st <= st + 1; end if;
                    else su <= su + 1; end if;
                else
                    clk_cnt <= clk_cnt + 1;
                end if;
            end if;
        end if;
    end process;
    
    U_H0: bcd_to_7seg port map ('1', '0', std_logic_vector(su), hex0);
    U_H1: bcd_to_7seg port map ('1', '0', std_logic_vector(st), hex1);
    U_H2: bcd_to_7seg port map ('1', '0', std_logic_vector(mu), hex2);
    U_H3: bcd_to_7seg port map ('1', '0', std_logic_vector(mt), hex3);
    U_H4: bcd_to_7seg port map ('1', '0', std_logic_vector(hu), hex4);
    U_H5: bcd_to_7seg port map ('1', '0', std_logic_vector(ht), hex5);
end Structural;