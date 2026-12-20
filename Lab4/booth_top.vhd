library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity booth_top is
    Port (
        clk     : in  STD_LOGIC;
        reset_n : in  STD_LOGIC;
        start_n : in  STD_LOGIC;
        in_x    : in  STD_LOGIC_VECTOR (3 downto 0);
        in_y    : in  STD_LOGIC_VECTOR (3 downto 0);
        outbus  : out STD_LOGIC_VECTOR (7 downto 0);
        busy    : out STD_LOGIC;
        done    : out STD_LOGIC
    );
end booth_top;

architecture Structural of booth_top is
    component booth_datapath is
        Port (
            clk, reset_n, load_en, add_en, sub_en, shift_en : in  STD_LOGIC;
            in_x, in_y  : in  STD_LOGIC_VECTOR (3 downto 0);
            p_bits      : out STD_LOGIC_VECTOR (1 downto 0);
            count_done  : out STD_LOGIC;
            outbus      : out STD_LOGIC_VECTOR (7 downto 0)
        );
    end component;

    component booth_control is
        Port (
            clk, reset_n, start, count_done : in  STD_LOGIC;
            p_bits : in  STD_LOGIC_VECTOR (1 downto 0);
            load_en, add_en, sub_en, shift_en, busy, done : out STD_LOGIC
        );
    end component;

    signal load_en, add_en, sub_en, shift_en : STD_LOGIC;
    signal p_bits     : STD_LOGIC_VECTOR (1 downto 0);
    signal count_done : STD_LOGIC;
    signal start_sig  : STD_LOGIC;
begin
    start_sig <= not start_n;

    DP: booth_datapath port map (
        clk        => clk,
        reset_n    => reset_n,
        in_x       => in_x,
        in_y       => in_y,
        load_en    => load_en,
        add_en     => add_en,
        sub_en     => sub_en,
        shift_en   => shift_en,
        p_bits     => p_bits,
        count_done => count_done,
        outbus     => outbus
    );

    CU: booth_control port map (
        clk        => clk,
        reset_n    => reset_n,
        start      => start_sig,
        p_bits     => p_bits,
        count_done => count_done,
        load_en    => load_en,
        add_en     => add_en,
        sub_en     => sub_en,
        shift_en   => shift_en,
        busy       => busy,
        done       => done
    );
end Structural;