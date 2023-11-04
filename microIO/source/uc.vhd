library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity uc is
    generic (   DATA_BITS: integer := 16;
                UART_DATA_BITS: integer := 8);
    Port (  clk : in std_logic;
            rst : in std_logic;
            portRd : in std_logic_vector (DATA_BITS - 1 downto 0);--ENTRADA DE LA LOGICA COMBINACIONAL
            
            portWr : out std_logic_vector (DATA_BITS - 1 downto 0);--SALIDA DE LA LOGICA COMBINACIONAL
            portWrEna : out std_logic;
            --------------------------------------------------
            uartDataWr   : out  std_logic;
            uartDataTx   : out std_logic_vector (UART_DATA_BITS - 1 downto 0);
            uartDataRx   : in std_logic_vector (UART_DATA_BITS - 1 downto 0); 
            --------------------------------------------------
            aluEna : out std_logic;
            aluCode: out std_logic_vector (3 downto 0);--SALIDA DE LA LOGICA COMBINACIONAL
            aluOp : out std_logic_vector (DATA_BITS - 1 downto 0);--SALIDA DE LA LOGICA COMBINACIONAL
            
            aluAcc : in std_logic_vector (DATA_BITS - 1 downto 0);--ENTRADA DE LA LOGICA COMBINACIONAL
            aluZero : in std_logic;
            aluOverflow : in std_logic;
            aluCarryBorrow : in std_logic;
            aluNegative : in std_logic;
            --------------------------------------------------
            pcEna : out std_logic;
            pcPl : out std_logic;
            pcPlAddr : out std_logic_vector (15 downto 0);--SALIDA DE LA LOGICA COMBINACIONAL
            
            pcData: in std_logic_vector (31 downto 0));--ENTRADA DE LA LOGICA COMBINACIONAL
end uc;

architecture Behavioral of uc is

type state_type is(st_INICIO, ST_INSTRUCION, st_NOP, st_ALU, st_JMP, st_MOV, st_PC_CONT, st_PC_DISC, st_WrPort, st_WrRam, st_WrUART);
signal state, next_state: state_type;
--------------------------------------------------
signal UC_CODE: std_logic_vector (1 downto 0);
--------------------------------------------------
component ramMem    -- Memoria de Datos --
    port (  clka : in std_logic;
            wea : in std_logic_vector(0 downto 0);
            addra : in std_logic_vector(9 downto 0);
            dina : in std_logic_vector(15 downto 0);
            douta : out std_logic_vector(15 downto 0)
            );
end component;

signal ramWea : std_logic_vector(0 downto 0);

signal ramAddr : std_logic_vector(9 downto 0);--SALIDA DE LA LOGICA COMBINACIONAL
signal ramDataWr : std_logic_vector(15 downto 0);--SALIDA DE LA LOGICA COMBINACIONAL

signal ramDataRd : std_logic_vector(15 downto 0);--ENTRADA DE LA LOGICA COMBINACIONAL
--------------------------------------------------

begin
memoria: ramMem 
    Port map (  clka => clk,
                wea => ramWea,
                addra => ramAddr,--Dirección de una posición de memoria (MEM)
                dina => ramDataWr,--Lo que escribo
                douta => ramDataRd);--Lo que lea de la block ram -> *MEM
----------------------------------------------------------------------------------------------------
UC_CODE <= pcData(22 downto 21);

ramAddr <= pcData (9 downto 0);
alucode <= pcData(20 downto 17);

-- PAG 35 36 37 // pcData(20 dt 17) 0 al 8 // pcData(16) 0 o 1
aluOp <=    ramDataRd (15 downto 0) when pcData(16) = '0' else  -- *MEM
            pcData (15 downto 0) when pcData(16) = '1' else     --LIT
            (others => '0');--No sé, quizá sea redundante

-- PAG 41 //  pcData(20 dt 17) 0 al 5 // pcData(16) 0 o 1         
portWr <=   ramDataRd (15 downto 0) when pcData(16) = '0' else --*MEM
            pcData (15 downto 0) when pcData(16) = '1' else -- LIT
            (others => '0'); --No sé                       

