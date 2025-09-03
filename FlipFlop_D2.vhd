library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity FlipFlop_D2 is
    Port (
        D   : in  STD_LOGIC; -- Entrada de dados
        clk : in  STD_LOGIC; -- Clock
        Q   : out STD_LOGIC; -- Saída Q
        Qn  : out STD_LOGIC  -- Saída complementar de Q
    );
end FlipFlop_D2;

architecture Structural of FlipFlop_D2 is
    -- Sinais internos
    signal nclk, nD : STD_LOGIC; 
    signal and1, D_and_clk, nD_and_clk : STD_LOGIC; 
    signal nand1_out, nand2_out : STD_LOGIC; 
begin

    nclk <= not clk;
	 and1 <= nclk and clk;

	 nD <= not D;
    D_and_clk <= not (D and and1);
	 nD_and_clk <= not (nD and and1);

    nand1_out <= not (D_and_clk and nand2_out);

    nand2_out <= not (nD_and_clk and nand1_out);

    -- Saídas finais
    Q  <= nand1_out;
    Qn <= nand2_out;

end Structural;
