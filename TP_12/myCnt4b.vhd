----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 02.11.2022 15:59:04
-- Design Name: 
-- Module Name: myCnt4b - Behavioral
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

entity myCnt4b is
    Port ( clk : in STD_LOGIC;
           rst : in STD_LOGIC;
           dir : in STD_LOGIC;
           y : out STD_LOGIC_VECTOR (3 downto 0));
end myCnt4b;

architecture Behavioral of myCnt4b is

type state_type is(stA, stB, stC, stD);
signal state, next_state: state_type;
signal salida_s : std_logic_vector(3 downto 0) ;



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

salida: process (state,dir)
begin

    case(state) is
        when stA =>
            if dir = '1' then
                salida_s <= "0010";
             else   
                salida_s <= "1000";
            end if; 
        when stB =>
            if dir = '1' then
                salida_s <= "0100";
             else   
                salida_s <= "0001";
            end if; 
        when stC =>
            if dir = '1' then
                salida_s <= "1000";
             else   
                salida_s <= "0010";
            end if; 
        when stD =>
            if dir = '1' then
                salida_s <= "0001";
             else   
                salida_s <= "0100";
            end if; 
        when others =>
            salida_s <= "0001";
      end case;
      
   

end process;


logica: process(state,dir)
begin

    next_state <= state;
    case(state) is
        when stA =>
            if dir = '1' then
                next_state <= stB;
            else
                next_state <= stD;
            end if;
        when stB =>
            if dir = '1' then
                next_state <= stC;
             else
                next_state <= stA; 
            end if;
        when stC =>
            if dir = '1' then
                next_state <= stD;
            else
                next_state <= stB; 
            end if; 
        when stD =>
            if dir = '1' then
                next_state <= stA; 
            else
                next_state <= stC;
            end if;  
        when others =>
             next_state <= stA;
      end case;          
    
end process;






end Behavioral;