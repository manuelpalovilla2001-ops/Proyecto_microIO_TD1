library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity coder8a3 is
  Port (w: in std_logic_vector (7 downto 0);
        y: out std_logic_vector (2 downto 0));
end coder8a3;

architecture Behavioral of coder8a3 is

begin
    process(w)
    begin
        if w(7) = '1' then
            y <= "111";
        elsif w(6) = '1' then
            y <= "110";
        elsif w(5) = '1' then
            y <= "101";
        elsif w(4) = '1' then
            y <= "100";
        elsif w(3) = '1' then
            y <= "011";
        elsif w(2) = '1' then
            y <= "010";
        elsif w(1) = '1' then
            y <= "001";
        elsif w(0) = '1' then
            y <= "000";
        else
            y <= "000";
        end if;
    end process;
    

end Behavioral;