-- PAG 41 // pcData(20 dt 17) 0, 1, 2 y 3 // pcData(16) 0 o 1 
ramDataWr <= portRd             when pcData(18 downto 17) = "00" else --Escribo lo de portRd
             ("00000000" & uartDataRx)         when pcData(18 downto 17) = "01" else --Escribo lo que recibo en la UART
             aluAcc             when pcData(18 downto 17) = "10" else --Escribo el ACC del Alu
             (others => '0')    when pcData(18 downto 17) = "11" else --Escribo 0
             (others => '0');--No sé

-- PAG 39 // pcData(20 dt 17) 0 al 4 // pcData(16) 0 o 1
pcPlAddr <= ramDataRd (15 downto 0) when pcData(16) = '0' else  -- *MEM
            pcData (15 downto 0) when pcData(16) = '1' else     --LIT
            (others => '0');--No sé  

-- PAG 41 // pcData(20 dt 17) 4 y 5 // pcData(16) 0 o 1 
uartDataTx <=   ramDataRd (UART_DATA_BITS - 1 downto 0) when pcData(16) = '0' else --Transmito lo que lea de la Block ram
                pcData (UART_DATA_BITS - 1 downto 0) when pcData(16) = '1' else  --Transmito un valor LIT
                (others => '0');                                                        
----------------------------------------------------------------------------------------------------
--portRd : in std_logic_vector (DATA_BITS - 1 downto 0);--ENTRADA DE LA LOGICA COMBINACIONAL
--aluAcc : in std_logic_vector (DATA_BITS - 1 downto 0);--ENTRADA DE LA LOGICA COMBINACIONAL
--pcData: in std_logic_vector (31 downto 0));--ENTRADA DE LA LOGICA COMBINACIONAL

--portWr : out std_logic_vector (DATA_BITS - 1 downto 0);--SALIDA DE LA LOGICA COMBINACIONAL
--aluCode: out std_logic_vector (3 downto 0);--SALIDA DE LA LOGICA COMBINACIONAL
--aluOp : out std_logic_vector (DATA_BITS - 1 downto 0);--SALIDA DE LA LOGICA COMBINACIONAL
--pcPlAddr : out std_logic_vector (15 downto 0);--SALIDA DE LA LOGICA COMBINACIONAL
Estado:process(clk)
begin
    if(rising_edge (clk)) then
        if rst = '1' then
            state <= st_INICIO;
        else
            state <= next_state;            
        end if;
    end if;
end process;
                       
----------------------------------------------------------------------------------------------------
salida: process (state)
begin
    case(state) is
        when st_INICIO =>
                portWrEna <= '0'; uartDataWr <= '0'; aluEna <= '0'; ramWea <= "0"; pcEna <= '0'; pcPl <= '0';--NADA, ES INICIO
                
        when ST_INSTRUCION =>
                portWrEna <= '0'; uartDataWr <= '0'; aluEna <= '0'; ramWea <= "0"; pcEna <= '0'; pcPl <= '0';--NADA, ESPERO A DONDE IR
                
        when st_NOP =>
                portWrEna <= '0'; uartDataWr <= '0'; aluEna <= '0'; ramWea <= "0"; pcEna <= '0'; pcPl <= '0';--LITERALMENTE NADA
                
        when st_ALU =>
                portWrEna <= '0'; uartDataWr <= '0'; aluEna <= '1'; ramWea <= "0"; pcEna <= '0'; pcPl <= '0';--ACTIVO ALU
                
        when st_JMP =>
                portWrEna <= '0'; uartDataWr <= '0'; aluEna <= '0'; ramWea <= "0"; pcEna <= '0'; pcPl <= '0';--NADA, ES TRANSICIÓN

        when st_PC_CONT =>
                portWrEna <= '0'; uartDataWr <= '0'; aluEna <= '0'; ramWea <= "0"; pcEna <= '1'; pcPl <= '0';--ME MUEVO CONT+1 EN PC
                
        when st_PC_DISC =>
                portWrEna <= '0'; uartDataWr <= '0'; aluEna <= '0'; ramWea <= "0"; pcEna <= '1'; pcPl <= '1';--ME MUEVO A DONDE QUIERO EN PC
                                
        when st_MOV =>
                portWrEna <= '0'; uartDataWr <= '0'; aluEna <= '0'; ramWea <= "0"; pcEna <= '0'; pcPl <= '0';--NADA, ES TRANSICIÓN
                
        when st_WrPort =>
                portWrEna <= '1'; uartDataWr <= '0'; aluEna <= '0'; ramWea <= "0"; pcEna <= '0'; pcPl <= '0';--ESCRIBO EN PORT
                
        when st_WrRam =>
                portWrEna <= '0'; uartDataWr <= '0'; aluEna <= '0'; ramWea <= "1"; pcEna <= '0'; pcPl <= '0';--ESCRIBO EN RAM
                
        when st_WrUART =>
                portWrEna <= '0'; uartDataWr <= '1'; aluEna <= '0'; ramWea <= "0"; pcEna <= '0'; pcPl <= '0';--ESCRIBO EN LA UART(Tx)                               
                
        when others =>                       
                portWrEna <= '0'; uartDataWr <= '0'; aluEna <= '0'; ramWea <= "0"; pcEna <= '0'; pcPl <= '0';
        end case;

