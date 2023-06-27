library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity paridadGen is
    Generic (N: integer := 4);
    Port (a : in std_logic_vector (N - 1 downto 0);
          sel : in std_logic;
          p : out std_logic);
end paridadGen;

architecture Behavioral of paridadGen is
signal a_s : std_logic_vector(N-1 downto 0);
begin

a_s(0)<=a(0);
lechuga: for i in 1 to N-1  generate
begin
    a_s(i)<=a(i) xor a_s(i-1);
end generate;

p<=a_s(n-1) xor sel;

end Behavioral;
