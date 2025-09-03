library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity a_igual_b is
  Port ( 
    a0, a1, b0, b1 : in std_logic;
    s3 : out std_logic
  );
end a_igual_b;

architecture Behavioral of a_igual_b is
begin
  s3 <= ((((not a1) and (not b1)) and (((not a0) and (not b0)) or (a0 and b0))) 
      or ((a1 and b1) and (((not a0) and (not b0)) or (a0 and b0))));

end Behavioral;