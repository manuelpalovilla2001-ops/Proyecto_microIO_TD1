----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 21.09.2022 12:10:54
-- Design Name: 
-- Module Name: detectorSecuencia - Behavioral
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

entity detectorSecuencia is
    Port ( clk : in STD_LOGIC;
           rst : in STD_LOGIC;
           d : in STD_LOGIC;
           salida : out STD_LOGIC);
end detectorSecuencia;

architecture Behavioral of detectorSecuencia is

signal S: std_logic_vector(3 downto 0);

begin

process(clk) 
begin

    if rising_edge (clk) then
    
        if rst = '1'then
        
            S <= (others => '0');
        else
        
            S <= S(2 downto 0) & d;
    
        end if;
        
        
        
        if S = "1010" then
        
            salida <= '1';
        else
            salida <= '0';        
        
        end if;
        
        
    end if;


end process;


end Behavioral;
