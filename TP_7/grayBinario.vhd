library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity grayBinario is
generic (N: integer:=4);
  Port (gray :in std_logic_vector (N-1 downto 0);
        binario :out std_logic_vector (N-1 downto 0));
end grayBinario;

architecture Behavioral of grayBinario is
    signal aux : std_logic_vector (N-1 downto 0);
    signal binario : std_logic_vector (N - 1 downto 0);
begin
    process (gray)
    begin
        aux <= binario;-- con esto coloco el todos los valores de gray en aux
        for i in N-2 downto 0 loop
            aux(i) <= aux(i+1) xor gray(i);
        end loop;
        
        binario <= aux;
        
    end process;

end Behavioral;
