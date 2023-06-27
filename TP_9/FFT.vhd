library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity FFT is
    Port ( clk : in STD_LOGIC;
           rst : in STD_LOGIC;
           t : in STD_LOGIC;
           q : out STD_LOGIC);
end FFT;

architecture Behavioral of FFT is
signal q_s : std_logic;

begin
 
q <= q_s;

process(clk)
begin
    if(rising_edge (clk)) then
        if(rst = '1') then
        q_s <= '0';
        elsif( t = '1') then
        q_s <= not q_s;
        end if;
    end if;
    
end process;

end Behavioral;
