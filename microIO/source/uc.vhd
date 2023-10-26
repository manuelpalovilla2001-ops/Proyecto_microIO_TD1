library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity uc is
    generic (   DATA_BITS: integer := 16;
                UART_DATA_BITS: integer := 8);
    Port (  clk : in std_logic;
            rst : in std_logic;
            portRd : in std_logic_vector (DATA_BITS - 1 downto 0);
            portWr : out std_logic_vector (DATA_BITS - 1 downto 0);
            portWrEna : out std_logic;
            portAddr : out std_logic_vector (0 downto 0);
            uartDataWr : in std_logic;
            uartDataTx : in std_logic_vector (UART_DATA_BITS - 1 downto 0);
            uartDataRx : out std_logic_vector (UART_DATA_BITS - 1 downto 0);
            aluEna : out std_logic;
            aluCode: out std_logic_vector (3 downto 0);
            aluOp : out std_logic_vector (DATA_BITS - 1 downto 0);
            aluAcc : in std_logic_vector (DATA_BITS - 1 downto 0);
            aluZero : in std_logic;
            aluOverflow : in std_logic;
            aluCarryBorrow : in std_logic;
            aluNegative : in std_logic;
            pcEna : out std_logic;
            pcPl : out std_logic;
            pcPlAddr : out std_logic_vector (15 downto 0);
            pcData: in std_logic_vector (31 downto 0));
end uc;

architecture Behavioral of uc is
--pcData--
--(15 dt 0) -> MEM/LIT
--(16) -> 0:MEM 1:LIT
--(20 dt 17) -> opCode
--(22 dt 21) -> 00.NOP 01.ALU 10.JMP 11.MOV
type state_type is(st_NOP, st_ALU, st_JMP, MOV_mem, MOV);
signal state, next_state: state_type;

signal portWr_aux:STD_LOGIC_vector(DATA_BITS-1 downto 0);


component pc
    Port (   clk : in std_logic; -- Clock
             rst : in std_logic; -- Reset sincronico
             ena : in std_logic; -- Enable, cuando está habilitado incrementa el addr en 1
             pl : in std_logic; -- Habilita la carga paralela del addrPl
             plAddr : in std_logic_vector (DATA_BITS - 1 downto 0); -- Direccion a cargar
             data: out std_logic_vector (31 downto 0) -- Dato leido de la memoria
             );
end component;

signal pcEna_q: std_logic;
signal pcPl_q: std_logic;
signal pcPlAddr_q: std_logic_vector(15 downto 0);
signal pcData_q: std_logic_vector (31 downto 0);


component alu
    Port ( clk : in std_logic;
           rst : in std_logic;
           ena : in std_logic;
           code : in std_logic_vector (3 downto 0);
           op : in std_logic_vector (DATA_BITS-1 downto 0);
           acc : out std_logic_vector (DATA_BITS-1 downto 0);
           zero : out std_logic;
           overflow : out std_logic;
           carryBorrow : out std_logic;
           negative : out std_logic);
end component;


signal aluOp_q : std_logic_vector(DATA_BITS-1 downto 0);
signal aluEna_q : std_logic;
signal aluAcc_q : std_logic_vector(DATA_BITS-1 downto 0);
signal aluZero_q : std_logic;
signal aluCode_q : std_logic_vector(3 downto 0);
signal aluOverflow_q : std_logic;
signal aluCarryBorrow_q : std_logic;
signal aluNegative_q : std_logic;

component ramMem
    port (  clka : in std_logic;
            wea : in std_logic_vector(0 downto 0);
            addra : in std_logic_vector(9 downto 0);
            dina : in std_logic_vector(31 downto 0);
            douta : out std_logic_vector(31 downto 0)
            );
end component;

signal ramDataWr_q : std_logic_vector(15 DOWNTO 0);
signal ramDataRd_q : std_logic_vector(15 DOWNTO 0);
signal ramAddr : std_logic_vector(9 DOWNTO 0);
signal ramWea : std_logic_vector(0 DOWNTO 0);

signal data_q : std_logic_vector(31 downto 0);
signal aux : std_logic_vector(3 downto 0);

begin

memoria: ramMem 
    Port map (  clka => clk,
                wea =>ramWea,
                addra =>ramAddr,
                dina => ramDataWr_q,
                douta => ramDataRd_q);


