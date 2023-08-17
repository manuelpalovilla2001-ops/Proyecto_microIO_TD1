library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.numeric_std.all;

entity myCntBinarioPl is
    Generic(N: integer := 4); 
    Port ( clk : in std_logic;
           rst : in std_logic;
           ena : in std_logic;
           dl: in std_logic;
           d: in std_logic_vector (N-1 downto 0);
           q : out std_logic_vector (N-1 downto 0));
end myCntBinarioPl;

architecture Behavioral of myCntBinarioPl is

signal cnt: unsigned(N-1 downto 0);

begin

process(clk)
begin

    if(rising_edge(clk)) then
        if(rst = '1') then
            cnt <= (others => '0');
        elsif ena = '1'  then
            if dl = '0' then
                cnt <= cnt + 1;
             else
                cnt <= unsigned(d);             
             end if;
        end if;        
    end if;
end process;

q <= std_logic_vector(cnt);

end Behavioral;
