library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
--Gracias CHATGPT

--En el contexto de FPGA (Field-Programmable Gate Array), un "PortIO" 
--generalmente se refiere a una interfaz de E/S (entrada/salida) que 
--permite la comunicación entre la FPGA y otros dispositivos o sistemas. 
--El término "PortIO" es una abreviatura de "Puerto de E/S" o "Puerto de Entrada/Salida".

entity portIO is
    Generic (DATA_BITS    : integer := 16 );
     Port (  clk : in std_logic;
             rst : in std_logic;
             portRd : in std_logic_vector (DATA_BITS-1 downto 0);--Port de entrada del procesador
             portRdReg : out std_logic_vector (DATA_BITS-1 downto 0);--Salida para leer el port 
             portWrEna : in std_logic;--Habilita la escritura en el port
             portWr : out std_logic_vector (DATA_BITS-1 downto 0);-- Port de salida del procesador
             portWrReg : in std_logic_vector (DATA_BITS-1 downto 0));--Entrada para escribir en el port de salida.
end portIO;

architecture Behavioral of portIO is

begin

comunicacion: process (clk)
begin

    if rising_edge (clk) then
        if rst = '1' then
            portRdReg <= (others =>'0');
            portWr <= (others =>'0');
        elsif portWrEna = '1' then
            portWr <= portWrReg;
        end if;
            portRdReg<= portRd;
    end if;
end process;

end Behavioral;

--comunicacion: process (clk)
--begin

--    if rising_edge (clk) then    
--        if rst = '1' then        
--            portRdReg <= (others =>'0');
--            portWr <= (others =>'0');            
--        elsif portWrEna = '1' then
--                portWr <= portWrReg;                
--        else
--                portRdReg<= portRd;    
--        end if;
--    end if;
--end process;