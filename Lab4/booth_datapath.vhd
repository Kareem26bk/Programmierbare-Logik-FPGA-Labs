library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity booth_datapath is
    Port (
        clk        : in  STD_LOGIC;
        reset_n    : in  STD_LOGIC;
        in_x       : in  STD_LOGIC_VECTOR (3 downto 0);
        in_y       : in  STD_LOGIC_VECTOR (3 downto 0);
        load_en    : in  STD_LOGIC;
        add_en     : in  STD_LOGIC;
        sub_en     : in  STD_LOGIC;
        shift_en   : in  STD_LOGIC;
        p_bits     : out STD_LOGIC_VECTOR (1 downto 0);
        count_done : out STD_LOGIC;
        outbus     : out STD_LOGIC_VECTOR (7 downto 0)
    );
end booth_datapath;

architecture Behavioral of booth_datapath is
    signal M_reg    : signed(4 downto 0) := (others => '0');
    signal A_reg    : signed(4 downto 0) := (others => '0');
    signal P_reg    : STD_LOGIC_VECTOR(3 downto 0) := (others => '0');
    signal P_last   : STD_LOGIC := '0';
    signal cnt      : unsigned(2 downto 0) := (others => '0');
begin
    process(clk)
    begin
        if rising_edge(clk) then
            if reset_n = '0' then
                M_reg  <= (others => '0');
                A_reg  <= (others => '0');
                P_reg  <= (others => '0');
                P_last <= '0';
                cnt    <= (others => '0');
            else
                if load_en = '1' then
                    M_reg  <= signed(in_x(3) & in_x);
                    A_reg  <= (others => '0');
                    P_reg  <= in_y;
                    P_last <= '0';
                    cnt    <= (others => '0');
                elsif add_en = '1' then
                    A_reg <= A_reg + M_reg;
                elsif sub_en = '1' then
                    A_reg <= A_reg - M_reg;
                elsif shift_en = '1' then
                    P_last <= P_reg(0);
                    P_reg  <= std_logic(A_reg(0)) & P_reg(3 downto 1);
                    A_reg  <= A_reg(4) & A_reg(4 downto 1);
                    cnt    <= cnt + 1;
                end if;
            end if;
        end if;
    end process;

    p_bits     <= P_reg(0) & P_last;
    count_done <= '1' when cnt = 4 else '0';
    outbus     <= std_logic_vector(A_reg(3 downto 0)) & P_reg;
end Behavioral;