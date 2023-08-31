----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 31.08.2023 08:33:09
-- Design Name: 
-- Module Name: sat - Behavioral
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
use ieee.std_logic_misc.all;

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity sat is
Generic (N_IN: integer := 16;
        N_OUT: integer := 8);
        Port ( entrada : in std_logic_vector (N_IN - 1 downto 0);
        salida : out std_logic_vector (N_OUT - 1 downto 0));
end sat;

architecture Behavioral of sat is

signal aux : std_logic_vector(N_OUT - 1 downto 0);
signal aux_ov,aux_or: std_logic;
constant cero: std_logic_vector (N_OUT - 1 downto 0) := (others => '0');
constant uno: std_logic_vector (N_OUT - 1 downto 0) := (others => '1');

begin

aux <= entrada(N_IN - 2 downto N_OUT - 1);

aux_ov <= and_reduce(aux);
aux_or <= or_reduce(aux);

          salida <=  '1' & cero  when (aux_ov = '0' and entrada(N_IN - 1)= '1') else
                '1'& entrada(N_OUT - 2 downto 0) when (aux_ov = '1' and entrada(N_IN - 1)= '1')else
                '0' & uno when (aux_or = '1' and entrada(N_IN - 1)= '0')else
                '0'& entrada(N_OUT - 2 downto 0);

end Behavioral;
