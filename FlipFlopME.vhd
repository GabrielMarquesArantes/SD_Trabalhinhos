library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity FlipFlopME is
    Port (
        D : in STD_LOGIC;        -- Entrada de Dados
        Clock : in STD_LOGIC;    -- Sinal de Clock
        Q : out STD_LOGIC;       -- Saída Q
        Qn : out STD_LOGIC       -- Saída complementada (Q')
    );
end FlipFlopME;

architecture Behavioral of FlipFlopME is
    signal Mestre_Q : STD_LOGIC := '0'; -- Estado do latch mestre
    signal Escravo_Q : STD_LOGIC := '0'; -- Estado do latch escravo
begin
    -- Processo para o latch mestre
    process (Clock)
    begin
        if falling_edge(Clock) then -- Mestre ativa na borda de descida
            Mestre_Q <= D; -- Captura o valor de D
        end if;
    end process;

    -- Processo para o latch escravo
    process (Clock)
    begin
        if rising_edge(Clock) then -- Escravo ativa na borda de subida
            Escravo_Q <= Mestre_Q; -- Captura o estado do mestre
        end if;
    end process;

    -- Saídas
    Q <= Escravo_Q;        -- Saída
    Qn <= not Escravo_Q;    -- Saída negada
end Behavioral;
