library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity stopWatch is
Generic (N: integer := 4);
    Port (  clk : in std_logic;
            rst : in std_logic;
            start : in std_logic;
            stop : in std_logic;
            salida: out std_logic_vector (N - 1 downto 0));
end stopWatch;

architecture Behavioral of stopWatch is


component myCntBiDir
    Generic(N: integer := 4); 
    Port ( clk : in std_logic;
           rst : in std_logic;
           ena : in std_logic;
           dir : in std_logic;
           q : out std_logic_vector (N-1 downto 0));
end component;

type state_type is(stA, stB, stC);
signal state, next_state: state_type;
signal salida_R : std_logic_vector(3 downto 0) ;
signal salida_s : std_logic_vector(3 downto 0) ;
signal salida_Cont : std_logic_vector(3 downto 0) ;
signal aux : std_logic_vector (1 downto 0);
signal rst_S : std_logic;
signal ena_S : std_logic;
begin

instA: myCntBiDir 
generic map(N=>N)
Port map ( clk => clk,
           rst => rst,--rst => rst_S,
           ena => ena_S,
           dir => '1',
           q => salida_Cont);


aux <= start & stop;
Estado:process(clk)
begin
    if(rising_edge (clk)) then
        if rst = '1' then
            state <= stA;
            salida_R <= (others=>'0');
        else
            state <= next_state;
            salida_R <= salida_Cont;
        end if;
    end if;
end process;

salida <= salida_Cont;

logicaSalida: process (state,aux)
begin

    case(state) is-- dir siempre 1
        when stA =>
            if aux = "10" then
--                rst_S <= '0';--reset = 0 y ena = 1
                ena_S <= '1';
                salida_Cont <= salida_Cont;
             elsif aux = "00" then   
--                rst_S <= '1';-- reset = 1
                ena_S <= '0';--podría ser cualquier cosa, total rst es 1
                salida_Cont <= salida_Cont;
            end if; 
        when stB =>
            if aux = "01" then
--                rst_S <= '0';-- ena = 0
                ena_S <= '0';
                salida_Cont <= salida_Cont;
             elsif aux = "00" then   
--                rst_S <= '0';--ena = 1
                ena_S <= '1';
                salida_Cont <= salida_Cont;
            end if; 
        when stC =>
            if aux = "10" then
                ena_S <= '1';-- ena = 1
                salida_Cont <= salida_Cont;
             elsif aux = "01" then 
--                rst_S <= '1';-- reset = 1
                salida_Cont <= (others=>'0');
             elsif aux = "00" then   
                ena_S <= '0';-- ena = 0
                salida_Cont <= salida_Cont;
            end if;        
        when others =>
                salida_Cont <= (others=>'0');-- reset = 1
      end case;         

end process;


logica: process(state,aux)
begin

    next_state <= state;
    case(state) is
        when stA =>
            if aux = "10" then
                next_state <= stB;
            elsif aux = "00" then   
                next_state <= stA;
            end if;
        when stB =>
            if aux = "01" then
                next_state <= stC;
            elsif aux = "00" then   
                next_state <= stB; 
            end if;
        when stC =>
            if aux = "10" then
                next_state <= stB;
            elsif aux = "01" then
                next_state <= stA;
            elsif aux = "00" then   
                next_state <= stC;
            end if;          
        when others =>
             next_state <= stA;
      end case;          
    
end process;

end Behavioral;