library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity Latch_SR_NAND is
    Port (
        S : in STD_LOGIC;  -- Entrada Set
        R : in STD_LOGIC;  -- Entrada Reset
        Q : out STD_LOGIC; -- Saída Q
        Qn : out STD_LOGIC -- Saída complementada (Q')
    );
end Latch_SR_NAND;

architecture Behavioral of Latch_SR_NAND is
    signal N1, N2, Q_int, Qn_int : STD_LOGIC; -- Sinais intermediários
begin
    -- Implementação com NANDs
    N1 <= not (S and Qn_int); -- NAND 1
    N2 <= not (R and Q_int);  -- NAND 2
    Q_int <= N1;              -- Sinal interno de Q
    Qn_int <= N2;             -- Sinal interno de Q'

    -- Atribuir os sinais intermediários às saídas
    Q <= Q_int;
    Qn <= Qn_int;
end Behavioral;
