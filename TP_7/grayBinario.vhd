library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity grayBinario is
  Generic (N: integer := 4);
    Port ( gray : in std_logic_vector (N-1 downto 0);
            binario : out std_logic_vector (N-1 downto 0));
end grayBinario;

architecture Behavioral of grayBinario is
signal aux_s : std_logic_vector(N-1 downto 0);

begin

aux_s(N-1)<=gray(N-1);

Zanahoria: for i in 0 to N - 2 generate
begin
aux_s(i) <= aux_s(i+1) xor gray(i);
end generate;

binario<=aux_s;

end Behavioral;
