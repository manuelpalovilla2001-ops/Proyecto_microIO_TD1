library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity myAndN_tb is
Generic (N : integer := 4);
end myAndN_tb;

architecture Behavioral of myAndN_tb is
component myAndN is
Generic (N : integer := 4);
Port (  a : in std_logic_vector (N-1 downto 0);
        y : out std_logic);
end component;

    signal a : std_logic_vector (N-1 downto 0);
    signal y : std_logic;
            
begin

uut: myAndN
    Generic map (N=>N)
    PORT MAP(
        a => a,
        y => y
    );

stim_proc: process
begin--Me encargo de las entradas

    a <= "0000";	wait for 100 ns;
	a <= "0001";	wait for 100 ns;
	a <= "0010";	wait for 100 ns;
	a <= "0011";	wait for 100 ns;
	
	a <= "0100";	wait for 100 ns;
	a <= "0101";	wait for 100 ns;
	a <= "0110";	wait for 100 ns;
	a <= "0111";	wait for 100 ns;

	a <= "1000";	wait for 100 ns;
	a <= "1001";	wait for 100 ns;
	a <= "1010";	wait for 100 ns;
	a <= "1011";	wait for 100 ns;
	
	a <= "1100";	wait for 100 ns;
	a <= "1101";	wait for 100 ns;
	a <= "1110";	wait for 100 ns;
	a <= "1111";	wait for 100 ns;


end process;

end Behavioral;
