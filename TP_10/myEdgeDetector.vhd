library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.numeric_std.all;

entity myEdgeDetector is
    Port ( clk : in std_logic;
           rst : in std_logic;
           d : in std_logic;
           ascendente : out std_logic;
           descendente : out std_logic);
end myEdgeDetector;

architecture Behavioral of myEdgeDetector is

signal aux : std_logic_vector(1 downto 0);

begin

detector: process(clk)--remolacha ?
begin
    if rising_edge (clk) then    
        if(rst = '1') then            
            aux <= "00";            
        else
            aux <= aux(0) & d;
        end if;
    end if;
end process;

ascendente <= aux(0) and (not aux(1));--01
descendente <= (not aux(0)) and aux(1);--10

end Behavioral;

