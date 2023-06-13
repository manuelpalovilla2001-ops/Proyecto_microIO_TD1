library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity myAnd4 is
    Port (  a: in std_logic_vector (3 downto 0);
            y: out std_logic);
end myAnd4;

architecture Behavioral of myAnd4 is

begin
    
    y <= a(0) and a(1) and a(2) and a(3);

end Behavioral;
