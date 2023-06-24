----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 05.09.2022 19:58:14
-- Design Name: 
-- Module Name: myCntBinarioSimple - Behavioral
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
use IEEE.numeric_std.all;

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity myCntBinarioSimple is
    Generic(N: integer := 4); 
    Port ( clk : in STD_LOGIC;
           rst : in STD_LOGIC;
           ena : in STD_LOGIC;
           q : out STD_LOGIC_VECTOR (N-1 downto 0));
end myCntBinarioSimple;

architecture Behavioral of myCntBinarioSimple is

signal cnt: unsigned(N-1 downto 0);

begin

process(clk)
begin

    if(rising_edge(clk)) then
        if(rst = '1') then
       
            cnt <= (others => '0');
        elsif(ena = '1' and rst = '0') then
        
             cnt <= cnt + 1;
        
        end if;
        
    end if;

end process;

q <= std_logic_vector(cnt);

end Behavioral;
