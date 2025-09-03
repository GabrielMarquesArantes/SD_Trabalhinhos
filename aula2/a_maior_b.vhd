library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity a_maior_b is
  Port ( 
    a0, a1, b0, b1 : in std_logic;
    s1 : out std_logic
  );
end a_maior_b;

architecture Behavioral of a_maior_b is
begin
  s1 <= ((a0 and (not b0)) and (a1 or (not b1))) or (a1 and (not b1));
end Behavioral;