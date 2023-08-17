library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_ARITH.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;

entity generadorSecuencia is
    Port (
        clk : in std_logic;      -- Señal de reloj
        rst : in std_logic;      -- Señal de reset
        gen : in std_logic;      -- Entrada de pulso de generación de secuencia
        salida : out std_logic   -- Salida en serie de la secuencia "1010"    
        );
end generadorSecuencia;

architecture Behavioral of generadorSecuencia is
    signal shift_reg : STD_LOGIC_VECTOR(3 downto 0) := "0000"; -- Registro de desplazamiento de 4 bits

begin

    process (clk, rst)
    begin
        if rst = '1' then
            shift_reg <= "0000";  -- Reset del registro de desplazamiento
        elsif rising_edge(clk) then -- Flanco de subida del reloj

            -- Si se detecta un pulso en la entrada "gen", se carga la secuencia "1010" en el registro de desplazamiento
            if gen = '1' then
                shift_reg <= "1010";
            else
                -- En cada ciclo de reloj, se desplaza el contenido del registro hacia la izquierda
                -- para obtener la secuencia "1010" en forma serial en la salida
                shift_reg <= shift_reg(2 downto 0) & '0';
            end if;
        end if;
    end process;

    -- Asignación de la salida en serie
    salida <= shift_reg(3);

end Behavioral;
