library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

use work.ps2_driver_pkg.all;

entity ps2_driver is
    port (
        clock_in  : in  std_logic;
        reset_in  : in  std_logic;
        clock_ps2 : in  std_logic;
        data_ps2  : in  std_logic;
        data_p    : out std_logic_vector(7 downto 0);
        data_p_en : out std_logic
    );
end entity ps2_driver;

architecture Behavioral of ps2_driver is

    type state_type is (IDLE, RECEIVE);
    signal state : state_type := IDLE;

    signal clk_ps2_sync : std_logic := '1';
    signal clk_ps2_prev : std_logic := '1';

    signal bit_count : integer range 0 to 9 := 0;

    signal shift_reg  : std_logic_vector(7 downto 0) := (others => '0');

    signal parity_bit : std_logic := '0';

    signal data_p_reg    : std_logic_vector(7 downto 0) := (others => '0');
    signal data_p_en_reg : std_logic := '0';

begin

    data_p    <= data_p_reg;
    data_p_en <= data_p_en_reg;

    process (clock_in)
        variable parity_calc : std_logic;
    begin
        if rising_edge(clock_in) then

            if reset_in = '1' then
                state         <= IDLE;
                clk_ps2_sync  <= '1';
                clk_ps2_prev  <= '1';
                bit_count     <= 0;
                shift_reg     <= (others => '0');
                parity_bit    <= '0';
                data_p_reg    <= (others => '0');
                data_p_en_reg <= '0';

            else
                data_p_en_reg <= '0';

                clk_ps2_prev <= clk_ps2_sync;
                clk_ps2_sync <= clock_ps2;

                if (clk_ps2_prev = '1' and clk_ps2_sync = '0') then

                    case state is
                        when IDLE =>
                            if data_ps2 = '0' then
                                bit_count <= 0;
                                state     <= RECEIVE;
                            end if;

                        when RECEIVE =>
                            if bit_count <= 7 then
                                shift_reg(bit_count) <= data_ps2;
                                bit_count            <= bit_count + 1;

                            elsif bit_count = 8 then
                                parity_bit <= data_ps2;
                                bit_count  <= bit_count + 1;

                            elsif bit_count = 9 then
                                parity_calc :=
                                    shift_reg(0) xor shift_reg(1) xor
                                    shift_reg(2) xor shift_reg(3) xor
                                    shift_reg(4) xor shift_reg(5) xor
                                    shift_reg(6) xor shift_reg(7);

                                if (data_ps2 = '1') and (parity_bit = not parity_calc) then
                                    data_p_reg    <= scancode_to_ascii(shift_reg);
                                    data_p_en_reg <= '1';  
                                end if;

                                state     <= IDLE;
                                bit_count <= 0;
                            end if;

                    end case;
                end if;  
            end if;  
        end if;  
    end process;

end architecture Behavioral;
