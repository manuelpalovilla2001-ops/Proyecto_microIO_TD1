library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
--FUNCAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA  
entity alu is
generic (DATA_BITS: integer := 16);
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
end alu;

architecture Behavioral of Alu is


component sumadorRestador

    Port( a: in std_logic_vector(DATA_BITS-1 downto 0);
          b: in std_logic_vector(DATA_BITS-1 downto 0);
          sat: in std_logic;
          cbin: in std_logic;
          ov_r: out std_logic;
          ov_s: out std_logic;
          res: out std_logic_vector(DATA_BITS-1 downto 0);
          sum: out std_logic_vector(DATA_BITS-1 downto 0);
          cout: out std_logic;
          bout: out std_logic);

end component;


component rotador 
    Port(entrada : in std_logic_vector(DATA_BITS downto 0);
         desplazamiento: in std_logic_vector(DATA_BITS-1 downto 0);
         salida: out std_logic_vector(DATA_BITS downto 0));        
end component;

signal acc_q_rot: std_logic_vector (DATA_BITS downto 0);
signal acc_q_rot_entrada: std_logic_vector (DATA_BITS downto 0);

signal acc_q: std_logic_vector (DATA_BITS-1 downto 0);
signal acc_suma: std_logic_vector (DATA_BITS-1 downto 0);
signal acc_resta: std_logic_vector (DATA_BITS-1 downto 0);

signal carry_q: std_logic;

signal carry_suma: std_logic;   
signal carry_resta: std_logic;
signal Carry_Borrow_In: std_logic;

signal satset: std_logic;

signal ov_suma: std_logic;   
signal ov_resta: std_logic;     

begin

Rotador_I: rotador 
    Port map (  entrada => acc_q_rot_entrada,
                desplazamiento => op,
                salida => acc_q_rot);
                 
sumadorRestador_I: sumadorRestador 
    Port map (  a => acc_q, 
                b => op,
                sat => satset, 
                cbin => Carry_Borrow_In,
                ov_r => ov_resta,
                ov_s => ov_suma, 
                res => acc_resta,
                sum => acc_suma, 
                cout=> carry_suma,
                bout => carry_resta);
             
acc_q_rot_entrada <= carry_q & acc_q;

process (clk)
begin 

    if rising_edge (clk) then
        if rst = '1' then
             
             acc_q <= (others => '0');
             carry_q <= '0';
             overflow <= '0';
             satset <= '0';
             
        elsif ena = '1' then
        
           if code = "0000" then
                acc_q <= acc_q and op;
           elsif code = "0001" then
                acc_q <= acc_q or op;
           elsif code = "0010" then
                acc_q <= acc_q xor op;                    
           elsif code = "0011" then
                acc_q <= acc_suma;
                carry_q <= carry_suma;--Con el carry es un poco extra o, entiendo que siempre se ense a tanto el carry/borrow out pero en la opcion de carry set se ense a el cambio del carry in
                overflow <= ov_suma;--Por que no hacer un carry/borrow in y out por separado ? 
           elsif code = "0100" then
                acc_q <= acc_resta;
                carry_q <= carry_resta;
                overflow <= ov_resta;
           elsif code = "0101" then
                 acc_q <= acc_q_rot(DATA_BITS-1 downto 0);                      
                carry_q <= acc_q_rot(DATA_BITS);   
           elsif code = "0110" then
                acc_q <= op;
           elsif code <= "0111" then --setcarry--
                carry_q <= op(0);
                Carry_Borrow_In <= op(0);--RECORDAR !!! el carry/borrow out se muestra en el resultado, NO en la operacion    
                                         --Cuando seteamos el carry en 0, sucede que a no queda en 1 por un ciclo de clock, por lo que la primera operacion tendra carry = 1 pero luego pasa a ser 0
           elsif code <= "1000" then --setsat--
                satset <= op(0);       
           end if;       
        end if;
    end if;
end process;

zero <= '1' when acc_q = "0000000000000000" else
            '0';
negative <= '1' when acc_q(DATA_BITS - 1)  = '1' else
            '0';

acc <= acc_q;

carryBorrow <= carry_q;               

end Behavioral;
