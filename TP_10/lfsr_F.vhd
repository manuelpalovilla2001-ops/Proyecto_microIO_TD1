library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use ieee.std_logic_misc.all;

entity lfsr_F is
generic (N:integer := 4);
    Port ( clk : in std_logic;
           rst : in std_logic;
           inits : in std_logic_vector(N-1 downto 0);--Las entradas paralelas al reset
           taps : in std_logic_vector(N-1 downto 0);
           salida : out std_logic_vector(N-1 downto 0));
end lfsr_F;

architecture Behavioral of lfsr_F is

signal Q : std_logic_vector(N-1 downto 0);
signal aux: std_logic_vector(N-1 downto 0);
signal y : std_logic;

begin

lsfr :process(clk)
begin
    if rising_edge(clk) then    
        if rst = '1' then     
            Q <= inits;             
        else                        
            Q <= Q(N-2 downto 0) & y;                       
        end if;
    end if;    
end process;
            
    aux <= taps and Q;-- los '1' en el taps indica quienes se retroalimentan, con un AND solo quedan aquellos que se retroalimentan       
    y <= xor_reduce(aux);--realica la operacion XOR con todos los bits de aux
    salida <= Q;

end Behavioral;

