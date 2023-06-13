library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity deco3a8Ena is
  Port (w: in std_logic_vector (2 downto 0);
        e: in std_logic;
        y: out std_logic_vector (7 downto 0));
end deco3a8Ena;

architecture Behavioral of deco3a8Ena is

begin

  process (e, w) --Necesario para usar el if, Por qué?
    begin
        if (e = '1') then
            y(0) <= not w(2) and not w(1) and not w(0);
            y(1) <= not w(2) and not w(1) and w(0);
            y(2) <= not w(2) and w(1) and not w(0);
            y(3) <= not w(2) and w(1) and w(0);
            y(4) <= w(2) and not w(1) and not w(0);
            y(5) <= w(2) and not w(1) and w(0);
            y(6) <= w(2) and w(1) and not w(0);
            y(7) <= w(2) and w(1) and w(0);
        elsif (e = '0') then
            y <="00000000";--Se toma literal la cantidad de bits
        end if;
  end process;

end Behavioral;
