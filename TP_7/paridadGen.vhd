library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity paridadGen is
Generic (N:integer:=4);
  Port (a :in std_logic_vector (N-1 downto 0);
        sel:in std_logic;
        p :out std_logic );
end paridadGen;

architecture Behavioral of paridadGen is
    signal aux : std_logic;
begin
    process (a, sel)
    begin
        if sel = '0' then--Del ejemplo de N=4 concluyo que dependiendo de sel puedo elegir ver paridad par/impar
            aux <= '0';--asigno el primer bit de la entrada "a" a la señal "aux" (al pone '0' desconocia p)
            for i in 1 to N-1 loop--No funciono con etiqueta, statement me tiro con loop
                aux <= aux xor a(i);
            end loop;
        else
            aux <= '0';
        end if;
    end process;

    p <= aux;--podría poner aux xor sel, pero es lo mismo, o no?

end Behavioral;
