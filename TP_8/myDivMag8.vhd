library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity myDivMag8 is
    Port ( entrada : in std_logic_vector (7 downto 0);
           div : in std_logic_vector (1 downto 0);
           salida : out std_logic_vector (7 downto 0));
end myDivMag8;

architecture Behavioral of myDivMag8 is

begin

with div select 
    salida <= entrada when "00",
              '0' & entrada(7 downto 1) when "01",
              '0' & '0' & entrada(7 downto 2) when "10",
              '0' & '0' & '0' & entrada(7 downto 3) when others;
              
end Behavioral;