library ieee;
use ieee.std_logic_1164.all;

entity maquina_estados_moore_wz is
	port(
			w : in std_logic;
			clk, reset : in std_logic;
			z : out std_logic);
end maquina_estados_moore_wz;

architecture comportamento of maquina_estados_moore_wz is

type estado is (A, B, C);
signal estado_atual, proximo_estado : estado;

begin

	sincrono : process(clk, reset, proximo_estado)
	begin
		-- aqui define os estados
		if (reset ='1') then
			estado_atual <= A;
		elsif (rising_edge(clk)) then
			estado_atual <= proximo_estado;
		end if;
	end process;
	
	combinacinal: process(estado_atual,w)
	begin
		-- aqui define o comportamento da saida
		z <= '0';
		
		case(estado_atual) is
			when A =>
				z <='0';
				if (w ='1') then
					proximo_estado <= B;
				else
					proximo_estado <= A;
				end if;
			when B =>
				z <='0';
				if (w ='1') then
					proximo_estado <= C;
				else
					proximo_estado <= A;
				end if;
			when C =>
				z <= '1';
				if (w ='1') then
					proximo_estado <= C;
				else
					proximo_estado <= A;
				end if;
		end case;
	end process;
end comportamento;
	
	
	
	
	
	
	
	
	