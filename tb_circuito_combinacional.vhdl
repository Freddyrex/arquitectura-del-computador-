library IEEE;
use IEEE.STD_LOGIC_1164.ALL;


entity Tb_circuito_combinatorio is
--  Port ( );
end Tb_circuito_combinatorio;

architecture Behavioral of Tb_circuito_combinatorio is

 component Circuito_combinatorio 
        Port ( A_1  : in  STD_LOGIC;
               A_2  : in  STD_LOGIC;
               B_1  : in  STD_LOGIC;
               B_2  : in  STD_LOGIC;
               D_1  : in  STD_LOGIC;
               E_out : out STD_LOGIC);
    end component;

    
    -- Entradas
    signal A_1_s  : STD_LOGIC ;
    signal A_2_s  : STD_LOGIC ;
    signal B_1_s  : STD_LOGIC ;
    signal B_2_s  : STD_LOGIC ;
    signal D_1_s  : STD_LOGIC ;

    -- Salida
    signal E_out_s : STD_LOGIC;

begin

  
    DUT: Circuito_combinatorio 
        port map ( 
            A_1  => A_1_s,
            A_2  => A_2_s,
            B_1  => B_1_s,
            B_2  => B_2_s,
            D_1  => D_1_s,
            E_out => E_out_s
        );
process
begin
A_1_s <= '0';
A_2_s <= '0';
B_1_s <= '0';
B_2_s <= '0';
D_1_s <= '0';
wait for 10ns;
A_1_s <= '1';
A_2_s <= '1';
wait for 20ns;
B_1_s <= '0';
B_2_s <= '0';

wait;
end process;
end Behavioral;




