library IEEE;
use IEEE.STD_LOGIC_1164.ALL;


entity bcd_7segment is
    Port ( bcd : in STD_LOGIC_VECTOR (3 downto 0);
           dout : out STD_LOGIC_VECTOR (7 downto 0));
end bcd_7segment;

architecture Behavioral of bcd_7segment is

begin

with bcd select
dout <= "11111100" when "0000",
        "01100000" when "0001",
        "11011010" when "0010",
        "11110010" when "0011",
        "01100110" when "0100",
        "10110110" when "0101",
        "10111110" when "0110",
        "11100000" when "0111",
        "11111110" when "1000",
        "11110110" when "1001",
        "00000000" when others;
        

end Behavioral;
