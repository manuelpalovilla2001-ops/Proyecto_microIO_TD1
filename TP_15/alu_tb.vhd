library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity alu_tb is
Generic (DATA_BITS: integer := 4);--16
end alu_tb;

architecture Behavioral of alu_tb is

component alu is
    Generic (DATA_BITS: integer := 4);--16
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
        ena <= '0'; code <= "0000"; op <= (others=> '0');
        wait until falling_edge (rst);
        ena <= '1';   
--        -- AND --
--        code <= "0000";
--        ena <= '1'; 
--        op <= X"A"; wait for 100 ns;--1
--        op <= X"3"; wait for 100 ns;--1
--        op <= X"5"; wait for 100 ns;--1 
--        -- OR --
--	    code <= "0001";
--        op <= X"1"; wait for 100 ns;--1
--        op <= X"5"; wait for 100 ns;--1
--        op <= X"0"; wait for 100 ns;--1
--        -- XOR --
--        code <= "0010";
--        op <= X"F"; wait for 100 ns;--1
--        op <= X"5"; wait for 100 ns;--1
--        op <= X"0"; wait for 100 ns;--1
--        -- CARGAR ACC --
--        code <= "0110";
--        op <= X"5"; wait for 100 ns;-- Suma 1
--        -- SETCARRY --
--        code <= "0111"; wait for 100 ns;-- Carry = 1
        -- SUMA --     
        code <= "0011";
        op <= X"1"; wait for 50 ns;--1
        op <= X"1"; wait for 50 ns;--1
--        -- SETSAT --
        code <= "1000";
        wait for clk_period/2;
        -- SUMA --     
        code <= "0011";
        op <= X"1"; wait for 50 ns;--1
        op <= X"7"; wait for 50 ns;--1
--        -- SETSAT --
        code <= "1000";
        wait for clk_period/2; 
        -- SUMA --     
        code <= "0011";
        op <= X"1"; wait for 50 ns;--1
        op <= X"7"; wait for 50 ns;--1               
--        -- RESTA --
--        code <= "0100";
--        op <= X"1"; wait for 100 ns;--1
--        op <= X"1"; wait for 100 ns;--1

--        -- ROTACIÓN --
--        code <= "0100";
--        ena <= '1'; op <= "0000000000000001"; wait for 100 ns;-- Suma 1

        -- CARGAR ACC --
--        code <= "0110";
--        ena <= '1'; op <= "0000000000000011"; wait for 100 ns;-- Suma 1
        
--        -- SETCARRY --
--        code <= "0111";
--        wait for 100 ns;-- Carry = 1
        
        -- RESTA --
--        code <= "0100";
--        ena <= '1'; op <= "0000000000000001"; wait for 100 ns;-- Resta 1

----        -- SUMA --        
----        code <= "0011";
----        ena <= '1'; op <= "0000000000000001"; wait for 100 ns;-- Suma 1
--        -- CARGAR ACC --
--        code <= "0110";
--        ena <= '1'; op <= ('0',others => '1'); wait for 100 ns;-- ACC =32767
--        -- SUMA --        
--        code <= "0011";
--        ena <= '1'; op <= "0000000000000001"; wait for 100 ns;-- Suma 1
--        wait;
--        -- SUMA --        
--        code <= "0011";
--        ena <= '1'; op <= "0000000000000001"; wait for 100 ns;-- Suma 1
--        wait;
--        -- SETSAT --
--        code <= "1000";
--        wait for clk_period/2;
--        -- SUMA --        
--        code <= "0011";
--        ena <= '1'; op <= "0000000000000001"; wait for 100 ns;-- Suma 1
        wait;
end process;

end Behavioral;
