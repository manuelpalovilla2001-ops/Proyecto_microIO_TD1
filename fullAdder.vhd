library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity fullAdder is
  Port (a:in std_logic;
        b:in std_logic;
        r:in std_logic;
        op:in std_logic;
        ov:out std_logic);
end fullAdder;

architecture Behavioral of fullAdder is

begin

    process (op)
        begin
            if (op='0') then
                ov<= op or not(a and b) or not r;
            elsif (op='1') then
                ov<= ((op or r) and b) xor a;--falta este punto
            end if;
    end process;
    
end Behavioral;
