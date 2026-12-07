library ieee;
use ieee.std_logic_1164.all;

-- 1. El banco de pruebas es el circuito de simulación completo.
-- Genera dentro de sí mismo el reloj, el reset y las órdenes del PC.
-- Por eso su entidad no necesita puertos externos.
entity tb_pc is
end entity tb_pc;

architecture simulacion of tb_pc is

    -- 2. Estos son los cables que conectaremos al PC.
    -- Empezamos con el reloj en '0' y las órdenes desactivadas.
    -- Inicializar estas entradas no reinicia el registro interno del PC:
    -- para eso tendremos que aplicar reset durante un flanco de subida.
    signal clk       : std_logic := '0';
    signal reset     : std_logic := '0';
    signal pc_inc    : std_logic := '0';
    signal pc_load   : std_logic := '0';
    signal jump_addr : std_logic_vector(7 downto 0) := (others => '0');

    -- Esta señal la maneja el PC. El testbench solamente observa su valor.
    signal pc_out    : std_logic_vector(7 downto 0);

    -- Un ciclo completo durará 10 ns: 5 ns por cada mitad del ciclo.
    constant SEMIPERIODO : time := 5 ns;

begin
