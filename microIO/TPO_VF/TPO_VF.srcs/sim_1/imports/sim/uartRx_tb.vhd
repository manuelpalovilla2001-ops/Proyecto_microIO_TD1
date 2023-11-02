library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity uartRx_tb is
Generic (   baudRate : integer := 10000000;
            sysClk : integer := 100000000;
            dataSize : integer := 8);
end uartRx_tb;

architecture Behavioral of uartRx_tb is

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

signal dataWr : std_logic;
signal dataTx : std_logic_vector (dataSize - 1 downto 0);
signal ready : std_logic;
signal tx : std_logic;
--------------------------------------------------
component uartRx is
    Generic (   baudRate : integer := 10000000;
                sysClk : integer := 100000000;
                dataSize : integer := 8);
    Port (  clk : in std_logic;
            rst : in std_logic;
            dataRd : out std_logic;-- Indica cuando se recibío un dato.Dura un pulso de clk.
            dataRx : out std_logic_vector (dataSize - 1 downto 0);-- Es el dato recibido.
            rx : in std_logic);--Entrada de recepción.
end component;

signal rst : std_logic;
signal dataRd : std_logic;
signal dataRx : std_logic_vector (dataSize - 1 downto 0);
--------------------------------------------------        
signal clk : std_logic := '0';           
constant clk_period : time := 10 ns;
--------------------------------------------------
begin

uut1: uartTx
    Generic map (dataSize => dataSize)
    Port map ( clk => clk,
               rst => rst,
               dataWr => dataWr,
               dataTx  => dataTx,
               ready   => ready,              
               tx => tx);

uut2: uartRx
    Generic map (dataSize => dataSize)
    Port map ( clk => clk,
               rst => rst,
               dataRd => dataRd,
               dataRx  => dataRx,
               rx => tx);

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

dataTx <= "01110010";
dataWr <= '0';

wait until falling_edge(rst);

wait for 75 ns;

wait until rising_edge(clk);
dataWr <= '1';

wait until rising_edge(clk);
dataWr <= '0';

wait for 1500 ns;
dataTx <= "10000111";

wait until rising_edge(clk);
dataWr <= '1';

wait until rising_edge(clk);
dataWr <= '0';

wait for 1500 ns;
dataTx <= "01010101";

wait until rising_edge(clk);
dataWr <= '1';

wait until rising_edge(clk);
dataWr <= '0';

wait;
    
end process;

end Behavioral;
