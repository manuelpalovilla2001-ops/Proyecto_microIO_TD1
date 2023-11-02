library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity alu_tb is
Generic (DATA_BITS: integer := 16);--16 o 4
end alu_tb;

architecture Behavioral of alu_tb is

component alu is
    Generic (DATA_BITS: integer := 16);--16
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
end component;

signal rst : std_logic;
signal ena : std_logic;
signal code   : std_logic_vector (3 downto 0);
signal op : std_logic_vector (DATA_BITS-1 downto 0);
signal acc : std_logic_vector (DATA_BITS-1 downto 0);
signal zero : std_logic;
signal overflow : std_logic;
signal carryBorrow : std_logic;
signal negative : std_logic;
            
signal clk : std_logic := '0';           
constant clk_period : time := 10 ns;

begin

uut: alu
    Generic map (DATA_BITS => DATA_BITS)
    Port map ( clk => clk,
               rst => rst,
               ena => ena,
               code  => code,
               op   => op,
               acc => acc,
               zero => zero,
               overflow => overflow,
               carryBorrow  => carryBorrow,
               negative => negative);

clk_process :process
begin
    clk <= '1';     wait for clk_period/2;
    clk <= '0';     wait for clk_period/2;
end process;

resetProc :process
begin      
    rst <= '1';     wait for 50 ns;
    rst <= '0';     wait;
end process;

stimProc :process
begin--Me parece que ena = 1 puede hacerse una vez, pero me da miedo tocarlo xd          
        ena <= '0'; code <= "0000"; op <= X"0000";
        wait until falling_edge (rst);
        
        code <= "0011"; op <= X"0001"; wait until rising_edge (clk); 
        ena <= '1';   wait until rising_edge (clk);    ena <= '0';
        wait for 50 ns;
        code <= "0011"; op <= X"7FFF"; wait until rising_edge (clk); 
        ena <= '1';   wait until rising_edge (clk);    ena <= '0';
        wait for 50 ns;
        wait;
------------------------------------------------------------------        
                -- CARGAR ACC --
        code <= "0110";
        op <= X"7FFF"; wait for 50 ns;--1
                -- SUMA --     
        code <= "0011";
        op <= X"0000"; wait for 50 ns;--1
        op <= X"0001"; wait for 50 ns;--1
------------------------------------------------------------------        
--        -- AND --
--        code <= "0000";
--        ena <= '1'; 
--        op <= "1110000000000000"; wait for 50 ns;--1
--        op <= "0001110000000000"; wait for 50 ns;--1
--        op <= "0000001110000000"; wait for 50 ns;--1 
--        -- OR --
--	    code <= "0001";
--        op <= "1110000000000000"; wait for 50 ns;--1
--        op <= "0001110000000000"; wait for 50 ns;--1
--        op <= "0000001110000000"; wait for 50 ns;--1
--        -- XOR --
--        code <= "0010";
--        op <= "1110000000000000"; wait for 50 ns;--1
--        op <= "0001110000000000"; wait for 50 ns;--1
--        op <= "0000001110000000"; wait for 50 ns;--1
               
--        -- SUMA --     
--        code <= "0011";
--        op <= "0111111111111111"; wait for 50 ns;--1
--        op <= "1000000000000000"; wait for 50 ns;--1               
--        -- RESTA --
--        code <= "0100";
--        op <= "1000000000000000"; wait for 50 ns;--1               
--        op <= "0111111111111111"; wait for 50 ns;--1
------------------------------------------------------------------
--        -- SUMA --     
--        code <= "0011";
--        op <= "0111111111111111"; wait for 50 ns;--1

--        -- SETSAT --
--        code <= "1000";
--        wait for clk_period/2;
         
--        -- CARGAR ACC --
--        code <= "0110";
--        op <= "0111111111111111"; wait for 50 ns;
        
--        -- SUMA --     
--        code <= "0011";
--        op <= "0000000000000001"; wait for 50 ns;--1
        
--        -- CARGAR ACC --
--        code <= "0110";
--        op <= "1000000000000000"; wait for 50 ns;
        
--        -- RESTA --
--        code <= "0100";
--        op <= "0000000000000001"; wait for 50 ns;--1                       
------------------------------------------------------------------     
--        -- SUMA --     
--        code <= "0011";
--        op <= "0000000000000001"; wait for 50 ns;--1

--        -- RESTA --
--        code <= "0100";
--        op <= "0000000000000001"; wait for 50 ns;--1

--        -- SETCARRY --
--        code <= "0111";
--        wait for clk_period;

--        -- SUMA --     
--        code <= "0011";
--        op <= "0000000000000001"; wait for 50 ns;--1

--        -- RESTA --
--        code <= "0100";
--        op <= "0000000000000001"; wait for 50 ns;--1
        
--        -- CARGAR ACC --
--        code <= "0110";
--        op <= "0000000000000010"; wait for 50 ns;
        
--        -- SETCARRY --
--        code <= "0111";
--        wait for clk_period;

--        -- SUMA --     
--        code <= "0011";
--        op <= "0000000000000001"; wait for 50 ns;--1

--        -- RESTA --
--        code <= "0100";
--        op <= "0000000000000001"; wait for 50 ns;--1
------------------------------------------------------------------   
--        -- CARGAR ACC --
--        code <= "0110";
--        op <= x"0001"; wait for 50 ns;
        
--        -- SETCARRY --
--        code <= "0111";
--        wait for clk_period;        
        
--        -- ROTACION --
--        code <= "0101";
--        op <= x"0000"; wait for 100 ns;    
--        op <= x"0001"; wait for 100 ns;        

------------------------------------------------------------------   
        wait;
end process;

end Behavioral;