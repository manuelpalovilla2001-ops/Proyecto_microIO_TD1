library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity conversorBinarioGray is
    Generic (N: integer := 8);
    Port ( entrada: in std_logic_vector (N-1 downto 0);
        salida : out std_logic_vector (N-1 downto 0);
        sel : in std_logic);

end conversorBinarioGray;

architecture Behavioral of conversorBinarioGray is

component grayBinario
    Generic (N: integer := 8);
    Port ( gray : in std_logic_vector (N-1 downto 0);
            binario : out std_logic_vector (N-1 downto 0));
end component;

component binarioGray
    Generic (N: integer := 8);
    Port ( binario : in std_logic_vector (N-1 downto 0);
            gray : out std_logic_vector (N-1 downto 0));
end component;
signal salida_graybin : std_logic_vector(N-1 downto 0);
signal salida_bingray : std_logic_vector(N-1 downto 0);

begin

instA: grayBinario 
generic map(N=>N)--Toma el N de arriba (Principal?)
Port map (gray=>entrada, binario=>salida_graybin);
instB: binarioGray 
generic map(N=>N)
Port map (binario=>entrada, gray=>salida_bingray);

with sel select
      salida <= salida_bingray when '1',
                salida_graybin when '0',
                (others=>'0') when others;

end Behavioral;
