library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity myAnd2 is
    Port ( A : in STD_LOGIC;
           B : in STD_LOGIC;
           Y : out STD_LOGIC);
end myAnd2;

architecture Behavioral of myAnd2 is

begin

    Y <= A and B;

end Behavioral;
