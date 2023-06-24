----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 02.11.2022 16:38:20
-- Design Name: 
-- Module Name: genSec2 - Behavioral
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

entity genSec is
    Port ( clk : in STD_LOGIC;
           rst : in STD_LOGIC;
           entradas : in STD_LOGIC_VECTOR (1 downto 0);
           y : out STD_LOGIC_VECTOR (2 downto 0));
end genSec;

architecture Behavioral of genSec is
type state_type is(stA, stB, stC, stD);
signal state, next_state: state_type;
signal salida_s : STD_LOGIC_VECTOR (3 downto 0);



begin

Estado:process(clk)
begin
    if(rising_edge (clk)) then
        if rst = '1' then
        state <= stA;
        else
        state <= next_state;
        end if;
    end if;
end process;

y <= salida_s;

salida: process (state)
begin

    case(state) is
        when stA =>
                salida_s <= "000";
        when stB =>
                salida_s <= "000";

       when stC =>

                salida_s <= "101";
       when stD =>
                salida_s <= "111";
        when others =>
            salida_s <= "000";
      end case;
      
   

end process;


logica: process(state,entradas)
begin

    next_state <= state;
    case(state) is
        when stA =>
            if entradas = "01" then
                next_state <= stB;
            elsif entradas = "11" then
                next_state <= stC;
            end if;
        when stB =>
            if entradas = "00" then
                next_state <= stA;
            elsif entradas = "11" then
                next_state <= stC;
            end if;
        when stC =>
            
                next_state <= stD;
        when stD =>
                next_state <= stA;
        when others =>
             next_state <= stA;
      end case;          
    
end process;


end Behavioral;