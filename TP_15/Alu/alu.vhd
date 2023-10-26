
-- Engineer: 
-- 
-- Create Date: 12.10.2022 12:09:47
-- Design Name: 
-- Module Name: alu - Behavioral
-- Project Name: 
-- Target Devices: 
-- Tool Versions: 
-- Description: 
-- 
-- Dependencies: 
-- 
-- Revision:
-- Revision 0.01 - File Created
-- Additional Comments:
-- 
----------------------------------------------------------------------------------


library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity Alu is
generic (DATA_BITS: integer := 16);
    Port ( clk : in STD_LOGIC;
           rst : in STD_LOGIC;
           ena : in STD_LOGIC;
           code : in std_logic_vector (3 downto 0);
           op : in std_logic_vector (DATA_BITS-1 downto 0);
           acc : out STD_LOGIC_VECTOR (DATA_BITS-1 downto 0);
           zero : out STD_LOGIC;
           overflow : out STD_LOGIC;
           carryBorrow : out STD_LOGIC;
           negative : out STD_LOGIC);
end Alu;

architecture Behavioral of Alu is


component sumadorRestador

        Port (a: in STD_LOGIC_VECTOR(DATA_BITS-1 downto 0);
          b: in STD_LOGIC_VECTOR(DATA_BITS-1 downto 0);
          cbin: in STD_LOGIC;
          ov_r: out STD_LOGIC;
          ov_s: out STD_LOGIC;
          res: out STD_LOGIC_VECTOR(DATA_BITS-1 downto 0);
          sum: out STD_LOGIC_VECTOR(DATA_BITS-1 downto 0);
          cout: out STD_LOGIC;
          bout: out STD_LOGIC);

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
signal satset: std_logic;
signal ov_suma: std_logic;   
signal ov_resta: std_logic;     

begin


rotador_1: rotador Port map (entrada => acc_q_rot_entrada ,desplazamiento => op, salida => acc_q_rot); 
suma_y_resta: sumadorRestador Port map (a => acc_q, b => op, cbin => carry_q,ov_r => ov_resta,ov_s => ov_suma, res => acc_resta,sum => acc_suma, cout=> carry_suma,bout => carry_resta);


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
                    carry_q <= carry_suma;
                    overflow <= ov_suma;
               elsif code = "0100" then
                    acc_q <= acc_resta;
                    carry_q <= carry_resta;
                    overflow <= ov_resta;
               elsif code = "0101" then
               
                     acc_q <= acc_q_rot(DATA_BITS -1 downto 0);                      
                    carry_q <= acc_q_rot(DATA_BITS);   
                   
               elsif code = "0110" then
                    acc_q <= op;
                elsif code <= "0111" then --setcarry--
                    carry_q <= op(0);    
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





acc <= --"0111111111111111" when (overflow_q = '1' and satset = '1')  else
        acc_q;

carryBorrow <= carry_q; 

end Behavioral;
