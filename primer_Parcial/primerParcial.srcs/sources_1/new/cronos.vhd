----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 31.08.2023 08:33:52
-- Design Name: 
-- Module Name: cronos - Behavioral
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

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity cronos is
Generic (SYS_FREC: integer := 200000000;
        N: integer := 6);
Port (  clk: in std_logic;
        rst: in std_logic;
        start: in std_logic;
        stop: in std_logic;
        minutos: out std_logic_vector (N-1 downto 0);
        segundos: out std_logic_vector (N-1 downto 0));
end cronos;

architecture Behavioral of cronos is

begin
--seg o a 59 despu[es 1 minuto
--simulacion seg de 0 a 3 
-- si me da negativo aclaro
process(clk)
begin
    if(rising_edge(clk)) then
        if(rst = '1') then       
            cnt <= (others => '0');
        elsif(ena = '1' and rst = '0') then        
             cnt <= cnt + 1;        
        end if;        
    end if;
end process;

end Behavioral;
