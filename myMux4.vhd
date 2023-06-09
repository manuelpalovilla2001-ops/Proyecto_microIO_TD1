library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity myMux4 is
  Port (a: in std_logic_vector (3 downto 0);
        c: in std_logic_vector (1 downto 0);
        y: out std_logic);
end myMux4;

architecture Behavioral of myMux4 is

begin

    with c select
      y <= a(0) when "00",
           a(1) when "01",
           a(2) when "10",
           a(3) when others;--No funciona si uso "11" si o si finalizar con others

end Behavioral;
