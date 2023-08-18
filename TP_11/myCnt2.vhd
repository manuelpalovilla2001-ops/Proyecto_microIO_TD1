library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.numeric_std.all;

entity myCnt2 is
Generic(N: integer := 4);
    Port ( clk : in std_logic;
           rst : in std_logic;
           ena : in std_logic;
           p : in std_logic_vector (N-1 downto 0);
           salida : out std_logic);
end myCnt2;


architecture Behavioral of myCnt2 is

signal cnt: unsigned(N-1 downto 0);

begin

process(clk)
begin

    if(rising_edge(clk)) then
        if(rst = '1') then       
            cnt <= (others => '0');            
        elsif(ena = '1' and rst = '0') then              
              cnt <= cnt + 1;
                if(cnt = unsigned(p)) then            
                    salida <= '1';
                    cnt <= (others => '0');
                else            
                    salida <= '0';  
                end if;
        end if;                
    end if;

end process;

end Behavioral;
