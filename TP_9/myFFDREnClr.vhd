----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 25.08.2022 09:48:23
-- Design Name: 
-- Module Name: myFFDREnClr - Behavioral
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

entity myFFDREnaClr is
    Port ( clk : in STD_LOGIC;
           clr : in STD_LOGIC;
           rst : in STD_LOGIC;
           d : in STD_LOGIC;
           q : out STD_LOGIC;
           ena : in STD_LOGIC);
end myFFDREnaClr;

architecture Behavioral of myFFDREnaClr is

begin


process(clk,clr)
begin 

    if(clr = '1') then
        q <= '0';
    elsif(rising_edge (clk)) then
        if(rst = '1') then
         q <= '0';
         elsif(ena = '1') then
         q <= d;
         end if;
    end if;
    
end process;
    





end Behavioral;
