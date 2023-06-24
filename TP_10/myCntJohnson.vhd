----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 05.09.2022 19:32:26
-- Design Name: 
-- Module Name: myCntJohnson - Behavioral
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

entity myCntJohnson is
generic (N:integer :=4);
    Port ( clk : in STD_LOGIC;
           rst : in STD_LOGIC;
           ena : in STD_LOGIC;
           q : out std_logic_vector (N-1 downto 0));
end myCntJohnson;

architecture Behavioral of myCntJohnson is


signal aux: std_logic_vector (N-1 downto 0);

begin


process(clk)
begin
    if(rising_edge(clk)) then
        if(rst = '1') then
            aux <= (others=> '0');
            
        elsif(ena = '1' and rst = '0') then
                    
            aux <= aux(N-2 downto 0) & not(aux(N-1));
            
        end if;
    
    
    
    end if;

end process;

q <= aux;

end Behavioral;
