library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

-- Entidade Top-Level
entity top_level is
  Port ( 
    a0, a1, b0, b1 : in std_logic;
    s1, s2, s3 : out std_logic
  );
end top_level;

architecture Behavioral of top_level is

  -- Declaração dos componentes
  component a_maior_b
    Port ( 
      a0, a1, b0, b1 : in std_logic;
      s1 : out std_logic
    );
  end component;

  component a_menor_b
    Port ( 
      a0, a1, b0, b1 : in std_logic;
      s2 : out std_logic
    );
  end component;

  component a_igual_b
    Port ( 
      a0, a1, b0, b1 : in std_logic;
      s3 : out std_logic
    );
  end component;

begin

  -- Instância dos componentes
  U1: a_maior_b port map (a0 => a0, a1 => a1, b0 => b0, b1 => b1, s1 => s1);
  U2: a_menor_b port map (a0 => a0, a1 => a1, b0 => b0, b1 => b1, s2 => s2);
  U3: a_igual_b port map (a0 => a0, a1 => a1, b0 => b0, b1 => b1, s3 => s3);

end Behavioral;
