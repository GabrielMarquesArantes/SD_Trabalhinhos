library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity Latch_JK is
    Port (
        J : in STD_LOGIC;  -- Entrada 
        K : in STD_LOGIC;  -- Entrada 
        Q : out STD_LOGIC; -- Saída Q
        Qn : out STD_LOGIC -- Saída complementada (Q')
    );
end Latch_JK;

architecture Behavioral of Latch_JK is
    signal Q_int1, Qn_int1, Q_int2, Qn_int2 : STD_LOGIC; -- Sinais intermediários
begin
    -- Implementação com NORs
    Q_int1 <= not(J and Qn_int2); -- 
    Qn_int1 <= not(K and Q_int2); -- 
	 Q_int2 <= not(Q_int1 and Qn_int2); --
	 Qn_int2 <= not(Q_int2 and Qn_int1); --

    -- Atribuir os sinais intermediários às saídas
    Q <= Q_int2;
    Qn <= Qn_int2;
end Behavioral;
