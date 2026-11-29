----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 03/28/2024 09:37:52 PM
-- Design Name: 
-- Module Name: Latch - Behavioral
-- Project Name: 
-- Target Devices: 
-- Tool Versions: 
-- Description: 
-- 
-- Dependencies: 
-- 
-- Revision:
-- Revision 0.01 - File Created
-- Additional Comments:
-- 
----------------------------------------------------------------------------------


library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity Latch is
    Port ( Set : in STD_LOGIC;
           Reset : in STD_LOGIC;
           Q : inout STD_LOGIC;
           Q_dash : inout STD_LOGIC);
end Latch;

architecture Behavioral of Latch is
component nor_gate is
    Port ( a : in STD_LOGIC;
           b : in STD_LOGIC;
           c : out STD_LOGIC);
end component;
begin
u1: nor_gate port map(Reset, Q_dash, Q);
u2: nor_gate port map(Set, Q, Q_dash);

end Behavioral;
