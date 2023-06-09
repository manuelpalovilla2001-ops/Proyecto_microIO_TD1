library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity fa is
  Port (a, b, ci:in std_logic;
        s, co:out std_logic);
end fa;

architecture Behavioral of fa is

begin

    s <= a xor b xor ci;
    co <= (A and B) or (B and CI) or (A and CI);


end Behavioral;
