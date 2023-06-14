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
            if (op='0') then--Overflow en suma y resta solo que dependiendo de op se elige la operacion
                ov<= (not(r) and b and a) or (r and not(b) and not(a));
            elsif (op='1') then
                ov<= (not(r) and b and not(a)) or (r and not(b) and a);
            end if;
    end process;
    
end Behavioral;
