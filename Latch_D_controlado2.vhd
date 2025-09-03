library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity Latch_D_controlado2 is
    Port (
        D : in STD_LOGIC;        -- Entrada de Dados
        Enable : in STD_LOGIC;   -- Sinal de Controle (Enable)
        Q : out STD_LOGIC;       -- Saída Q
        Qn : out STD_LOGIC       -- Saída complementada (Q')
    );
end Latch_D_controlado2;

architecture Behavioral of Latch_D_controlado2 is
    signal Dn, S, R, Q_int, Qn_int : STD_LOGIC; -- Sinais intermediários
begin
    -- Porta NOT para inverter o sinal D
    Dn <= not D;

    -- Primeira e segunda NAND para gerar os sinais de Set e Reset
    S <= not (D and Enable);  -- Set: NAND de D e Enable
    R <= not (Dn and Enable); -- Reset: NAND de Dn e Enable

    -- Terceira e quarta NAND formando o Latch SR com feedback
    Q_int <= not (S and Qn_int);  -- Saída Q
    Qn_int <= not (R and Q_int);  -- Saída Q'

    -- Mapear os sinais internos para as saídas
    Q <= Q_int;
    Qn <= Qn_int;
end Behavioral;
