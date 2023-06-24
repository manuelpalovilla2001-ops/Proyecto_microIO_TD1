----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 20.09.2022 15:01:05
-- Design Name: 
-- Module Name: lfsr_G - Behavioral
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

entity lfsr_G is
generic(N:integer:=4);
    Port ( clk : in STD_LOGIC;
           rst : in STD_LOGIC;
           inits : in STD_LOGIC_VECTOR (N-1 downto 0);
           taps : in STD_LOGIC_VECTOR (N-1 downto 0);
           salida : out STD_LOGIC_VECTOR (N-1 downto 0));
end lfsr_G;

architecture Behavioral of lfsr_G is


signal Q : std_logic_vector(N-1 downto 0);
signal aux : std_logic_vector(N-1 downto 0);
signal y : std_logic_vector(N-1 downto 0);

begin

process(clk)
begin
    if rising_edge(clk) then
    
        if rst = '1' then
            Q <= inits;
        else
            Q(N-1 downto 1) <= Q(N-2 downto 0) xor y(N-2 downto 0);  
            Q(0) <= Q(N-1);
            
            
        end if;
    
    end if;

end process;

y <= taps and aux;
aux <= (others => Q(N-1));
salida <= Q;

end Behavioral;

