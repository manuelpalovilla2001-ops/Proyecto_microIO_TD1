----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 05.09.2022 21:03:53
-- Design Name: 
-- Module Name: myEdgeDetector - Behavioral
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

entity myEdgeDetector is
    Port ( clk : in STD_LOGIC;
           rst : in STD_LOGIC;
           d : in STD_LOGIC;
           ascendente : out STD_LOGIC;
           descendente : out STD_LOGIC);
end myEdgeDetector;

architecture Behavioral of myEdgeDetector is


signal aux : std_logic_vector(1 downto 0);
signal ciclo: std_logic:= '0';

signal ascendente1 :std_logic;
begin

detector: process(clk)
begin

    if rising_edge (clk) then
    
        if(rst = '1') then
            
            aux <= "00";
            
        else
            aux <= aux(0) & d;
        end if;
    end if;
end process;

ascendente <= aux(0) and (not aux(1));
descendente <= (not aux(0)) and aux(1);



end Behavioral;

