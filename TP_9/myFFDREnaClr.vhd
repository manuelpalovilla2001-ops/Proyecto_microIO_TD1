library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity myFFDREnaClr is
    Port ( clk : in std_logic;
           clr : in std_logic;
           rst : in std_logic;
           d : in std_logic;
           q : out std_logic;
           ena : in std_logic);
end myFFDREnaClr;

architecture Behavioral of myFFDREnaClr is

begin

process(clk,clr)
begin 

    if(clr = '1') then--En la diapo se me indica que cuando clr = 1 la salida permanece en 0 (Valor predefinido)
        q <= '0';
    elsif(rising_edge (clk)) then
        if(rst = '1') then--lo pongo en 1 porque sino la simulacion no muestra nada util
         q <= '0';
         elsif(ena = '1') then
         q <= d;
         end if;
    end if;
end process;

end Behavioral;
