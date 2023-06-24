library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity comparadorMag is
generic(N:integer :=4);
    Port ( a : in std_logic_vector (N-1 downto 0);
           b : in std_logic_vector (N-1 downto 0);
           aMayorQueB : out STD_LOGIC;
           aMenorQueB : out STD_LOGIC;
           aIgualB : out STD_LOGIC);
end comparadorMag;

architecture Behavioral of comparadorMag is

signal cmp : std_logic_vector(2 downto 0);
signal a_s : std_logic_vector(N-1 downto 0);
signal b_s : std_logic_vector(N-1 downto 0);

begin

a_s <= a;
b_s <= b;


cmp <=  "010" when (unsigned(a_s) = unsigned(b_s))else--Por qué no usar directamente a y b ? Funciona con a y b
        "100" when (unsigned(a_s) > unsigned(b_s)) else--Por qué no usar 2 bits (00-01-10) ?
        "001";
   
aIgualB <= cmp(1);        
aMayorQueB <= cmp(2);
aMenorQueB <= cmp(0);

end Behavioral;
