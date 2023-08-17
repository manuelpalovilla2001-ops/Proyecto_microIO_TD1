library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity myCntJohnson is
generic (N:integer :=4);
    Port ( clk : in std_logic;
           rst : in std_logic;
           ena : in std_logic;
           q : out std_logic_vector (N-1 downto 0));
end myCntJohnson;

architecture Behavioral of myCntJohnson is

signal aux: std_logic_vector (N-1 downto 0);

begin

process(clk)
begin
    if(rising_edge(clk)) then
        if(rst = '1') then
            aux <= (others=> '0');        
        elsif(ena = '1' and rst = '0') then                  
            aux <= aux(N-2 downto 0) & not(aux(N-1));            
        end if;            
    end if;
end process;

q <= aux;

end Behavioral;