aux <=  "0000" when aluCode_q = "0101" else
        "0001";


portAddr <= "0" when (pcData_q(20 downto 17) = "0000" xor aux = "0000") else
            "0" when data_q(20 downto 17) = "0100"  else
            "1" when data_q(20 downto 17) = "0101"  else 
            "1";

portWr <= portWr_aux when aluCode_q = "0100" and state = MOV  else
          portWr_aux when aluCode_q = "0101" and state = MOV  else
          (others => '0');
            


portWr_aux <= data_q(15 downto 0) when data_q(16) = '1' else
              ramDataRd_q;    


Memoria_seteo:process(clk)
begin
    if(rising_edge (clk)) then
        if rst = '1' then
            ramAddr  <= (others => '0');                 
        else
            ramAddr <= pcData_q(9 downto 0);         
        end if;
    end if;
end process;



ramDataWr_q  <=  aluAcc_q when aluCode_q = "0010" and state = MOV_mem  else
          portRd when aluCode_q = "0000" and state = MOV_mem  else
          portRd when aluCode_q = "0001" and state = MOV_mem  else
          (others => '0') when aluCode_q = "0011" and state = MOV_mem  else
          (others => '0');




program_counter: pc 
    Port map (  clk => clk, 
                rst => rst, 
                ena => pcEna_q, 
                pl => pcPl_q, 
                plAddr => pcPlAddr_q, 
                data => pcData_q);

pcPlAddr <= pcPlAddr_q;
pcEna <= pcEna_q;
pcPl <= pcPl_q;


Alu_unidad_control: alu 
    Port map(   clk => clk,
                rst => rst,
                ena => aluEna_q, 
                code => aluCode_q, 
                op => aluOp_q, 
                acc => aluAcc_q, 
                zero => aluZero_q, 
                overflow => aluOverflow_q,
                carryBorrow => aluCarryBorrow_q, 
                negative => aluNegative_q);

aluEna <= aluEna_q;
aluCode <= aluCode_q;
aluOp <= aluOp_q;
aluZero_q <= aluZero;

Estado:process(clk)
begin
    if(rising_edge (clk)) then
        if rst = '1' then
            state <= st_NOP;
        else
            data_q <= pcData_q;           
            state <= next_state;
            aluCode_q <= pcData_q(20 downto 17);
            if pcData_q(16) = '1' then
                aluOp_q <= pcData_q (15 downto 0);--LIT
            elsif pcDATA_q(22 downto 21) = "00" then--NOP
                aluOp_q <= (others => '0'); 
            else
                 aluOp_q <= ramDataRd_q;--dirección MEM                                 
            end if;
        end if;
    end if;
end process;

pcPl_q <= '1' when aluZero_q = '1'  and pcDATA_q(22 downto 21) = "10" and pcDATA_q(20 downto 17) = "0000"  else
          '1' when aluoverflow_q = '1' and  pcDATA_q(22 downto 21) = "10" and pcDATA_q(20 downto 17) = "0001" else
          '1' when pcData_q(20 downto 17) = "0100" and pcDATA_q(22 downto 21) = "10" else
          '1' when alucarryborrow_q = '1' and pcDATA_q(22 downto 21) = "10" and pcDATA_q(20 downto 17) = "0010"else
          '1' when alunegative = '1' and pcDATA_q(22 downto 21) = "10" and pcDATA_q(20 downto 17) = "0011" else
        '0';
    
 pcPlAddr_q <= pcData_q (15 downto 0); --when pcData_q(16) = '1' else
                --ramDataRd_q ;


 pcEna_q <= --'0' when pcData_q(20 downto 17) = "0000" and next_state = st_NOP and state = Mov_mem else --externer lectura del port
           '0' when  state = st_NOP and pcData_q(20 downto 17) = "0110" and pcData_q(16) = '0' and pcData_q(15 downto 0) = "0000000000000000" else
           --'0' when  next_state = Mov and state =  Mov_mem else
           '0' when  next_state = Mov and pcData_q(16) = '0' and pcData_q /= data_q else
           '0' when  next_state = st_JMP and (state = st_NOP or state = st_ALU or state = MOV_mem or state = MOV )  else
            '1'; 


