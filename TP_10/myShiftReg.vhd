----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 05.09.2022 19:02:11
-- Design Name: 
-- Module Name: myShiftReg - Behavioral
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

entity myShiftReg is
Generic(N: integer:=4);
    Port ( clk : in STD_LOGIC;
            rst: in STD_LOGIC;
            ena: in STD_LOGIC;
            si: in STD_LOGIC;
            so: out STD_LOGIC;
            po: out std_logic_vector (N-1 downto 0);
            pi: in std_logic_vector (N-1 downto 0);
            pl: in std_logic);
end myShiftReg;

architecture Behavioral of myShiftReg is


signal aux: std_logic_vector (N-1 downto 0);


begin


process(clk)
begin

    if(rising_edge (clk)) then
    
        if rst = '1' then
            
            aux <= (others=>'0');
            
        elsif ena = '1'  then
        
            if pl = '0' then
                aux <= aux(N-2 downto 0) & si;
            else
                aux <= pi;    
            end if;

        end if;
               
    end if;


end process;


po <= aux;
so <= aux(N-1);

end Behavioral;
