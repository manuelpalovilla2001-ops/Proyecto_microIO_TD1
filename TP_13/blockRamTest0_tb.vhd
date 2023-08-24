library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity blockRamTest0_tb is
--  Port ( );
end blockRamTest0_tb;

architecture Behavioral of blockRamTest0_tb is

component blockRamTest0
    port (
        clka : in std_logic;
        wea : in std_logic_vector(0 DOWNTO 0);
        addra : in std_logic_vector(9 DOWNTO 0);
        dina : in std_logic_vector(15 DOWNTO 0);
        douta : out std_logic_vector(15 DOWNTO 0)
    );
end component;
    
    signal wea:std_logic_vector (0 downto 0);
    signal addra: std_logic_vector (9 downto 0);
    signal dina: std_logic_vector (15 downto 0);
    signal douta: std_logic_vector (15 downto 0);
    signal clk: std_logic;
    constant clk_period : time := 10 ns;--10000 ps
    
begin

uut : blockRamTest0
    PORT MAP(
        clka => clk,
        wea => wea,
        addra => addra,
        dina => dina,
        douta => douta
    );
    
clk_process :process
begin
    clk <= '0'; wait for clk_period/2;
    clk <= '1'; wait for clk_period/2;
end process;

enaProc :process
begin

    wea <= "0";
    dina <= (others => '0');
    addra <= "00" & X"00";
    wait until rising_edge (clk);
    wait until rising_edge (clk);
    addra <= "00" & X"01";
    wait until rising_edge (clk);
    wait until rising_edge (clk);
    addra <= "00" & X"02";
    wait until rising_edge (clk);
    wait until rising_edge (clk);
    addra <= "00" & X"03";
    wait until rising_edge (clk);
    wait until rising_edge (clk);
    addra <= "00" & X"04";

    wait until rising_edge (clk);
    wait until rising_edge (clk);
    -----
    wea <= "1";
    wait until rising_edge (clk);
    wea <= "0";
    wait until rising_edge (clk);
    wea <= "1";
    addra <= "00" & X"05"; 
    dina <= X"15B3";--este es dudoso
    wait until rising_edge (clk);
    wea <= "0";
    addra <= "00" & X"04";
    dina <= (others => '0');
    wait;
end process;

end Behavioral;
