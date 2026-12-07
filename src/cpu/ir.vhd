library ieee;
use ieee.std_logic_1164.all;

-- 1. El IR recibe una instrucción completa de la ROM.
-- Tanto la entrada como la salida tienen 16 bits.
entity ir is
    port (
        clk              : in  std_logic;
        reset            : in  std_logic;
        ir_load          : in  std_logic;
        instruccion_in   : in  std_logic_vector(15 downto 0);
        instruccion_out  : out std_logic_vector(15 downto 0)
    );
end entity ir;

