----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 20.09.2022 12:48:08
-- Design Name: 
-- Module Name: myCnt - Behavioral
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
use ieee.math_real.all;
use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity myCnt is
Generic(M:integer:=100);
    Port ( clk : in STD_LOGIC;
           rst : in STD_LOGIC;
           ena : in STD_LOGIC;
           salidaM_2 : out STD_LOGIC;
           salidaM : out STD_LOGIC);
end myCnt;

architecture Behavioral of myCnt is

constant N : integer := integer(ceil(log2(real(M))));
constant M_2 : unsigned (N-1 downto 0):= to_unsigned(M-1,N)/2;

signal contador_M: unsigned(N-1 downto 0);

begin


contador : process(clk)
begin 
    if rising_edge(clk) then
        if rst='1' then
             salidaM_2 <= '0';
             salidaM <= '0';
             contador_M<=to_unsigned(1,N);
        elsif ena ='1' then 
            contador_M <= contador_M + 1;
            
            if contador_M = M_2 then
                salidaM_2 <= '1';
            else
                salidaM_2 <= '0';
            end if;    
               
            if contador_M = M then
            
                salidaM <= '1';
                salidaM_2 <= '1';
                contador_M <= to_unsigned(1,N);
            else    
                salidaM <= '0';
            end if;
        end if;
    end if;
end process;




end Behavioral;
