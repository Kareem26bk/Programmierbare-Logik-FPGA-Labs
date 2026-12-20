library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity stopwatch_top is
    Port (
        clk, reset, start_stop : in  STD_LOGIC;
        hex0, hex1, hex2, hex3, hex4, hex5 : out STD_LOGIC_VECTOR (6 downto 0)
    );
end stopwatch_top;

architecture Structural of stopwatch_top is
    component bcd_to_7seg is
        Port ( LTN, BLN : in STD_LOGIC; b : in STD_LOGIC_VECTOR(3 downto 0); seg : out STD_LOGIC_VECTOR(6 downto 0));
    end component;
    
    signal clk_cnt : integer range 0 to 499999 := 0;
    signal msu, mst, su, st, mu, mt : unsigned(3 downto 0) := (others => '0');
    signal running : boolean := false;
    signal btn_reg : std_logic_vector(1 downto 0) := "11"; 
begin
    process(clk, reset)
    begin
        if reset = '0' then
            clk_cnt <= 0; running <= false;
            msu <= (others=>'0'); mst <= (others=>'0');
            su <= (others=>'0'); st <= (others=>'0');
            mu <= (others=>'0'); mt <= (others=>'0');
            btn_reg <= "11";
        elsif rising_edge(clk) then
            btn_reg(0) <= start_stop;
            btn_reg(1) <= btn_reg(0);
            if btn_reg = "10" then 
                running <= not running;
            end if;
            
            if running then
                if clk_cnt = 499999 then
                    clk_cnt <= 0;
                    if msu = 9 then
                        msu <= (others => '0');
                        if mst = 9 then
                            mst <= (others => '0');
                            if su = 9 then
                                su <= (others => '0');
                                if st = 5 then
                                    st <= (others => '0');
                                    if mu = 9 then
                                        mu <= (others => '0');
                                        if mt = 5 then mt <= (others => '0');
                                        else mt <= mt + 1; end if;
                                    else mu <= mu + 1; end if;
                                else st <= st + 1; end if;
                            else su <= su + 1; end if;
                        else mst <= mst + 1; end if;
                    else msu <= msu + 1; end if;
                else
                    clk_cnt <= clk_cnt + 1;
                end if;
            end if;
        end if;
    end process;
    
    U_H0: bcd_to_7seg port map ('1', '0', std_logic_vector(msu), hex0);
    U_H1: bcd_to_7seg port map ('1', '0', std_logic_vector(mst), hex1);
    U_H2: bcd_to_7seg port map ('1', '0', std_logic_vector(su),  hex2);
    U_H3: bcd_to_7seg port map ('1', '0', std_logic_vector(st),  hex3);
    U_H4: bcd_to_7seg port map ('1', '0', std_logic_vector(mu),  hex4);
    U_H5: bcd_to_7seg port map ('1', '0', std_logic_vector(mt),  hex5);
end Structural;