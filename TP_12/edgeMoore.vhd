----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 20.10.2022 09:23:43
-- Design Name: 
-- Module Name: edgeMoore - Behavioral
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

entity edgeMoore is
    Port ( clk : in STD_LOGIC;
           rst : in STD_LOGIC;
           d : in STD_LOGIC;
           y : out STD_LOGIC);
end edgeMoore;

architecture Behavioral of edgeMoore is

 type state_type is(stA, stB, stC);
 signal state, next_state: state_type;
 signal salida_s : std_logic;



begin

Estado:process(clk)
begin
    if(rising_edge (clk)) then
        if rst = '1' then
        
        state <= stA;
        y <= '0';
        else
        state <= next_state;
        y <= salida_s;
        end if;
    end if;
end process;

salida: process (state)
begin

    case(state) is
        when stA =>
            salida_s <= '0';
        when stB =>
            salida_s <= '1';
        when stC =>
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
            if d = '1' then
                next_state <= stC;
            else
                next_state <= stA;    
            end if;
        when stC =>
            if d = '0' then
                next_state <= stA;
            end if;
        when others =>
             next_state <= stA;
      end case;          
    
end process;






end Behavioral;
