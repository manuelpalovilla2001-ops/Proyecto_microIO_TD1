----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 31.08.2023 08:33:27
-- Design Name: 
-- Module Name: lifo - Behavioral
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
use IEEE.numeric_std.all;

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity lifo is
Port (  clk : in std_logic;
        rst : in std_logic;
        wr : in std_logic;
        dataWr : in std_logic_vector (7 downto 0);
        rd : in std_logic;
        dataRd : out std_logic_vector (7 downto 0));
end lifo;

architecture Behavioral of lifo is

type state_type is(stA, stB, stC, stD);-- 4 posibles escrituras
signal state, next_state: state_type;
signal salida_s : std_logic_vector(3 downto 0) ;

signal b1: std_logic_vector(7 downto 0);--supongo que guardo el valor escrito, pero nico dice que ya puedo acceder a las celdas, como?
signal b2: std_logic_vector(7 downto 0);
signal b3: std_logic_vector(7 downto 0);
signal b4: std_logic_vector(7 downto 0);
signal cnt: unsigned(1 downto 0);

begin

process(clk)
begin

    if(rising_edge(clk)) then
        if(rst = '1') then       
            dataRd <= (others => '0');            
        elsif(wr = '1') then              
            dataRd <= dataWr;
--            cnt <= cnt + 1;--si llega a 4 dejo de escribir
        elsif(rd = '1') then
--          maquina de estados que lea en reversa mientras rd = 1, tendria que guardar lo que escribo en cada estado
--          para no perder esa info e ir recorriendolo en reversa.
--          state <= next_state;                                   
        end if;                
    end if;

end process;
--contador
--logicaSalida: process (state,rd)
--begin

--    case(state) is
--        when stA =>
--            if rd = '1' then
--                salida_s <= ultimo valor escrito;
--             else   
--                salida_s <= contenido de la posicion 0 de la ram;
--            end if; 
--        when stB =>
--            if rd = '1' then
--                salida_s <= ultimo valor escrito;
--            end if; 
--        when stC =>
--            if rd = '1' then
--                salida_s <= ultimo valor escrito;
--            end if; 
--        when stD =>
--            if rd = '1' then
--                salida_s <= ultimo valor escrito;
--        when others =>
--            salida_s <= nada;
--      end case;         

--end process;


--logica: process(state,rd)
--begin

--    next_state <= state;
--    case(state) is
--        when stA =>
--            if rd = '1' then
--                next_state <= stB;
--            else
--                next_state <= stD;
--            end if;
--        when stB =>
--            if rd = '1' then
--                next_state <= stC;
--             else
--                next_state <= stA; 
--            end if;
--        when stC =>
--            if rd = '1' then
--                next_state <= stD;
--            else
--                next_state <= stB; 
--            end if; 
--        when stD =>
--            if rd = '1' then
--                next_state <= stA; 
--            else
--                next_state <= stC;
--            end if;  
--        when others =>
--             next_state <= stA;
--      end case;          
    
--end process;

end Behavioral;
