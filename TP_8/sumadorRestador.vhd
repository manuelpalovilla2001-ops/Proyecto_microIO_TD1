library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity sumadorRestador is
generic(N:integer:=4); 
    Port ( a : in std_logic_vector (N-1 downto 0);
           b : in std_logic_vector (N-1 downto 0);
           s_r : in std_logic;
           ov : out std_logic;                      
           resultado : out std_logic_vector (N-1 downto 0));
end sumadorRestador;

architecture Behavioral of sumadorRestador is

signal s : std_logic_vector(N-1 downto 0);
signal r : std_logic_vector(N-1 downto 0);
signal rOv_s, sOv_s : std_logic;

begin

s <= std_logic_vector (signed(b) + signed (a));
r <= std_logic_vector (signed(b) - signed (a));

resultado <=    s when (s_r = '1') else r;

rOv_s <= (not(r(N-1)) and not (a(N-1)) and b(N-1)) or (r(N-1) and a(N-1) and not (b(N-1)));
sOv_s <= (not(s(N-1)) and a(N-1) and b(N-1)) or (s(N-1) and not (a(N-1)) and not (b(N-1)));

ov <= sOv_s when (s_r = '1') else rOv_s;

end Behavioral;

--library IEEE;
--use IEEE.STD_LOGIC_1164.ALL;
--use IEEE.NUMERIC_STD.ALL;

--entity sumador is
--    generic (N : integer := 4);
--    port (  a : in std_logic_vector(N-1 downto 0);
--            b : in std_logic_vector(N-1 downto 0);
--            cin : in std_logic;
--            res : out std_logic_vector(N-1 downto 0);
--            cout : out std_logic);
--end sumador;

--architecture Behavioral of sumador is

-- signal res_s : std_logic_vector(N+1 downto 0);
-- signal a_s : unsigned(N+1 downto 0);
-- signal b_s : unsigned(N+1 downto 0);

--begin

--    a_s <= unsigned('0' & a & cin);
--    b_s <= unsigned('0' & b & cin);
--    res_s <= std_logic_vector(a_s + b_s);
--    res <= res_s (N downto 1);
--    cout <= res_s (N + 1);

--end Behavioral;
