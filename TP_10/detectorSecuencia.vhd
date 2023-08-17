library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity detectorSecuencia is
    Port ( clk : in std_logic;
           rst : in std_logic;
           d : in std_logic;
           salida : out std_logic);
end detectorSecuencia;

architecture Behavioral of detectorSecuencia is

signal S: std_logic_vector(3 downto 0);

begin

process(clk) 
begin

    if rising_edge (clk) then    
        if rst = '1'then        
            S <= (others => '0');
        else        
            S <= S(2 downto 0) & d;    
        end if;                        
--        if S = "1010" then   --Quitar esta comparacion la pongo en un when-else     
--            salida <= '1';
--        else
--            salida <= '0';                
--        end if;                
    end if;
    
--    case S is
--    when "1010" => salida <= '1';
--    when others => salida <= '0';
--    end case;
	
end process;

salida<= '1' when S="1010" else '0';

end Behavioral;
