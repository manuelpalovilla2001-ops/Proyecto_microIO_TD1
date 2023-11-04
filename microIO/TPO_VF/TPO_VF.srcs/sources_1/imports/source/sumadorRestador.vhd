library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;
--Cuando use un seleccionador para la operación no anduvo
--FUNCAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA
entity sumadorRestador is
    generic (DATA_BITS: integer := 16);
    Port (a: in STD_LOGIC_VECTOR(DATA_BITS-1 downto 0);
          b: in STD_LOGIC_VECTOR(DATA_BITS-1 downto 0);
          sat: in STD_LOGIC;
          cbin: in STD_LOGIC;
          ov_r: out STD_LOGIC;
          ov_s: out STD_LOGIC;
          res: out STD_LOGIC_VECTOR(DATA_BITS-1 downto 0);
          sum: out STD_LOGIC_VECTOR(DATA_BITS-1 downto 0);
          cout: out STD_LOGIC;
          bout: out STD_LOGIC);
end sumadorRestador;

architecture Behavioral of sumadorRestador is

 signal a_s : unsigned(DATA_BITS downto 0);
 signal b_s : unsigned(DATA_BITS downto 0);
 signal cbin_s: unsigned(0 downto 0);
 --------------------------------
 signal ov_r_q: STD_LOGIC := '0';--Agrego '0'
 constant ov_r_q_superior: STD_LOGIC := '1';
 constant ov_r_q_inferior: STD_LOGIC := '1';
--------------------------------
 signal ov_s_q: STD_LOGIC := '0';-- agrego '0'
 constant ov_s_q_superior: STD_LOGIC := '1';
 constant ov_s_q_inferior: STD_LOGIC := '1';
 --------------------------------
 signal res_s : std_logic_vector(DATA_BITS downto 0);
 signal sum_s : std_logic_vector(DATA_BITS downto 0);
 signal signoA:std_logic;
 signal signoB:std_logic;
 signal signoR:std_logic;
 signal signoS:std_logic;
 
begin

a_s <= unsigned('0'&a);
b_s <= unsigned('0'&b);

cbin_s <= to_unsigned(1,1) when cbin='1' else
          to_unsigned(0,1);--Conversión de tipos ?

sum_s <= std_logic_vector(a_s + b_s + cbin_s); --16 a 0
res_s <= std_logic_vector(a_s - b_s + cbin_s); --16 a 0


cout <= sum_s (DATA_BITS);
bout <= res_s (DATA_BITS);

signoA<=a(DATA_BITS-1);
signoB<=b(DATA_BITS-1);

signoR<=res_s(DATA_BITS-1);
signoS<=sum_s(DATA_BITS-1);

ov_r<= ov_r_q;
ov_s<= ov_s_q;

ov_s_q <=   ov_s_q_superior when signoA='1' and signoB='1' and signoS='0' else
            ov_s_q_inferior when signoA='0' and signoB='0' and signoS='1' else
            '0';
            
ov_r_q <=   ov_r_q_superior when signoA='1' and signoB='0' and signoR='0' else
            ov_r_q_inferior when signoA='0' and signoB='1' and signoR='1' else
            '0';           

sum <=  sum_s(DATA_BITS-1 downto 0) when sat = '0' or ov_s_q = '0' else --Condicione de forma erronea que el resultado sea sum_s cuando ov_s_q = '0', 
        ('0' , others => '1') when sum_s(15) = '1' and ov_s_q = ov_s_q_superior and sat = '1' else--pero no tuve en cuenta que quien define la saturacion es sat
        ('1' , others => '0') when sum_s(15) = '0' and ov_s_q = ov_s_q_inferior and sat = '1' else--agregando la condicion de que no saturo mientras sat = '0' ahora cumple correctamente
        (others => '0');
      
res <=  res_s (DATA_BITS-1 downto 0) when sat = '0' or ov_r_q = '0' else --(ov_r_q = '0')
        ('0' , others => '1') when res_s(15) = '1' and ov_r_q = ov_r_q_superior and sat = '1' else
        ('1' , others => '0') when res_s(15) = '0' and ov_r_q = ov_r_q_inferior and sat = '1'else
        (others => '0');
    
end Behavioral;