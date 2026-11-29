-- Test Bench for Latch

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity Latch_TB is
end Latch_TB;

architecture Behavioral of Latch_TB is

    -- Component declaration for the Latch
    component Latch
        Port (
            Set : in STD_LOGIC;
            Reset : in STD_LOGIC;
            Q : inout STD_LOGIC;
            Q_dash : inout STD_LOGIC
        );
    end component;

    -- Signals for test bench
    signal Set_tb : STD_LOGIC := '0';
    signal Reset_tb : STD_LOGIC := '0';
    signal Q_tb : STD_LOGIC := '0';
    signal Q_dash_tb : STD_LOGIC := '1'; -- Initial value

begin

    -- Instantiate the Latch
    UUT: Latch port map (Set_tb, Reset_tb, Q_tb, Q_dash_tb);

    -- Clock process

    -- Stimulus process
    stimulus_process: process
    begin
        wait for 5 ns; -- Wait for initializations
        -- Apply test cases
        Set_tb <= '0';
        Reset_tb <= '0';
        wait for 20 ns;

        Set_tb <= '1';
        wait for 20 ns;

        Reset_tb <= '1';
        wait for 20 ns;

        Set_tb <= '0';
        wait for 20 ns;

        Reset_tb <= '0';
        wait for 20 ns;

        Set_tb <= '1';
        wait for 20 ns;

        Reset_tb <= '1';
        wait for 20 ns;

        Set_tb <= '0';
        wait for 20 ns;

        Reset_tb <= '0';
        
    end process;

end Behavioral;
