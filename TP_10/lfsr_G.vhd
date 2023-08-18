library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use ieee.std_logic_misc.all;

entity lfsr_G is
generic(N:integer:=4);
    Port ( clk : in std_logic;
           rst : in std_logic;
           inits : in std_logic_vector (N-1 downto 0);
           taps : in std_logic_vector (N-1 downto 0);
           salida : out std_logic_vector (N-1 downto 0));
end lfsr_G;

architecture Behavioral of lfsr_G is

signal Q : std_logic_vector(N-1 downto 0);
signal aux : std_logic_vector(N-1 downto 0);
signal Q_cero : std_logic_vector(N-1 downto 0);

begin
--inits => "1111",
--taps => "0010",
process(clk)
begin
    if rising_edge(clk) then    
        if rst = '1' then
            Q <= inits;
        else
            Q(N-2 downto 0) <= Q(N-1 downto 1) xor aux(N-2 downto 0);  
            Q(N-1) <= aux(N-1) xor '0';                        
        end if;    
    end if;
end process;
    Q_cero <= (others => Q(0));    
    aux <= taps and Q_cero;-- los '1' en el taps indica quienes se retroalimentan, con un AND solo quedan aquellos que se retroalimentan
    salida <= Q;
    
end Behavioral;

