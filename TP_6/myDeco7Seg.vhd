library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity myDeco7Seg is
  Port (entrada:in std_logic_vector (3 downto 0);
        a, b, c, d, e, f, g:out std_logic);
end myDeco7Seg;

architecture Behavioral of myDeco7Seg is

begin
        with entrada select 
            a<= '0' when "0001",
                '0' when "0100",
                '0' when "1011",
                '0' when "1101",
                '1' when others;
        with entrada select
            b<= '0' when "0101",
                '0' when "0110",
                '0' when "1011",
                '0' when "1100",
                '0' when "1110",
                '0' when "1111",
                '1' when others;
        with entrada select
            c<= '0' when "0010",
                '0' when "1100",
                '0' when "1110",
                '0' when "1111",
                '1' when others;
        with entrada select
            d<= '0' when "0001",
                '0' when "0100",
                '0' when "0111",
                '0' when "1010",
                '0' when "1111",
                '1' when others;
        with entrada select
            e<= '0' when "0001",
                '0' when "0011",
                '0' when "0100",
                '0' when "0101",
                '0' when "0111",
                '0' when "1001",
                '1' when others;
        with entrada select
            f<= '0' when "0001",
                '0' when "0010",
                '0' when "0011",
                '0' when "0111",
                '0' when "1101",
                '1' when others;
        with entrada select
            g<= '0' when "0000",
                '0' when "0001",
                '0' when "0111",
                '1' when others;                                                         
end Behavioral;
