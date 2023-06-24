----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 25.08.2022 09:26:32
-- Design Name: 
-- Module Name: myFFDREn - Behavioral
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

entity myFFDREn is
Generic (N: integer := 4);
    Port ( clk : in STD_LOGIC;
           ena : in STD_LOGIC;
           rst : in STD_LOGIC;
           d : in std_logic_vector (N-1 downto 0);
           q : out std_logic_vector (N-1 downto 0));
end myFFDREn;

architecture Behavioral of myFFDREn is

begin

process (clk)
begin

    if(rising_edge (clk)) then
        if(rst = '1')then
         q <= (others => '0');
         elsif(ena = '1') then
         q <= d;
         end if;
    end if;
end process;






end Behavioral;
