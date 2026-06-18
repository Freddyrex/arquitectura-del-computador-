library IEEE;
use IEEE.STD_LOGIC_1164.ALL;


entity Circuito_combinatorio is
--  Port ( );
Port ( A_1 : in  STD_LOGIC;
       A_2 : in  STD_LOGIC;
       B_1 : in  STD_LOGIC;
       B_2 : in  STD_LOGIC;
       D_1 : in std_logic;
       E_out : out STD_LOGIC);

end Circuito_combinatorio;

architecture Behavioral of Circuito_combinatorio is

signal A_out: std_logic;
signal B_out: std_logic;
signal C_out: std_logic; 


begin

A_out <= (A_1 and A_2);
B_out <= (B_1 and B_2);
C_out <= (B_2 and not D_1);
E_out <= (A_out or B_out or C_out);
end Behavioral;