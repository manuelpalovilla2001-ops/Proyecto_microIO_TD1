----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 13.07.2022 20:37:34
-- Design Name: 
-- Module Name: comparador - Behavioral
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
use IEEE.numeric_std .all;

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity comparador is
Generic(N:integer :=4);
    Port ( a : in STD_LOGIC_VECTOR (N-1 downto 0);
           b : in STD_LOGIC_VECTOR (N-1 downto 0);
           magCa2: in std_logic;
           aMayorQueB : out STD_LOGIC;
           aMenorQueB : out STD_LOGIC;
           aIgualB : out STD_LOGIC);

end comparador;

architecture Behavioral of comparador is

signal cmp : std_logic_vector(2 downto 0);
signal cmpMag : std_logic_vector(2 downto 0);
signal cmpCa2 : std_logic_vector(2 downto 0);
signal a_s : std_logic_vector(N-1 downto 0);
signal b_s : std_logic_vector(N-1 downto 0);


begin


a_s <= (a);
b_s <= (b);

cmpCa2 <= "010" when (signed(a_s) = signed(b_s))else
        "100" when (signed(a_s) > signed(b_s)) else
        "001";

cmpMag <= "010" when (unsigned(a_s) = unsigned(b_s))else
        "100" when (unsigned(a_s) > unsigned(b_s)) else
        "001";

with magCa2 select
     cmp <= cmpMag when '0',
            cmpCa2 when others;
        

aIgualB <= cmp(1);        
aMayorQueB <= cmp(2);
aMenorQueB <= cmp(0);




end Behavioral;
