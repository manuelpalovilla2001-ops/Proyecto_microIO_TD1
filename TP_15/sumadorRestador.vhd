library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity sumadorRestador is
generic(N:integer:=4); 
    Port ( a : in std_logic_vector (N-1 downto 0);--Sumando
           b : in std_logic_vector (N-1 downto 0);--Sumando
           s_r : in std_logic;--"Seleccionador"
           cin : in std_logic;
           cout : out std_logic;
           ov : out std_logic;--Indicador de Overflow                      
           resultado : out std_logic_vector (N-1 downto 0));
end sumadorRestador;

architecture Behavioral of sumadorRestador is

signal s : std_logic_vector(N-1 downto 0);
signal r : std_logic_vector(N-1 downto 0);
signal rOv_s, sOv_s : std_logic;

signal a_s : unsigned(N+1 downto 0);
signal b_s : unsigned(N+1 downto 0);    
signal res_CIO : std_logic_vector(N+1 downto 0);--Guardo el resultado de la suma/resta con cin y cout

signal res_S: std_logic_vector(N-1 downto 0);--Resultado sin los carry


begin
--  SUMA CON CARRY  --
b_s <=  unsigned('0' & b & cin) when (s_r = '1') else 
        unsigned('0' & b & not(cin));
                
a_s <=  unsigned('0' & a & cin) when (s_r = '1') else 
        unsigned('0' & a & cin);            

res_CIO <=    std_logic_vector(b_s + a_s) when (s_r = '1') else 
              std_logic_vector(b_s - a_s);

cout <= res_CIO (N + 1); 
res_S <= res_CIO (N downto 1);

--  OVERFLOW  --
--s <= std_logic_vector (signed(b) + signed (a));
--r <= std_logic_vector (signed(b) - signed (a));

sOv_s <= (not(res_S(N-1)) and a(N-1) and b(N-1)) or (res_S(N-1) and not (a(N-1)) and not (b(N-1)));
rOv_s <= (not(res_S(N-1)) and not (a(N-1)) and b(N-1)) or (res_S(N-1) and a(N-1) and not (b(N-1)));

ov <=   sOv_s when (s_r = '1') else 
        rOv_s;

-- Resultado Final --

resultado <= res_S;
        
end Behavioral;