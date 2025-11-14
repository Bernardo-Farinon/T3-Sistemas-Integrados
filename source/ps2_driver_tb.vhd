library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity ps2_driver_tb is
end entity ps2_driver_tb;

architecture Behavioral of ps2_driver_tb is

    signal clock_in  : std_logic := '0';
    signal reset_in  : std_logic := '0';
    signal clock_ps2 : std_logic := '0';
    signal data_ps2  : std_logic := '1'; --idle
    signal data_p    : std_logic_vector(7 downto 0);
    signal data_p_en : std_logic;

    signal clk_div     : std_logic := '0';
    signal clk_div_cnt : integer := 0;

begin

    DUT : entity work.ps2_driver
        port map (
            clock_in  => clock_in,
            reset_in  => reset_in,
            clock_ps2 => clock_ps2,
            data_ps2  => data_ps2,
            data_p    => data_p,
            data_p_en => data_p_en
        );

    clock_in <= not clock_in after 5 ns;

    clock_ps2 <= clk_div;

    clk_divider_proc : process(clock_in)
        constant DIV : integer := 1000;  -- 100 MHz 
    begin
        if rising_edge(clock_in) then

            if clk_div_cnt < (DIV - 1) then
                clk_div_cnt <= clk_div_cnt + 1;
            else
                clk_div_cnt <= 0;
            end if;

            if clk_div_cnt < (DIV / 2) then
                clk_div <= '0';
            else
                clk_div <= '1';
            end if;
        end if;
    end process clk_divider_proc;

    reset_proc : process
    begin
        reset_in <= '1';
        wait for 200 ns;
        reset_in <= '0';
        wait;
    end process;

    stim_all_proc : process
        type sc_array is array (natural range <>) of std_logic_vector(7 downto 0);

        constant letters : sc_array := ( -- a-z
            x"1C", x"32", x"21", x"23", x"24", x"2B", x"34",
            x"33", x"43", x"3B", x"42", x"4B", x"3A", x"31",
            x"44", x"4D", x"15", x"2D", x"1B", x"2C", x"3C",
            x"2A", x"1D", x"22", x"35", x"1A"
        );

        constant numbers : sc_array := (
            x"45", -- 0
            x"16", -- 1
            x"1E", -- 2
            x"26", -- 3
            x"25", -- 4
            x"2E", -- 5
            x"36", -- 6
            x"3D", -- 7
            x"3E", -- 8
            x"46"  -- 9
        );

        procedure send_scancode(sc : std_logic_vector(7 downto 0)) is
            variable p : std_logic;
        begin
            p := --paridade
                sc(0) xor sc(1) xor sc(2) xor sc(3) xor
                sc(4) xor sc(5) xor sc(6) xor sc(7);

            data_ps2 <= '0';
            wait until rising_edge(clock_ps2);

            for i in 0 to 7 loop
                data_ps2 <= sc(i);
                wait until rising_edge(clock_ps2);
            end loop;

            if p = '0' then
                data_ps2 <= '1';
            else
                data_ps2 <= '0';
            end if;
            wait until rising_edge(clock_ps2);

            data_ps2 <= '1';
            wait until rising_edge(clock_ps2);
            wait until rising_edge(clock_ps2);
            wait until rising_edge(clock_ps2);
        end procedure;
    begin

        wait until reset_in = '0';
        wait until rising_edge(clock_ps2);
        wait until rising_edge(clock_ps2);

        for i in letters'range loop
            send_scancode(letters(i));
        end loop;

        for i in numbers'range loop
            send_scancode(numbers(i));
        end loop;

        wait;
    end process stim_all_proc;

end architecture Behavioral;
