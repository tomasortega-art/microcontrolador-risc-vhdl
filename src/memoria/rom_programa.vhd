library ieee;
use ieee.std_logic_1164.all;  -- Define los tipos para las señales digitales.
use ieee.numeric_std.all;     -- Permite convertir la dirección en un índice.

entity rom_programa is
    port (
        clk         : in  std_logic;
        direccion   : in  std_logic_vector(7 downto 0);   -- Viene del PC.
        instruccion : out std_logic_vector(15 downto 0)   -- Va hacia el IR.
    );
end entity rom_programa;

