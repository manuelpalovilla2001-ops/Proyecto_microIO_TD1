library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity pc_tb is
    Generic(DATA_BITS : integer := 10);--10 como messi
end pc_tb;

architecture Behavioral of pc_tb is

component pc is
    Generic ( DATA_BITS : integer := 10);--Yo lo cambio a 10
    Port (  clk : in std_logic;         
            rst : in std_logic;
            ena : in std_logic;
            pl : in std_logic;
            plAddr : in std_logic_vector (DATA_BITS - 1 downto 0);
            data: out std_logic_vector (31 downto 0));
end component;

    signal clk      : std_logic := '0';
    signal rst      : std_logic;
    signal ena      : std_logic;
    signal pl       : std_logic;
    signal plAddr   : std_logic_vector (DATA_BITS - 1 downto 0);
    signal data     : std_logic_vector (31 downto 0);
        
    constant clk_period : time := 10 ns;

begin

uut: pc
    Port map ( clk => clk,
               rst => rst,
               ena => ena,
               pl => pl,
               plAddr => plAddr,
               data => data
           );

clkProc :process
begin
    clk <= '0';     wait for clk_period/2;
    clk <= '1';     wait for clk_period/2;
end process;

resetProc :process
begin      
    rst <= '1';     wait for 50 ns;
    rst <= '0';     wait;
end process;

stimProc :process
begin
        pl <= '0'; plAddr <= "0000000001"; ena <= '0';
        wait until falling_edge (rst);
              
        wait until rising_edge (clk);
        ena <= '1';  wait for 100 ns;
        pl <= '1';  wait for 100 ns;
        pl <= '0';
        wait;
end process;

end Behavioral;
