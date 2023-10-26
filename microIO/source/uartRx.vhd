library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use ieee.math_real.all;
use IEEE.NUMERIC_STD.ALL;

--Un Rx que toma como flag de inicio la caida (start) de rx
entity uartRx is
    Generic (   baudRate : integer := 10000000;--Esto después lo corrige el profe, usar uno para poder verlo bien
                sysClk : integer := 100000000;
                dataSize : integer := 8);
    Port (  clk : in std_logic;
            rst : in std_logic;
            dataRd : out std_logic;-- Indica cuando se recibío un dato.Dura un pulso de clk.
            dataRx : out std_logic_vector (dataSize - 1 downto 0);-- Es el dato recibido.
            rx : in std_logic);--Entrada de recepción.
end uartRx;

architecture Behavioral of uartRx is

type state_type is(st_Start, st_Bit_0, st_Bit_1, st_Bit_2, st_Bit_3, st_Bit_4, st_Bit_5, st_Bit_6, st_Bit_7, st_Stop);
signal state, next_state: state_type;
signal salida_R : std_logic_vector (dataSize-1 downto 0);--Cambia en la MdE
signal salida_s : std_logic_vector (dataSize-1 downto 0);--Buffer final

signal dataRd_R : std_logic := '0';

constant M : integer := integer ( real(sysClk / baudRate));
-------------------------------------------
--Contador M y M_2--
signal salidaM : std_logic;

constant N : integer := integer(ceil(log2(real(M))));
signal contador_M: unsigned(N-1 downto 0) := (others => '0');

begin
 
contador : process(clk)
begin
    if rising_edge(clk) then
        if rx = '0' and state = st_Start then
            salidaM <= '0';
            contador_M <= (others => '0');
        else 
            contador_M <= contador_M + 1;  
            if (contador_M = M) then
                salidaM <= '1';
                contador_M <= (others => '0');
            else    
                salidaM <= '0';
            end if;
        end if;
    end if;
end process;

Estado:process(clk)
begin
    if(rising_edge (clk)) then
        if rst = '1' then
            state <= st_Start;
            salida_s <= (others=>'0');
--            salida_R <= (others=>'0');
        else
            state <= next_state;
--            salida_s <= salida_R;
            if (dataRd_R = '1') then
                dataRx <= salida_R;
--            else
--                salida_s <= salida_s;
            end if;            
        end if;
    end if;
end process;                   
            
dataRd <= dataRd_R;            
--dataRx <= salida_s;

logicaSalida: process (state, rx, salidaM)
begin
    dataRd_R <= '0';            
    case(state) is
        when st_Start =>
            if rx = '0' and state = st_Start then
                dataRd_R <= '0';            
            end if; 
        when st_Bit_0 =>
            if salidaM = '1' then
                dataRd_R <= '0';            
                salida_R(0) <= rx;
            end if; 
        when st_Bit_1 =>
            if salidaM = '1' then
                dataRd_R <= '0';            
                salida_R(1) <= rx;
            end if; 
        when st_Bit_2 =>
            if salidaM = '1' then
                dataRd_R <= '0';            
                salida_R(2) <= rx;
            end if; 
        when st_Bit_3 =>
            if salidaM = '1' then
                dataRd_R <= '0';            
                salida_R(3) <= rx;
            end if; 
        when st_Bit_4 =>
            if salidaM = '1' then
                dataRd_R <= '0';            
                salida_R(4) <= rx;
            end if; 
        when st_Bit_5 =>
            if salidaM = '1' then
                dataRd_R <= '0';            
                salida_R(5) <= rx;
            end if; 
        when st_Bit_6 =>
            if salidaM = '1' then
                dataRd_R <= '0';            
                salida_R(6) <= rx;
            end if; 
        when st_Bit_7 =>
            if salidaM = '1' then
                dataRd_R <= '0';            
                salida_R(7) <= rx;
            end if; 
        when st_Stop =>
            if salidaM = '1' then
                dataRd_R <= '1';
            end if; 
        when others =>
            dataRd_R <= '0';
            salida_R <= (others => '0');
        end case;         

end process;

logica: process(state, salidaM, rx)
begin
    next_state <= state;
    case(state) is
        when st_Start =>
            if rx = '0' and state = st_Start then
                next_state <= st_Bit_0;
            end if;   
        when st_Bit_0 =>
            if salidaM = '1' then
                next_state <= st_Bit_1;
            end if;               
        when st_Bit_1 =>
            if salidaM = '1' then
                next_state <= st_Bit_2;
            end if; 
        when st_Bit_2 =>
            if salidaM = '1' then
                next_state <= st_Bit_3;
            end if; 
        when st_Bit_3 =>
            if salidaM = '1' then
                next_state <= st_Bit_4;
            end if; 
        when st_Bit_4 =>
            if salidaM = '1' then
                next_state <= st_Bit_5;
            end if; 
        when st_Bit_5 =>
            if salidaM = '1' then
                next_state <= st_Bit_6;
            end if; 
        when st_Bit_6 =>
            if salidaM = '1' then
                next_state <= st_Bit_7;
            end if; 
        when st_Bit_7 =>
            if salidaM = '1' then
                next_state <= st_Stop;
            end if; 
        when st_Stop =>
            if salidaM = '1' then
                next_state <= st_Start;
            end if; 
        when others =>
             next_state <= st_Start;
      end case;
end process;

end Behavioral;