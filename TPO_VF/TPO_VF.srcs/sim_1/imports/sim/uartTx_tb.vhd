library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity uartTx_tb is
Generic (   baudRate : integer := 10000000;--100 ns
            sysClk : integer := 100000000;--10 ns
            dataSize : integer := 8);
end uartTx_tb;
architecture Behavioral of uartTx_tb is

component uartTx is
Generic (   baudRate : integer := 10000000;
            sysClk : integer := 100000000;
                dataSize : integer := 8);
    Port (  clk : in std_logic;
            rst : in std_logic;
            dataWr : in std_logic;--Señal que indica el inicio de la transmisión de los datos. Dura 1 pulso de clock
            dataTx : in std_logic_vector (dataSize - 1 downto 0);--Dato a transmitir
            ready : out std_logic;--Indica cuando el tx esta nuevamente disponible para transmitir. Dura 1 pulso de clock
            tx : out std_logic);--Salida
end component;

signal rst : std_logic;
signal dataWr : std_logic;
signal dataTx : std_logic_vector (dataSize - 1 downto 0);
signal ready : std_logic;
signal tx : std_logic;
            
signal clk : std_logic := '0';           
constant clk_period : time := 10 ns;

begin
uut: uartTx
    Generic map (dataSize => dataSize)
    Port map ( clk => clk,
               rst => rst,
               dataWr => dataWr,
               dataTx  => dataTx,
               ready   => ready,              
               tx => tx);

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

stim_proc: process
begin
    dataWr <= '0'; dataTx <= (others=>'0'); wait for 60 ns;
    
	dataTx <= "01010101"; wait for 100 ns;
	dataWr <= '1'; wait for clk_period; 
	dataWr <= '0';	
	
--    wait for 1000*clk_period;--Con M = 100
    wait for 100*clk_period;
	
    dataTx <= "00001011"; wait for 100 ns;
	dataWr <= '1'; wait for clk_period; 
	dataWr <= '0';
	
    wait for 100*clk_period;
	
    dataTx <= "01001101"; wait for 100 ns;
	dataWr <= '1'; wait for clk_period; 
	dataWr <= '0';
	
	wait;
    
end process;

end Behavioral;