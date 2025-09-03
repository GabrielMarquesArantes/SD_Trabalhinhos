library ieee;
use ieee.std_logic_1164.all;

entity teste is
    port(
        w : in std_logic;
        clk, reset : in std_logic;
        z : out std_logic
    );
end teste;

architecture comportamento of teste is
    -- Definição dos estados
    type estado is (A, B); 
    signal estado_atual, proximo_estado : estado;
    signal w_anterior : std_logic := '0'; -- Sinal para armazenar o valor anterior de W
begin

    -- Processo sincrono para atualização do estado atual
    sincrono : process(clk, reset)
    begin
        if reset = '1' then
            estado_atual <= A;
            w_anterior <= '0';
        elsif rising_edge(clk) then
            estado_atual <= proximo_estado;
            w_anterior <= w; -- Armazena o valor atual de W
        end if;
    end process;

    -- Processo combinacional para definir próximo estado e saída
    combinacional: process(estado_atual, w, w_anterior)
    begin
        z <= '0'; -- Valor padrão da saída

        case estado_atual is
            when A =>
                if w = '1' and w_anterior = '1' then
                    proximo_estado <= B;
                    z <= '1'; -- Ativa a saída ao detectar dois ciclos consecutivos
                else
                    proximo_estado <= A;
                end if;

            when B =>
                if w = '0' then
                    proximo_estado <= A;
                else
                    proximo_estado <= B;
                end if;
                z <= '1'; -- Permanece ativado enquanto no estado B
        end case;
    end process;
end comportamento;
