library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;
--NO OLVIDAR !!!!!!!!!
--EL CARRY/BORROW OUT ME SALE DESPLAZADO 1 CICLO DE CLOCK!!!!
--EL OVERFLOW ME SALE DESPLAZADO 1 CICLO DE CLOCK!!!!
--EN CONCLUSION TODO SE DESPLAZA GRACIAS AL REGISTRO (era obvio amigo)
--AL DETECTAR CARRY OUT PASA A USARSE COMO CARRY IN POR UNICA VEZ (ERROR?)

entity alu is
    generic (DATA_BITS: integer := 16);
    port (  clk : in std_logic;
            rst : in std_logic;
            ena : in std_logic;
            code: in std_logic_vector (3 downto 0);
            op : in std_logic_vector (DATA_BITS-1 downto 0);
            acc : out std_logic_vector (DATA_BITS-1 downto 0);
            zero : out std_logic;
            overflow : out std_logic;
            carryBorrow : out std_logic;
            negative : out std_logic);
end alu;

architecture Behavioral of alu is

component sumadorRestador is
    generic(N:integer:=4); 
    Port ( a : in std_logic_vector (N-1 downto 0);--Sumando
           b : in std_logic_vector (N-1 downto 0);--Sumando
           s_r : in std_logic;--"Seleccionador"
           cin : in std_logic;
           cout : out std_logic;
           ov : out std_logic;--Indicador de Overflow                      
           resultado : out std_logic_vector (N-1 downto 0));
    end component;

constant cero: std_logic_vector (DATA_BITS-1 downto 0) := (others => '0');-- Me ahorro el escribir 16 ceros

--ENTRADAS
    signal acc_q: std_logic_vector (DATA_BITS-1 downto 0);
    signal zero_q: std_logic;--
    signal sat_q: std_logic;
    signal carryBorrow_q: std_logic;
    signal overflow_q: std_logic;--ov_SR
    signal negative_q: std_logic;

--SALIDAS
    signal acc_d: std_logic_vector (DATA_BITS-1 downto 0):= (others => '0');--res_S
    signal zero_d: std_logic := '0';
    signal sat_d: std_logic := '0';
    signal carryBorrow_d: std_logic := '0';
    signal overflow_d: std_logic := '0';
    signal negative_d: std_logic := '0';

-----------------------------------------------------------------
signal rOv_s, sOv_s : std_logic;
signal carryOut_SR: std_logic;
signal a_s : unsigned(DATA_BITS+1 downto 0);
signal b_s : unsigned(DATA_BITS+1 downto 0);    
signal res_CIO : std_logic_vector(DATA_BITS+1 downto 0);--Guardo el resultado de la suma/resta con cin y cout
signal res_SR: std_logic_vector (DATA_BITS-1 downto 0);--Guardo el resultado del Sumador/Restador (Overflow)
signal res_S: std_logic_vector (DATA_BITS-1 downto 0);--Resultado con filtro de saturacion
-----------------------------------------------------------------   
signal rot_s: std_logic_vector (DATA_BITS downto 0);
signal CarryACC_s: std_logic_vector (DATA_BITS downto 0);
signal Des_S: std_logic_vector (DATA_BITS-1 downto 0);
 -----------------------------------------------------------------   

begin
-----------------------------------------------------------------
--  SUMA CON CARRY  --
b_s <=  unsigned('0' & acc_q & carryBorrow_q) when (code(0) = '1') else 
        unsigned('0' & acc_q & not(carryBorrow_q));
                
a_s <=  unsigned('0' & op & carryBorrow_q) when (code(0) = '1') else 
        unsigned('0' & op & carryBorrow_q);            

res_CIO <=    std_logic_vector(b_s + a_s) when (code(0) = '1') else 
              std_logic_vector(b_s - a_s);

carryOut_SR <= res_CIO (DATA_BITS + 1); 
res_SR <= res_CIO (DATA_BITS downto 1);

--  OVERFLOW  --
sOv_s <= (not(res_SR(DATA_BITS-1)) and op(DATA_BITS-1) and acc_q(DATA_BITS-1)) or (res_SR(DATA_BITS-1) and not (op(DATA_BITS-1)) and not (acc_q(DATA_BITS-1)));
rOv_s <= (not(res_SR(DATA_BITS-1)) and not (op(DATA_BITS-1)) and acc_q(DATA_BITS-1)) or (res_SR(DATA_BITS-1) and op(DATA_BITS-1) and not (acc_q(DATA_BITS-1)));

res_S <=    ('1',others => '0') when (overflow_d = '1' and res_SR(DATA_BITS-1) = '0' and sat_d = '1') else
            ('0',others => '1') when (overflow_d = '1' and res_SR(DATA_BITS-1) = '1' and sat_d = '1') else
            res_SR;
