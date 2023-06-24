----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 20.09.2022 13:44:13
-- Design Name: 
-- Module Name: lfsr_F - Behavioral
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

entity lfsr_F is
generic (N:integer := 4);
    Port ( clk : in STD_LOGIC;
           rst : in STD_LOGIC;
           inits : in std_logic_vector(N-1 downto 0);
           taps : in std_logic_vector(N-1 downto 0);
           salida : out std_logic_vector(N-1 downto 0));
end lfsr_F;

architecture Behavioral of lfsr_F is

signal Q : std_logic_vector(N-1 downto 0);
signal aux: std_logic_vector(N-1 downto 0);
signal y : std_logic;
begin

lsfr :process(clk)
begin

    if rising_edge(clk) then
    
        if rst = '1' then
     
            Q <= inits; 
            
        else
            

            
            Q <= Q(N-2 downto 0) & y;
                       
        end if;
    end if;
    
end process;

            
 aux <= taps and Q;
            
 y <= xor_reduce(aux);



   salida <= Q;
end Behavioral;

