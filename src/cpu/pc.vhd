library ieee;
use ieee.std_logic_1164.all;  -- Define std_logic y std_logic_vector.
use ieee.numeric_std.all;     -- Permite sumar usando el tipo unsigned.

-- 1. Entidad: describe las conexiones externas del contador.
entity pc is
    port (
        clk       : in  std_logic;                     -- Reloj del sistema.
        reset     : in  std_logic;                     -- Reinicio activo en '1'.
        pc_inc    : in  std_logic;                     -- Orden de avanzar una fila.
        pc_load   : in  std_logic;                     -- Orden de cargar un salto.
        jump_addr : in  std_logic_vector(7 downto 0);  -- Dirección de destino.
        pc_out    : out std_logic_vector(7 downto 0)   -- Dirección enviada a la ROM.
    );
end entity pc;
