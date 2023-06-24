library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.numeric_std .all;

entity comparadorCa2 is
Generic(N:integer :=4);
    Port ( a : in std_logic_vector (N-1 downto 0);
           b : in std_logic_vector (N-1 downto 0);
           aMayorQueB : out std_logic;
           aMenorQueB : out std_logic;
           aIgualB : out std_logic);
end comparadorCa2;

architecture Behavioral of comparadorCa2 is

signal cmpCa2 : std_logic_vector(2 downto 0);
signal a_s : std_logic_vector(N-1 downto 0);
signal b_s : std_logic_vector(N-1 downto 0);

begin

a_s <= a;
b_s <= b;

cmpCa2 <=   "010" when (signed(a_s) = signed(b_s))else-- 8 CA2 -> 1000
            "100" when (signed(a_s) > signed(b_s)) else-- 1 CA2 -> 1111
            "001";
        
aIgualB <= cmpCa2(1);        
aMayorQueB <= cmpCa2(2);
aMenorQueB <= cmpCa2(0);


end Behavioral;