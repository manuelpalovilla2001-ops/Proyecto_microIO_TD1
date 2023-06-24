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

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity sumadorRestador is
generic(N:integer:=4); 
    Port ( a : in STD_LOGIC_VECTOR (N-1 downto 0);
           b : in STD_LOGIC_VECTOR (N-1 downto 0);
           s_r : in STD_LOGIC;
           ov : out STD_LOGIC;
           resultado : out STD_LOGIC_VECTOR (N-1 downto 0));
end sumadorRestador;

architecture Behavioral of sumadorRestador is

signal s : std_logic_vector(N-1 downto 0);
signal r : std_logic_vector(N-1 downto 0);
signal rOv_s, sOv_s : std_logic;


begin



s <= std_logic_vector (signed(b) + signed (a));

r <= std_logic_vector (signed(b) - signed (a));


resultado <= r when (s_r = '1') else s;


rOv_s <= (not(s(N-1)) and a(N-1) and b(N-1)) or (s(N-1) and not (a(N-1)) and not (b(N-1)));

sOv_s <= (not(r(N-1)) and not (a(N-1)) and b(N-1)) or (r(N-1) and a(N-1) and not (b(N-1)));


ov <= sOv_s when (s_r = '1') else rOv_s;


end Behavioral;
