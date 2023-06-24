----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 18.06.2022 21:40:02
-- Design Name: 
-- Module Name: sat16a8 - Behavioral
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
use ieee.std_logic_misc.all;

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity sat16a8 is
    Port ( a : in STD_LOGIC_VECTOR (15 downto 0);
           b : out STD_LOGIC_VECTOR (7 downto 0));
end sat16a8;

architecture Behavioral of sat16a8 is

signal aux : STD_LOGIC_VECTOR(7 downto 0);
signal aux_ov,aux_or: std_logic;

begin


aux <= a(14 downto 7);

aux_ov <= and_reduce(aux);
aux_or <= or_reduce(aux);


b <= "10000000" when (aux_ov = '0' and a(15)= '1') else
    '1'& a(6 downto 0) when (aux_ov = '1' and a(15)= '1')else
     "01111111" when (aux_or = '1' and a(15)= '0')else
    '0'& a(6 downto 0);
    





end Behavioral;
