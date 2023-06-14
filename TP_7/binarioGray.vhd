library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity binarioGray is
generic (N: integer:=4);
  Port (binario :in std_logic_vector (N-1 downto 0);
        gray :out std_logic_vector (N-1 downto 0));
end binarioGray;

architecture Behavioral of binarioGray is
    signal aux_2 : std_logic_vector (N-1 downto 0);
begin
    process (binario)
    begin
        aux_2 <= binario;
        Zapallo: for i in N-2 downto 0 generate
        begin
            aux_2(i)<=aux_2(i+1) xor binario (i);
        end generate;
        
        gray <= aux_2;
        
    end process;

end Behavioral;
