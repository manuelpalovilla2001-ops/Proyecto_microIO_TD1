library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity coder8a3EG is
  Port (w:in std_logic_vector (7 downto 0);
        e:in std_logic;
        gs:out std_logic;
        y:out std_logic_vector (2 downto 0));
end coder8a3EG;

architecture Behavioral of coder8a3EG is
signal y_s:std_logic_vector (2 downto 0);--Preguntar para qué sirve el signal.
begin

    y<=y_s when(e='1')else"000";
    y_s<="000" when (w="00000001") else
         "001" when (w="00000010") else
         "010" when (w="00000100") else
         "011" when (w="00001000") else
         "100" when (w="00010000") else
         "101" when (w="00100000") else
         "110" when (w="01000000") else
         "111" when (w="10000000") else
         "000";
    gs<='0' when (e='0' or (e='1' and w="00000000")) else '1';
end Behavioral;
