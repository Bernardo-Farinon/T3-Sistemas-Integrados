library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity ps2_driver is
    port (
        clock_in   : in  std_logic;                        
        reset_in   : in  std_logic;                        
        clock_ps2  : in  std_logic;                        
        data_ps2   : in  std_logic;                        
        data_p     : out std_logic_vector(7 downto 0);     
        data_p_en  : out std_logic                         
    );
end entity;

architecture rtl of ps2_driver is

    -- estados fsm
    type state_type is (IDLE, RECEIVE_BITS, PARITY_BIT, STOP_BIT, VALID);

    signal state, next_state : state_type;

    -- sinais internos
    signal bit_count      : integer range 0 to 10 := 0;
    signal shift_reg      : std_logic_vector(7 downto 0) := (others => '0');
    signal parity_bit     : std_logic := '0';
    signal ps2_clk_prev  : std_logic := '1';
    signal data_ready     : std_logic := '0';

    begin

        -- sinc clkps2 para borda de descida
        process(clock_in, reset_in)
        begin
            if reset_in = '1' then
                ps2_clk_prev <= '1';
            elsif rising_edge(clock_in) then
                ps2_clk_prev <= clock_ps2;
            end if;
        end process;

        -- fsm principal
        process(clock_in, reset_in)
        begin
            if reset_in = '1' then
                bit_count <= 0;
                shift_reg <= (others => '0');
                data_ready <= '0';
                data_p_en <= '0';
            elsif rising_edge(clock_in) then
                data_p_en <= '0'; -- default
                case state is
                when IDLE =>
                    if ps2_clk_prev = '1' and clock_ps2 = '0' and data_ps2 = '0' then
                        state <= RECEIVE_BITS;
                        bit_count <= 0;
                    end if;

                when RECEIVE_BITS =>
                    if ps2_clk_prev = '1' and clock_ps2 = '0' then
                        shift_reg(bit_count) <= data_ps2;
                        bit_count <= bit_count + 1;
                        if bit_count = 7 then
                            state <= PARITY_BIT;
                        end if;
                    end if;

                when PARITY_BIT =>
                    if ps2_clk_prev = '1' and clock_ps2 = '0' then
                        parity_bit <= data_ps2;
                        state <= STOP_BIT;
                    end if;

                when STOP_BIT =>
                    if ps2_clk_prev = '1' and clock_ps2 = '0' then
                        state <= VALID;
                    end if;

                when VALID =>
                    data_ready <= '1';
                    data_p <= shift_reg;
                    data_p_en <= '1';
                    state <= IDLE;
                    data_ready <= '0';

                when others =>
                    state <= IDLE;
            end case;
        end if;
    end process;

end architecture;