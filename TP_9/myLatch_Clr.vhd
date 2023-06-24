----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 25.08.2022 08:53:12
-- Design Name: 
-- Module Name: myLatch_Clr - Behavioral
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

entity myLatchD_Clr is
    Port ( ena : in STD_LOGIC;
           clr : in STD_LOGIC;
           d : in STD_LOGIC;
           q : out STD_LOGIC);
end myLatchD_Clr;

architecture Behavioral of myLatchD_Clr is

begin


process(ena,d,clr)
begin 
        if(clr = '1') then 
            q <= '0';
        elsif(ena = '1') then
            q <= d;
        end if;
end process;



end Behavioral;
