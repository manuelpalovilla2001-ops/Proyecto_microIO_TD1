library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity generadorSecuencia is
    Port ( clk : in std_logic;
            rst : in std_logic;
            gen : in std_logic;
            salida : out std_logic);
end generadorSecuencia;

architecture Behavioral of generadorSecuencia is

signal S : std_logic_vector(3 downto 0);

begin

process (clk)
begin
    if rising_edge (clk) then
        if rst = '1'then        
            S <= (others => '0');
        end if;
        if gen = '1' then
            S <= "0101";--Empiezo en 0 para dar la ilusión de que empiezo una vez termine gen = 1
        else
            S <= S(2 downto 0) & '0';                                        
        end if;                                    
    end if;          
end process;

salida<= S(3);

end Behavioral;