end process;

logica: process(state, pcData, UC_CODE, aluZero, aluOverflow, aluCarryBorrow, aluNegative)
begin
--Separamos a MOV en 2: --st_MOV_Wr que es cuando trabajo con el contenido de MEM 
                        --st_MOV_Rd que es el estado en donde trabajo con PORT y UART
                        
    next_state <= state;
    case(state) is
        when st_INICIO =>
            next_state <= ST_INSTRUCION;             
            
        when ST_INSTRUCION =>
            if UC_CODE = "00" then
                next_state <= st_NOP;
            elsif UC_CODE = "01" then
                next_state <= st_ALU;
            elsif UC_CODE = "10" then
                next_state <= st_JMP;
            elsif UC_CODE = "11" then
                next_state <= st_MOV;
            end if;
            
        when st_NOP =>
            next_state <= st_PC_CONT;
        
        when st_ALU =>
            next_state <= st_PC_CONT;
        
        when st_JMP =>
            if (aluZero = '1' and pcData(22 downto 21) = "10" and pcData(20 downto 17) = "0000") then
                next_state <= st_PC_DISC;        
            elsif (aluOverflow = '1' and pcData(22 downto 21) = "10" and pcData(20 downto 17) = "0001") then
                next_state <= st_PC_DISC;
            elsif (aluCarryBorrow = '1' and pcData(22 downto 21) = "10" and pcData(20 downto 17) = "0010") then
                next_state <= st_PC_DISC;
            elsif (aluNegative = '1' and pcData(22 downto 21) = "10" and pcData(20 downto 17) = "0011") then
                next_state <= st_PC_DISC;
            elsif (pcData(22 downto 21) = "10" and pcData(20 downto 17) = "0100") then
                next_state <= st_PC_DISC;    
            else
                next_state <= st_PC_CONT;
            end if;                 

        when st_PC_CONT =>
            next_state <= st_INICIO;
            
        when st_PC_DISC =>
            next_state <= st_INICIO;

        when st_MOV =>
            if (pcData(20 downto 17) = "0000" or pcData(20 downto 17) = "0001" or pcData(20 downto 17) = "0010" or pcData(20 downto 17) = "0011") then
                next_state <= st_WrRam;            
            elsif (pcData(20 downto 17) = "0100") then
                next_state <= st_WrPort;
            elsif (pcData(20 downto 17) = "0101") then
                next_state <= st_WrUART;
            end if;
                        
        when st_WrPort =>
            next_state <= st_PC_CONT;
            
        when st_WrRam =>
            next_state <= st_PC_CONT;       

        when st_WrUART =>
            next_state <= st_PC_CONT;   
                                         
        when others =>
             next_state <= st_NOP;
      end case;          
    
end process;
----------------------------------------------------------------------------------------------------

end Behavioral;