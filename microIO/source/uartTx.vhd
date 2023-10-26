library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use ieee.math_real.all;
use IEEE.NUMERIC_STD.ALL;

--El start NO esta un ciclo antes de empezar a transmitir, sino que es simulataneo, de igual manera el stop
--Como empiezo a contar desde 0 y en 10 envio el bit, estoy con un desplzamiento de M ciclos de clock
entity uartTx is
    Generic (   baudRate : integer := 10000000;--Esto después lo corrige el profe, usar uno para poder verlo bien
                sysClk : integer := 100000000;
                dataSize : integer := 8);
    Port (  clk : in std_logic;
            rst : in std_logic;
            dataWr : in std_logic;--Señal que indica el inicio de la transmisión de los datos. Dura 1 pulso de clock
            dataTx : in std_logic_vector (dataSize - 1 downto 0);--Dato a transmitir
            ready : out std_logic;--Indica cuando el tx esta nuevamente disponible para transmitir. Dura 1 pulso de clock
            tx : out std_logic);--Salida
end uartTx;

architecture Behavioral of uartTx is

type state_type is(st_Start, st_Bit_0, st_Bit_1, st_Bit_2, st_Bit_3, st_Bit_4, st_Bit_5, st_Bit_6, st_Bit_7, st_Stop);
signal state, next_state: state_type;
signal salida_s : std_logic := '1';

signal ready_S : std_logic;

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
        if dataWr = '1' then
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
        else
            state <= next_state;
        end if;
    end if;
end process;

ready <= ready_S;
tx <= salida_s;

logicaSalida: process (state, dataWr, salidaM)
begin
    ready_S <= '0';
    case(state) is
        when st_Start =>
            if dataWr = '1' then
                ready_S <= '0';
                salida_s <= '0';
            else
                salida_s <= salida_s;
            end if; 
        when st_Bit_0 =>
            if salidaM = '1' then
                ready_S <= '0';
                salida_s <= dataTx(0);
            else
                salida_s <= salida_s;                
            end if; 
        when st_Bit_1 =>
            if salidaM = '1' then
                ready_S <= '0';
                salida_s <= dataTx(1);
            else
                salida_s <= salida_s;                
            end if; 
        when st_Bit_2 =>
            if salidaM = '1' then
                ready_S <= '0';
                salida_s <= dataTx(2);
            else
                salida_s <= salida_s;                
            end if; 
        when st_Bit_3 =>
            if salidaM = '1' then
                ready_S <= '0';
                salida_s <= dataTx(3);
            else
                salida_s <= salida_s;                
            end if; 
        when st_Bit_4 =>
            if salidaM = '1' then
                ready_S <= '0';
                salida_s <= dataTx(4);
            else
                salida_s <= salida_s;                
            end if; 
        when st_Bit_5 =>
            if salidaM = '1' then
                ready_S <= '0';
                salida_s <= dataTx(5);
            else
                salida_s <= salida_s;                
            end if; 
        when st_Bit_6 =>
            if salidaM = '1' then
                ready_S <= '0';
                salida_s <= dataTx(6);
            else
                salida_s <= salida_s;                
            end if; 
        when st_Bit_7 =>
            if salidaM = '1' then
                ready_S <= '0';
                salida_s <= dataTx(7);
            else
                salida_s <= salida_s;                
            end if; 
        when st_Stop =>
            if salidaM = '1' then
                ready_S <= '1';                
                salida_s <= '1';         
            else
                salida_s <= salida_s;                                  
            end if; 
        when others =>
            ready_S <= '0';
            salida_s <= '1';
        end case;         

end process;

logica: process(state, salidaM, dataWr)
begin
    next_state <= state;
    case(state) is
        when st_Start =>
            if dataWr = '1' then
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