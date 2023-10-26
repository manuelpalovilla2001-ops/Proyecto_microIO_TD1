----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 18.06.2022 20:39:10
-- Design Name: 
-- Module Name: sumadorRestador - Behavioral
-- Project Name: 
-- Target Devices: 
-- Tool Versions: 
-- Description: 
-- 
-- Dependencies: 
-- 
-- Revision:
-- Revision 0.01 - File Created
-- Additional Comments:
-- 
----------------------------------------------------------------------------------


library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity sumadorRestador is
    generic (DATA_BITS: integer := 16);
    Port (a: in STD_LOGIC_VECTOR(DATA_BITS-1 downto 0);
          b: in STD_LOGIC_VECTOR(DATA_BITS-1 downto 0);
          cbin: in STD_LOGIC;
          ov_r: out STD_LOGIC;
          ov_s: out STD_LOGIC;
          res: out STD_LOGIC_VECTOR(DATA_BITS-1 downto 0);
          sum: out STD_LOGIC_VECTOR(DATA_BITS-1 downto 0);
          cout: out STD_LOGIC;
          bout: out STD_LOGIC);
end sumadorRestador;

architecture Behavioral of sumadorRestador is
 signal res_s : std_logic_vector((DATA_BITS-1)+1 downto 0);
 signal sum_s : std_logic_vector((DATA_BITS-1)+1 downto 0);
 signal a_s : unsigned(DATA_BITS-1+1 downto 0);
 signal b_s : unsigned(DATA_BITS-1+1 downto 0);
 signal cbin_s: unsigned(0 downto 0);
 signal signoA:std_logic;
 signal signoB:std_logic;
 signal signoR:std_logic;
 signal signoS:std_logic;
 signal ov_r_q: STD_LOGIC;
 signal ov_s_q: STD_LOGIC;
 
begin

a_s <= unsigned('0'&a);
b_s <= unsigned('0'&b);

cbin_s<= to_unsigned(1,1) when cbin='1' else
        to_unsigned(0,1);

sum_s <= std_logic_vector(a_s + b_s + cbin_s); --16 a 0
res_s <= std_logic_vector(a_s - b_s + cbin_s); --16 a 0
--res <= res_s (DATA_BITS-1 downto 0);
--sum <= sum_s (DATA_BITS-1 downto 0);
cout <= sum_s (DATA_BITS);
bout <= res_s (DATA_BITS);
signoA<=a(DATA_BITS-1);
signoB<=b(DATA_BITS-1);
signoR<=res_s(DATA_BITS-1);
signoS<=sum_s(DATA_BITS-1);

ov_r<= ov_r_q;
ov_s<= ov_s_q;

ov_r_q<= '1' when signoA='0' and signoB='1' and signoR='1' else
       '1' when signoA='1' and signoB='0' and signoR='0' else
       '0';


ov_s_q<= '1' when signoA='1' and signoB='1' and signoS='0' else
       '1' when signoA='0' and signoB='0' and signoS='1' else
       '0';
       
 
sum <= sum_s(DATA_BITS-1 downto 0) when (ov_s_q = '0') else
        "0111111111111111" when a_s(15) = '1' and ov_s_q = '1' and b_s(15) = '1' else
        "1000000000000000";
      
 
res <= res_s (DATA_BITS-1 downto 0) when (ov_r_q = '0') else
        "0111111111111111" when (a_s(15) = '0' and ov_r_q = '1' and b_s(15) = '1') else
        "1000000000000000";
             
       
       
       
end Behavioral;
