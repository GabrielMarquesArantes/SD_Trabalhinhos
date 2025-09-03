library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity a_menor_b is
  Port ( 
    a0, a1, b0, b1 : in std_logic;
    s2 : out std_logic
  );
end a_menor_b;

architecture Behavioral of a_menor_b is
begin
  s2 <= (((not a0) and b0) and ((not a1) or b1)) or ((not a1) and b1);
end Behavioral;