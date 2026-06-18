library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity Alu is
    Port (
        A, B     : in  STD_LOGIC_VECTOR(63 downto 0); -- Entradas
        ALU_Sel  : in  STD_LOGIC_VECTOR(3 downto 0);  -- Selector de operación
        Cin      : in  std_logic;                     -- Acarreo de entrada
        ALU_Out  : out STD_LOGIC_VECTOR(127 downto 0);-- Resultado
        Carryout : out std_logic;                     -- Acarreo de salida
        A_gt_B   : out std_logic;                     -- A > B
        A_eq_B   : out std_logic;                     -- A = B
        A_lt_B   : out std_logic                      -- A < B
    );
end Alu;

architecture Behavioral of Alu is
    signal ALU_Result : STD_LOGIC_VECTOR(127 downto 0);
    signal tmp_sum    : UNSIGNED(64 downto 0);
begin
    process(A, B, ALU_Sel, Cin)
        variable a_unsigned : unsigned(63 downto 0);
        variable b_unsigned : unsigned(63 downto 0);
        variable result128  : unsigned(127 downto 0);
        variable carry_bit  : std_logic := '0';
    begin
        -- Inicialización
        a_unsigned := unsigned(A);
        b_unsigned := unsigned(B);
        carry_bit := '0';
        A_gt_B <= '0';
        A_eq_B <= '0';
        A_lt_B <= '0';
        result128 := (others => '0');

        case ALU_Sel is
            -- 0000: INC (A + 1)
            when "0000" =>
                result128 := resize(a_unsigned + 1, 128);

            -- 0001: ADC (A + B + Cin)
            when "0001" =>
                tmp_sum := resize(a_unsigned, 65) + resize(b_unsigned, 65) + to_unsigned(to_integer(unsigned(Cin)), 65);
                result128 := resize(tmp_sum(63 downto 0), 128);
                carry_bit := tmp_sum(64);

            -- 0010: SBB (A - B - Cin)
            when "0010" =>
                result128 := resize(a_unsigned - b_unsigned - to_unsigned(to_integer(unsigned(Cin)), 64), 128);

            -- 0011: DEC (A - 1)
            when "0011" =>
                result128 := resize(a_unsigned - 1, 128);

            -- 0100: AND lógico
            when "0100" =>
                result128 := resize(a_unsigned and b_unsigned, 128);

            -- 0101: OR lógico
            when "0101" =>
                result128 := resize(a_unsigned or b_unsigned, 128);

            -- 0110: XOR lógico
            when "0110" =>
                result128 := resize(a_unsigned xor b_unsigned, 128);

            -- 0111: NOT A
            when "0111" =>
                result128 := resize(not a_unsigned, 128);

            -- 1000: Multiplicación
            when "1000" =>
                result128 := resize(a_unsigned * b_unsigned, 128);

            -- 1001: Comparación
            when "1001" =>
                if a_unsigned > b_unsigned then
                    A_gt_B <= '1';
                elsif a_unsigned = b_unsigned then
                    A_eq_B <= '1';
                else
                    A_lt_B <= '1';
                end if;

            -- 1010: NAND
            when "1010" =>
                result128 := resize(not (a_unsigned and b_unsigned), 128);

            -- 1011: NOR
            when "1011" =>
                result128 := resize(not (a_unsigned or b_unsigned), 128);

            -- 1100: Complemento de A
            when "1100" =>
                result128 := resize(not a_unsigned, 128);

            -- 1101: Complemento de B
            when "1101" =>
                result128 := resize(not b_unsigned, 128);

            -- 1110: Complemento a 2 de A (NOT A + 1)
            when "1110" =>
                result128 := resize((not a_unsigned) + 1, 128);

            -- 1111: Complemento a 2 de B (NOT B + 1)
            when "1111" =>
                result128 := resize((not b_unsigned) + 1, 128);

            when others =>
                result128 := (others => '0');
        end case;

        ALU_Result <= std_logic_vector(result128);
        Carryout <= carry_bit;
    end process;

    ALU_Out <= ALU_Result;
end Behavioral;
