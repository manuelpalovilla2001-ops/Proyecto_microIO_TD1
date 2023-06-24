----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 20.10.2022 09:44:15
-- Design Name: 
-- Module Name: edgeMealy - Behavioral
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

entity edgeMealy is
    Port ( clk : in STD_LOGIC;
           rst : in STD_LOGIC;
           d : in STD_LOGIC;
           y : out STD_LOGIC);
end edgeMealy;

architecture Behavioral of edgeMealy is

type state_type is(stA, stB);
signal state, next_state: state_type;
signal salida_s : std_logic;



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

salida: process (state,d)
begin

    case(state) is
        when stA =>
            if d = '0' then  
                salida_s <= '0';
            else
                salida_s <= '1';
            end if;
        when stB =>
            salida_s <= '0'; 
        when others =>
            salida_s <= '0';
      end case;
      
   

end process;


logica: process(state,d)
begin

    next_state <= state;
    case(state) is
        when stA =>
            if d = '1' then
                next_state <= stB;
            end if;
        when stB =>
            if d = '0' then
                next_state <= stA; 
            end if; 
        when others =>
             next_state <= stA;
      end case;          
    
end process;






end Behavioral;