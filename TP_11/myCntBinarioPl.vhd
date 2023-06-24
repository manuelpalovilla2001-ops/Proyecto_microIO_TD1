----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 05.09.2022 20:15:45
-- Design Name: 
-- Module Name: myCntBinarioPl - Behavioral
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

entity myCntBinarioPl is
    Generic(N: integer := 4); 
    Port ( clk : in STD_LOGIC;
           rst : in STD_LOGIC;
           ena : in STD_LOGIC;
           dl: in std_logic;
           d: in STD_LOGIC_VECTOR (N-1 downto 0);
           q : out STD_LOGIC_VECTOR (N-1 downto 0));
end myCntBinarioPl;

architecture Behavioral of myCntBinarioPl is

signal cnt: unsigned(N-1 downto 0);

begin

process(clk)
begin

    if(rising_edge(clk)) then
        if(rst = '1') then
       
            cnt <= (others => '0');
        elsif ena = '1'  then
        
             if dl = '0' then
                
                cnt <= cnt + 1;
             else
                
                cnt <= unsigned(d);
             
             end if;

        end if;
        
    end if;

end process;

q <= std_logic_vector(cnt);

end Behavioral;
