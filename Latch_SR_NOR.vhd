library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity Latch_SR_NOR is
    Port (
        S : in STD_LOGIC;  -- Entrada Set
        R : in STD_LOGIC;  -- Entrada Reset
        Q : out STD_LOGIC; -- Saída Q
        Qn : out STD_LOGIC -- Saída complementada (Q')
    );
end Latch_SR_NOR;

architecture Behavioral of Latch_SR_NOR is
    signal Q_int, Qn_int : STD_LOGIC; -- Sinais intermediários
begin
    -- Implementação com NORs
    Q_int <= not (S or Qn_int); -- NOR 1
    Qn_int <= not (R or Q_int); -- NOR 2

    -- Atribuir os sinais intermediários às saídas
    Q <= Q_int;
    Qn <= Qn_int;
end Behavioral;
