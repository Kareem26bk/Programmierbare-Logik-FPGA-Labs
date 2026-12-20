library ieee;
use ieee.std_logic_1164.all;

entity binary_to_7seg is
    port (
        clk_in       : in  std_logic;
        rst_in       : in  std_logic;
        start_in     : in  std_logic;
        binary_in    : in  std_logic_vector(6 downto 0);

        seg_hundreds : out std_logic_vector(6 downto 0);
        seg_tens     : out std_logic_vector(6 downto 0);
        seg_ones     : out std_logic_vector(6 downto 0);

        busy_out     : out std_logic
    );
end entity binary_to_7seg;

architecture Structural of binary_to_7seg is

    signal bcd_internal : std_logic_vector(11 downto 0);

    -- Interne Signale der drei 7-Segment-Decoder
    signal seg_hundreds_internal : std_logic_vector(6 downto 0);
    signal seg_tens_internal     : std_logic_vector(6 downto 0);
    signal seg_ones_internal     : std_logic_vector(6 downto 0);

begin

    -- Binär zu BCD
    converter: entity work.binary_to_bcd
        generic map (
            G_BCD_DIGITS  => 3,
            G_INPUT_WIDTH => 7
        )
        port map (
            clk_in    => clk_in,
            rst_in    => not rst_in,
            binary_in => binary_in,
            start_in  => not start_in,
            bcd_out   => bcd_internal,
            busy_out  => busy_out
        );

    -- Hunderterstelle
    hundreds: entity work.bcd_to_7seg
        port map (
            LTN => '1',
            BLN => '0',
            bcd => bcd_internal(11 downto 8),
            seg => seg_hundreds_internal
        );

    -- Zehnerstelle
    tens: entity work.bcd_to_7seg
        port map (
            LTN => '1',
            BLN => '0',
            bcd => bcd_internal(7 downto 4),
            seg => seg_tens_internal
        );

    -- Einerstelle
    ones: entity work.bcd_to_7seg
        port map (
            LTN => '1',
            BLN => '0',
            bcd => bcd_internal(3 downto 0),
            seg => seg_ones_internal
        );

    -- Bitreihenfolge für die DE2-115-Anzeigen umdrehen
    seg_hundreds <= seg_hundreds_internal(0) &
                    seg_hundreds_internal(1) &
                    seg_hundreds_internal(2) &
                    seg_hundreds_internal(3) &
                    seg_hundreds_internal(4) &
                    seg_hundreds_internal(5) &
                    seg_hundreds_internal(6);

    seg_tens <= seg_tens_internal(0) &
                seg_tens_internal(1) &
                seg_tens_internal(2) &
                seg_tens_internal(3) &
                seg_tens_internal(4) &
                seg_tens_internal(5) &
                seg_tens_internal(6);

    seg_ones <= seg_ones_internal(0) &
                seg_ones_internal(1) &
                seg_ones_internal(2) &
                seg_ones_internal(3) &
                seg_ones_internal(4) &
                seg_ones_internal(5) &
                seg_ones_internal(6);

end architecture Structural;