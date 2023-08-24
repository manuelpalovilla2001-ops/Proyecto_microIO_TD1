library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity FFT_N_tb is
Generic (N : integer := 4);
end FFT_N_tb;

architecture Behavioral of FFT_N_tb is
component FFT_N is
Generic (N : integer := 4);
Port (  clk : in std_logic;
        rst : in std_logic;
        ena : in std_logic;
        t : in std_logic_vector (N - 1 downto 0);
        q : out std_logic_vector (N - 1 downto 0));
end component;
    
    signal rst : std_logic;
    signal ena : std_logic;
    signal t : std_logic_vector (N - 1 downto 0);
    signal q : std_logic_vector (N - 1 downto 0);

-- Clk --
signal clk : std_logic := '0';
constant clk_period : time := 10 ns;

begin

uut: FFT_N
    Generic map (N=>N)
    PORT MAP(
        clk => clk,
        rst => rst,
        ena => ena,
        t => t,
        q => q
    );

clk_process :process
begin
    clk <= '0';     wait for clk_period/2;
    clk <= '1';     wait for clk_period/2;
end process;

-- Reset process --
resetProc :process
begin      
    rst <= '1';     wait for 50 ns;
    rst <= '0';     wait;
end process;

stim_proc: process
begin--Me encargo de las entradas

    ena <= '1'; t <= (others => '0'); wait for 100 ns;
    ena <= '1'; t <= (others => '1'); wait for 100 ns;
    ena <= '1'; t <= "0001"; wait for 100 ns;
    ena <= '1'; t <= "0010"; wait for 100 ns;
    ena <= '1'; t <= "0011"; wait for 100 ns;
    ena <= '1'; t <= "0100"; wait for 100 ns;
    ena <= '1'; t <= "0101"; wait for 100 ns;
    ena <= '1'; t <= "0110"; wait for 100 ns;
    ena <= '1'; t <= "0111"; wait for 100 ns;
    ena <= '1'; t <= "1000"; wait for 100 ns;
    
    ena <= '1'; t <= "1001"; wait for 100 ns;
    ena <= '1'; t <= "1010"; wait for 100 ns;
    ena <= '1'; t <= "1011"; wait for 100 ns;
    ena <= '1'; t <= "1100"; wait for 100 ns;
    ena <= '1'; t <= "1101"; wait for 100 ns;
    ena <= '1'; t <= "1110"; wait for 100 ns;
    ena <= '1'; t <= "1111"; wait for 100 ns;

end process;

end Behavioral;