--overflow_q <=   sOv_s when (code(0) = '1') else 
--                rOv_s;
-----------------------------------------------------------------
-----------------------------------------------------------------
-- ROTADOR --
--OP de 16 a -16 sino explota--
Des_S <= op;
CarryACC_s <= carryOut_SR & res_SR;

rot_s <=    CarryACC_s(16-1 downto 0)&CarryACC_s(17-1) when Des_S=x"0001" else
            CarryACC_s(15-1 downto 0)&CarryACC_s(17-1 downto 16-1) when Des_S=x"0002" else
            CarryACC_s(14-1 downto 0)&CarryACC_s(17-1 downto 15-1) when Des_S=x"0003" else
            CarryACC_s(13-1 downto 0)&CarryACC_s(17-1 downto 14-1) when Des_S=x"0004" else
            CarryACC_s(12-1 downto 0)&CarryACC_s(17-1 downto 13-1) when Des_S=x"0005" else
            CarryACC_s(11-1 downto 0)&CarryACC_s(17-1 downto 12-1) when Des_S=x"0006" else
            CarryACC_s(10-1 downto 0)&CarryACC_s(17-1 downto 11-1) when Des_S=x"0007" else
            CarryACC_s(9-1 downto 0)&CarryACC_s(17-1 downto 10-1) when Des_S=x"0008" else
            CarryACC_s(8-1 downto 0)&CarryACC_s(17-1 downto 9-1) when Des_S=x"0009" else
            CarryACC_s(7-1 downto 0)&CarryACC_s(17-1 downto 8-1) when Des_S=x"000A" else
            CarryACC_s(6-1 downto 0)&CarryACC_s(17-1 downto 7-1) when Des_S=x"000B" else
                CarryACC_s(5-1 downto 0)&CarryACC_s(17-1 downto 6-1) when Des_S=x"000C" else
                CarryACC_s(4-1 downto 0)&CarryACC_s(17-1 downto 5-1) when Des_S=x"000D" else
                CarryACC_s(3-1 downto 0)&CarryACC_s(17-1 downto 4-1) when Des_S=x"000E" else
                CarryACC_s(2-1 downto 0)&CarryACC_s(17-1 downto 3-1) when Des_S=x"000F" else
                CarryACC_s(0)&CarryACC_s(17-1 downto 2-1) when Des_S=x"0010" else

                CarryACC_s(0)&CarryACC_s(17-1 downto 2-1) when Des_S=x"FFFF" else -- -1
                CarryACC_s(2-1 downto 0)&CarryACC_s(17-1 downto 3-1)when Des_S=x"FFFE" else -- -2
                CarryACC_s(3-1 downto 0)&CarryACC_s(17-1 downto 4-1)when Des_S=x"FFFD" else
                CarryACC_s(4-1 downto 0)&CarryACC_s(17-1 downto 5-1)when Des_S=x"FFFC" else
                CarryACC_s(5-1 downto 0)&CarryACC_s(17-1 downto 6-1)when Des_S=x"FFFB" else
                CarryACC_s(6-1 downto 0)&CarryACC_s(17-1 downto 7-1)when Des_S=x"FFFA" else
                CarryACC_s(7-1 downto 0)&CarryACC_s(17-1 downto 8-1)when Des_S=x"FFF9" else
                CarryACC_s(8-1 downto 0)&CarryACC_s(17-1 downto 9-1)when Des_S=x"FFF8" else
                CarryACC_s(9-1 downto 0)&CarryACC_s(17-1 downto 10-1)when Des_S=x"FFF7" else
                CarryACC_s(10-1 downto 0)&CarryACC_s(17-1 downto 11-1)when Des_S=x"FFF6" else
                CarryACC_s(11-1 downto 0)&CarryACC_s(17-1 downto 12-1)when Des_S=x"FFF5" else
                CarryACC_s(12-1 downto 0)&CarryACC_s(17-1 downto 13-1)when Des_S=x"FFF4" else
                CarryACC_s(13-1 downto 0)&CarryACC_s(17-1 downto 14-1)when Des_S=x"FFF3" else
                CarryACC_s(14-1 downto 0)&CarryACC_s(17-1 downto 15-1)when Des_S=x"FFF2" else
                CarryACC_s(15-1 downto 0)&CarryACC_s(17-1 downto 16-1)when Des_S=x"FFF1" else
                CarryACC_s(16-1 downto 0)&CarryACC_s(16)when Des_S=x"FFF0" else
                CarryACC_s;  
-----------------------------------------------------------------
    
    with (code) select
        acc_d <=    op and acc_q when "0000",
                    op or acc_q when "0001",
                    op xor acc_q when "0010",
                    res_S when "0011", --code(0)= 1 suma sino resta
                    res_S when "0100",--RESTA
                    rot_s when "0101",--ROTACION
                    op when "0110",--ACC=OP
