library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity uart is
    Generic (   baudRate : integer := 9600;
                sysClk : integer := 100000000;
                dataSize : integer := 8);
    Port (  clk : in std_logic;
            rst : in std_logic;
            dataWr : in std_logic;
            dataTx : in std_logic_vector (dataSize - 1 downto 0);
            ready : out std_logic;
            tx : out std_logic;
            dataRd : out std_logic;
            dataRx : out std_logic_vector (dataSize - 1 downto 0);
            rx : in std_logic);
end uart;

architecture Behavioral of uart is

component uartTx is
    Generic (   baudRate : integer := 9600;
                sysClk : integer := 100000000;
                dataSize : integer := 8);
    Port (  clk : in std_logic;
            rst : in std_logic;
            dataWr : in std_logic;--Señal que indica el inicio de la transmisión de los datos. Dura 1 pulso de clock
            dataTx : in std_logic_vector (dataSize - 1 downto 0);--Dato a transmitir
            ready : out std_logic;--Indica cuando el tx esta nuevamente disponible para transmitir. Dura 1 pulso de clock
            tx : out std_logic);--Salida
end component;

component uartRx is
    Generic (   baudRate : integer := 9600;
                sysClk : integer := 100000000;
                dataSize : integer := 8);
    Port (  clk : in std_logic;
            rst : in std_logic;
            dataRd : out std_logic;-- Indica cuando se recibío un dato.Dura un pulso de clk.
            dataRx : out std_logic_vector (dataSize - 1 downto 0);-- Es el dato recibido.
            rx : in std_logic);--Entrada de recepción.
end component;

begin
uartTx_I: uartTx
    Generic map (   baudRate=>baudRate,
                    sysClk=>sysClk,
                    dataSize=>dataSize)
    Port map (  clk => clk,
                rst => rst,
                dataWr => dataWr,
                dataTx => dataTx,
                ready => ready,
                tx => tx);

uartRx_I: uartRx
    Generic map (   baudRate=>baudRate,
                    sysClk=>sysClk,
                    dataSize=>dataSize)
    Port map (  clk => clk,
                rst => rst,
                dataRd => dataRd,
                dataRx => dataRx,
                rx => rx);
       
end Behavioral;
