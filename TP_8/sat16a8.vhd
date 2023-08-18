library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use ieee.std_logic_misc.all;

entity sat16a8 is
    Port ( a : in std_logic_vector (15 downto 0);
           b : out std_logic_vector (7 downto 0));
end sat16a8;

architecture Behavioral of sat16a8 is

signal aux : std_logic_vector(7 downto 0);
signal aux_ov,aux_or: std_logic;

begin

aux <= a(14 downto 7);

aux_ov <= and_reduce(aux);--se utiliza para realizar una operación de "AND" (Y lógico) entre todos los elementos de una señal o vector, y devuelve un único bit como resultado.
aux_or <= or_reduce(aux);--se utiliza para realizar una operación de "OR" (O lógico) entre todos los elementos de una señal o vector, y devuelve un único bit como resultado.

          b <=  "10000000" when (aux_ov = '0' and a(15)= '1') else --SATURAR A 80 (HEXA)
                '1'& a(6 downto 0) when (aux_ov = '1' and a(15)= '1')else --COPIA BYTE BAJO
                "01111111" when (aux_or = '1' and a(15)= '0')else--SATURAR A 7F (HEXA)
                '0'& a(6 downto 0); --COPIA BYTE BAJO
                --Podría añadir algo que ponga todo en 0 en un caso diferente ?
    
end Behavioral;