--                    rot_s when "0111",--CARRYSET=OP
--                    rot_s when "1000",--SATSET=OP
                    acc_d when others;   
    
    with (code) select--No funciona usando el SumadorRestador
        overflow_d <=   sOv_s when "0011",--overflow_q when "0011",
                        rOv_s when "0100",
                        overflow_d when others;--'0' pero en los flags dice sin cambio
                            
    with (code) select
        negative_d <=   acc_d(DATA_BITS-1) when "0000",
                        acc_d(DATA_BITS-1) when "0001",
                        acc_d(DATA_BITS-1) when "0010",
                        acc_d(DATA_BITS-1) when "0011",
                        acc_d(DATA_BITS-1) when "0100",
                        acc_d(DATA_BITS-1) when "0101",
                        acc_d(DATA_BITS-1) when "0110",
                        negative_d when others;
                            
    with (code) select
        carryBorrow_d <=    carryOut_SR when "0011",--CarryOut
                            carryOut_SR when "0100",--BorrowOut
                            --carryOut_SR when "0101",--Rot
                            op(0) when "0111",
                            carryBorrow_d when others;--'0' pero en los flags dice sin cambio                        
    with (code) select
        sat_d <= (not sat_q) when "1000",
                     sat_d when others;                          

--    --overflow = 1 saturo
--    --Revisar bit de signo del resultado, si es positivo saturo a -; si es - saturo a +
--    acc_d <=    ('1',others => '0') when (overflow_q = '1' and acc_q(DATA_BITS-1) = '0' and sat_q = '1') else
--                ('0',others => '1') when (overflow_q = '1' and acc_q(DATA_BITS-1) = '1' and sat_q = '1') else
--                acc_q;                                                                                                     

    zero_d <= '1' when (acc_d = cero) else -- No usamos el del miniAlu porque al ejecutar el code "0110"
              '0';                         --la miniAlu tiene su propio resultado que puede o no dar 0 independientemente de lo que carguemos a acc_q       

Alu:process(clk)
begin
    if(rising_edge (clk)) then
        if rst = '1' then--Inicializamos todo en 0 porque sino se rompe todo
            acc_q <= (others=> '0');
            sat_q <= '0';
            zero_q <= '1';
            carryBorrow_q <= '0';
            overflow_q <= '0';
            negative_q <= '0';
        elsif ena = '1' then
            acc_q <= acc_d;
            sat_q <= sat_d;
            zero_q <= zero_d;
            carryBorrow_q <= carryBorrow_d;
            overflow_q <= overflow_d;
            negative_q <= negative_d;                                                                                                              
        end if;            
    end if;
end process;                                
            
acc <= acc_q;

overflow <= overflow_q;

carryBorrow <= carryBorrow_q;

negative <= negative_q;
   
zero <= zero_q;

end Behavioral;

--------------------------------------------------------------------------------------------------------------------------------

--case code is
--                when "0000" =>-- AND
--                    acc_S <= miniAlu_Res_S;
--                when "0001" =>--OR
--                    acc_S <= miniAlu_Res_S;
--                when "0010" =>--XOR
--                    acc_S <= miniAlu_Res_S;
--                when "0011" =>--SUMA CON CARRY IN Y CARRY OUT
--                    acc_S <= miniAlu_Res_S;
--                when "0100" =>--RESTA CON BORROW IN Y BORROW OUT
--                    acc_S <= miniAlu_Res_S;
--                when "0101" =>--Rotación con carry (op vale entre -16 y 16)
--                    acc_S <= miniAlu_Res_S;
--                when "0110" =>--Carga ACC con op
--                    acc_S <= op;
--                when "0111" =>--Setea el carry in en 1 ó 0 (La RAE indica que la "o" no se tilda más)
--                    carrySet <= op(0);
--                when "1000" =>--Sat pasa a ser 1 o 0 dependiendo de su valor anterior
--                    satSet <= not satSet;
--                when others =>
--                    acc_S <= acc_S;-- o le metemos others 0 ? Ni idea padre 
--            end case;                                                                                      


--Alu:process(clk)
--begin
--    if(rising_edge (clk)) then
--        if rst = '1' then
--            acc_S <= (others=> '0');
--        elsif ena = '1' then
--            case code is
--                when "0000" =>-- AND
--                    acc_S <= acc_S and op;
--                when "0001" =>--OR
--                    acc_S <= acc_S or op;
--                when "0010" =>--XOR
--                    acc_S <= acc_S xor op;
--                when "0011" =>--SUMA CON CARRY IN Y CARRY OUT
--                    acc_S <= acc_S xor op;
--                when "0100" =>--RESTA CON BORROW IN Y BORROW OUT
--                    acc_S <= acc_S xor op;
--                when others =>
--                            acc_S <= acc_S;-- o le metemos others 0 ? Ni idea padre 
--            end case;                                                                                      
--        end if;            
--    end if;
--end process;
