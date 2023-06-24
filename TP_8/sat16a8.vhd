library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use ieee.std_logic_misc.all;

entity sat16a8 is
    Port ( entrada : in std_logic_vector (15 downto 0);
           salida : out std_logic_vector (7 downto 0));
end sat16a8;

architecture Behavioral of sat16a8 is

signal aux : std_logic_vector(7 downto 0);
signal aux_ov,aux_or: std_logic;

begin

aux <= entrada(14 downto 7);

aux_ov <= and_reduce(aux);
aux_or <= or_reduce(aux);

salida <=   "10000000" when (aux_ov = '0' and entrada(15)= '1') else
            '1'& entrada(6 downto 0) when (aux_ov = '1' and entrada(15)= '1')else
            "01111111" when (aux_or = '1' and entrada(15)= '0')else
            '0'& entrada(6 downto 0);
    
end Behavioral;