salida: process (state,pcDATA_q)
begin

    case(state) is
        when st_NOP =>
                aluEna_q <= '0';  portWrEna <= '0';   ramWea <= "0";           -- pcEna_q <= '1'; 
        when st_ALU =>
                aluEna_q <= '1';  portWrEna <= '0';   ramWea <= "0";             
        when st_JMP =>
                aluEna_q <= '0';  portWrEna <= '0';   ramWea <= "0";               
        when MOV_mem =>
                aluEna_q <= '0';  portWrEna <= '0';   ramWea <= "1";     
        when MOV =>
                aluEna_q <= '0';  portWrEna <= '1';   ramWea <= "0";        
        when others =>                       
                aluEna_q <= '0';
                portWrEna <= '0';
                portWrEna <= '0';       
        end case;

end process;

logica: process(state,pcDATA_q)
begin

    next_state <= state;
    case(state) is
        when st_NOP =>
            if pcDATA_q(22 downto 21) = "01" then
                 next_state <= st_ALU;
            elsif pcDATA_q(22 downto 21) = "10" then
                next_state <= st_JMP;
            elsif pcDATA_q(22 downto 21) = "11" and (pcDATA_q(20 downto 17) = "0010" or pcDATA_q(20 downto 17) = "0001" or pcDATA_q(20 downto 17) = "0000" or pcDATA_q(20 downto 17) = "0011") then
                next_state <= MOV_mem;
            elsif pcDATA_q(22 downto 21) = "11" and (pcDATA_q(20 downto 17) = "0100" or pcDATA_q(20 downto 17) = "0101")then
                next_state <= MOV;             
            end if;
        when st_ALU =>
            if pcDATA_q(22 downto 21) = "00" then
                next_state <= st_NOP;
            elsif pcDATA_q(22 downto 21) = "10" then
                next_state <= st_JMP;
            elsif pcDATA_q(22 downto 21) = "11" and (pcDATA_q(20 downto 17) = "0010" or pcDATA_q(20 downto 17) = "0001" or pcDATA_q(20 downto 17) = "0000" or pcDATA_q(20 downto 17) = "0011") then
                next_state <= MOV_mem;
            elsif pcDATA_q(22 downto 21) = "11" and (pcDATA_q(20 downto 17) = "0100" or pcDATA_q(20 downto 17) = "0101")then
                next_state <= MOV;
            end if;
        when st_JMP =>
            if pcDATA_q(22 downto 21) = "00" then
                next_state <= st_NOP;
            elsif pcDATA_q(22 downto 21) = "01" then
                next_state <= st_ALU;
            elsif pcDATA_q(22 downto 21) = "11" and (pcDATA_q(20 downto 17) = "0010" or pcDATA_q(20 downto 17) = "0001" or pcDATA_q(20 downto 17) = "0000" or pcDATA_q(20 downto 17) = "0011") then
                next_state <= MOV_mem;
            elsif pcDATA_q(22 downto 21) = "11" and (pcDATA_q(20 downto 17) = "0100" or pcDATA_q(20 downto 17) = "0101")then
                next_state <= MOV;
            end if;
        when MOV =>
            if pcDATA_q(22 downto 21) = "00" then
                next_state <= st_NOP;
            elsif pcDATA_q(22 downto 21) = "01" then
                next_state <= st_ALU;
            elsif pcDATA_q(22 downto 21) = "10" then
                next_state <= st_JMP;
            elsif pcDATA_q(22 downto 21) = "11" and (pcDATA_q(20 downto 17) = "0010" or pcDATA_q(20 downto 17) = "0001" or pcDATA_q(20 downto 17) = "0000" or pcDATA_q(20 downto 17) = "0011") then
                next_state <= MOV_mem;
            end if;
         when MOV_mem =>
            if pcDATA_q(22 downto 21) = "00" then
                next_state <= st_NOP;
            elsif pcDATA_q(22 downto 21) = "01" then
                next_state <= st_ALU;
            elsif pcDATA_q(22 downto 21) = "10" then
                next_state <= st_JMP;
            elsif pcDATA_q(22 downto 21) = "11" and (pcDATA_q(20 downto 17) = "0100" or pcDATA_q(20 downto 17) = "0101")then
                next_state <= MOV;
            end if;  
        when others =>
             next_state <= st_NOP;
      end case;          
    
end process;


end Behavioral;
