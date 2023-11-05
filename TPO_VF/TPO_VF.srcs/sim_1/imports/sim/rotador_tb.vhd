library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity rotador_tb is
--  Port ( );
end rotador_tb;

architecture Behavioral of rotador_tb is

component rotador is
    Port(entrada : in std_logic_vector(17-1 downto 0);
         desplazamiento: in std_logic_vector(16-1 downto 0);
         salida: out std_logic_vector(17-1 downto 0));        
end component;

signal entrada   : std_logic_vector(17-1 downto 0);
signal desplazamiento : std_logic_vector(16-1 downto 0);
signal salida : std_logic_vector(17-1 downto 0);

begin
    uut: rotador port map   (
        entrada => entrada,
        desplazamiento => desplazamiento,
        salida =>salida
                            );

stim_proc: process
begin
    
    entrada <= "00000000000000001"; wait for 100 ns;
    desplazamiento <= x"0000"; wait for 100 ns;    
    desplazamiento <= x"0001"; wait for 100 ns;
    desplazamiento <= x"0002"; wait for 100 ns;    
    desplazamiento <= x"0003"; wait for 100 ns;    
    desplazamiento <= x"0004"; wait for 100 ns;    
    desplazamiento <= x"0005"; wait for 100 ns;    
    desplazamiento <= x"0006"; wait for 100 ns;    
    desplazamiento <= x"0007"; wait for 100 ns;    
    desplazamiento <= x"0008"; wait for 100 ns;
    desplazamiento <= x"0009"; wait for 100 ns;    
    desplazamiento <= x"000A"; wait for 100 ns;    
    desplazamiento <= x"000B"; wait for 100 ns;    
    desplazamiento <= x"000C"; wait for 100 ns;    
    desplazamiento <= x"000D"; wait for 100 ns;
    desplazamiento <= x"000E"; wait for 100 ns;    
    desplazamiento <= x"000F"; wait for 100 ns;    
    
    entrada <= "00000100001000001"; wait for 100 ns;
    desplazamiento <= x"FFFF"; wait for 100 ns;    
    desplazamiento <= x"FFFE"; wait for 100 ns;
    desplazamiento <= x"FFFD"; wait for 100 ns;    
    desplazamiento <= x"FFFC"; wait for 100 ns;    
    desplazamiento <= x"FFFB"; wait for 100 ns;    
    desplazamiento <= x"FFFA"; wait for 100 ns;    
    desplazamiento <= x"FFF9"; wait for 100 ns;    
    desplazamiento <= x"FFF8"; wait for 100 ns;    
    desplazamiento <= x"FFF7"; wait for 100 ns;
    desplazamiento <= x"FFF6"; wait for 100 ns;    
    desplazamiento <= x"FFF5"; wait for 100 ns;    
    desplazamiento <= x"FFF4"; wait for 100 ns;    
    desplazamiento <= x"FFF3"; wait for 100 ns;    
    desplazamiento <= x"FFF2"; wait for 100 ns;
    desplazamiento <= x"FFF1"; wait for 100 ns;    
    desplazamiento <= x"FFF0"; wait for 100 ns; 
    wait;
end process;

end Behavioral;
