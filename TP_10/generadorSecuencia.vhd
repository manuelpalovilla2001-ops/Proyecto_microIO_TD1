library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity generadorSecuencia is
    Port ( clk : in std_logic;
           rst : in std_logic;
           gen : in std_logic;
           salida : out std_logic);
end generadorSecuencia;

architecture Behavioral of generadorSecuencia is

signal unpulso: std_logic_vector (1 downto 0);
signal detector : std_logic;
signal ena: std_logic;
signal secuencia: std_logic_vector (3 downto 0);
signal paso: std_logic_vector (3 downto 0);

component myShiftReg
    Generic(N: integer:=4);
    Port ( clk : in STD_LOGIC;
            rst: in STD_LOGIC;
            ena: in STD_LOGIC;
            si: in STD_LOGIC;
            so: out STD_LOGIC;
            po: out std_logic_vector (N-1 downto 0);
            pi: in std_logic_vector (N-1 downto 0);
            pl: in std_logic);
end component;


begin

flanco:process (clk)
begin
    if rising_edge (clk) then
        
        if rst = '1' then
        
            unpulso <= (others=>'0');
        else
            unpulso <= unpulso(0) & gen;
        end if;
    
    end if;

end process;

detector <= unpulso(0) and not(unpulso(1));

instA: myShiftReg Port map(clk => clk, rst => rst,ena => ena,si=> '0',pi=>secuencia,pl=>detector,po => paso);


process (clk)
begin
    if rising_edge (clk)then
    
        if rst = '1' then
            secuencia <= "1010";

             ena <= '1';

       end if;

    end if;

end process;


salida <= paso(3);


end Behavioral;
