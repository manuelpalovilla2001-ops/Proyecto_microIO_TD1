library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.numeric_std.all;

entity myCntBiDir is
    Generic(N: integer := 4); 
    Port ( clk : in std_logic;
           rst : in std_logic;
           ena : in std_logic;
           dir : in std_logic;
           q : out std_logic_vector (N-1 downto 0));
end myCntBiDir;

architecture Behavioral of myCntBiDir is

signal cnt: unsigned(N-1 downto 0);

begin

process(clk)
begin

    if(rising_edge(clk)) then
        if(rst = '1') then      
            cnt <= (others => '0');
        elsif(ena = '1' and rst = '0') then
            if(dir = '1') then           
                cnt <= cnt + 1;               
            else            
                cnt <= cnt - 1;            
            end if;        
        end if;        
    end if;
end process;
q <= std_logic_vector(cnt);

end Behavioral;
