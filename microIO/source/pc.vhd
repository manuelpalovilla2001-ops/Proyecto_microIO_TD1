library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;
--Use el ejemplo de contador binario con ena y carga paralela

--Lo que entendi de este ejercicio fue que usaremos el contador para aumentar el contador(movernos de una posicon de mem a otra)
--y con la carga paralela podremos ir a una posicion de mem especifica
entity pc is
    Generic ( DATA_BITS : integer := 10);--Si tengo 1024 posiciones de memoria, por qué es 16? No debería ser 10?
    Port (   clk : in std_logic; -- Clock
             rst : in std_logic; -- Reset sincronico
             ena : in std_logic; -- Enable, cuando está habilitado incrementa el addr en 1
             pl : in std_logic; -- Habilita la carga paralela del addrPl
             plAddr : in std_logic_vector (DATA_BITS - 1 downto 0); -- Direccion a cargar
             data: out std_logic_vector (31 downto 0) -- Dato leido de la memoria
             );
end pc;

architecture Behavioral of pc is

component pcMem--No es necesario usar todas las variables en un component (RECORDAR)
    port (  clka : in std_logic;
            wea : in std_logic_vector(0 downto 0);--Esto se supone que lo toco en el tb
            addra : in std_logic_vector(9 downto 0);
            dina : in std_logic_vector(31 downto 0);--Esto tambien lo toco en el tb
            douta : out std_logic_vector(31 downto 0)
            );
end component;

    signal addr_s: std_logic_vector (9 downto 0);
    signal addr_cnt: unsigned (9 downto 0);
        
begin

InstA : pcMem
PORT MAP (
            clka => clk,
            wea => (others => '0'),
            addra => addr_s,
            dina => (others => '0'),
            douta => data
            );
    
addr_s <= std_logic_vector (addr_cnt);
    
contador: process(clk)
begin
    if(rising_edge (clk)) then
        if(rst='1') then        
            addr_cnt <= (others => '0');
            
        elsif (ena='1') then 
            if (unsigned(addr_cnt) = 1023) then--Llegue a 1023 entonces reinicio         
                addr_cnt <= (others => '0');   
                                                         
            elsif (pl = '1') then          
                addr_cnt <= unsigned(plAddr);
                
            elsif (pl = '0') then     
                addr_cnt <= addr_cnt + 1;
            end if;                                    
       end if;
     end if;
end process;

end Behavioral;