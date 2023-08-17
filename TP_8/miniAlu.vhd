library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity miniAlu is
    generic (DATA_BITS: integer := 16);
    port (  a: in std_logic_vector (DATA_BITS-1 downto 0);
            b: in std_logic_vector (DATA_BITS-1 downto 0);
            carryIn : in std_logic;
            carryOut : out std_logic;
            res: out std_logic_vector (DATA_BITS-1 downto 0);
            sat: in std_logic;
            code: in std_logic_vector (3 downto 0);
            zero : out std_logic;
            overflow : out std_logic;
            negative : out std_logic);
end miniAlu;

architecture Behavioral of miniAlu is

    component sumadorRestador is
    generic(N:integer:=4); 
    Port ( a : in std_logic_vector (N-1 downto 0);
           b : in std_logic_vector (N-1 downto 0);
           s_r : in std_logic;
           ov : out std_logic;
           
           cin : in std_logic;
           cout : out std_logic;
           
           resultado : out std_logic_vector (N-1 downto 0));
    end component;
    
signal res_S: std_logic_vector (DATA_BITS-1 downto 0);--Resultado de la suma con carry in y carry out, pero puedo hacerlo todo en 1 ?
signal res_SR: std_logic_vector (DATA_BITS-1 downto 0);
signal ov_S: std_logic;
constant cero: std_logic_vector (DATA_BITS-1 downto 0) := (others => '0');-- Me ahorro el escribir 16 ceros

begin

sumadorRestador_I: sumadorRestador
    Generic map (N=>DATA_BITS)
    Port map (  a => a,
                b => b,
                s_r => code(0),
                ov => ov_S,
                
                cin => carryIn,
                cout=>carryOut,
                
                resultado => res_SR);
                
    with (code) select
        res_S <= a and b when "0000",
                a or b when "0001",
                a xor b when "0010",
                res_SR when "0011", --code(0)= 1 suma sino resta
                res_SR when "0100",
                cero when others;
          
    overflow <= ov_s when (code(0) = '1') else '0';
    res <= res_S;
    negative <= res_S(DATA_BITS-1) when (res_S(DATA_BITS-1) = '1') else '0';    
    
    res <=  "011111111111111" when (ov_s = '1' and res_S(DATA_BITS-1) = '0' and sat = '1') else
            "100000000000000" when (ov_s = '1' and res_S(DATA_BITS-1) = '1' and sat = '1');
    --overflow = 1 saturo
    --Revisar bit de signo del resultado, si es positivo saturo a -; si es - saturo a +
    zero <= '1' when (res_S = cero) else '0';                   

end Behavioral;