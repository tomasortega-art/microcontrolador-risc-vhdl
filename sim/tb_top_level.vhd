library ieee;
use ieee.std_logic_1164.all;

entity top_level is
    port (
        clk                : in  std_logic;
        reset              : in  std_logic;

        sw_luz             : in  std_logic;
        sw_ventilacion     : in  std_logic;
        sw_modo            : in  std_logic;

        salida_luz         : out std_logic;
        salida_ventilacion : out std_logic
    );
end entity top_level;

architecture estructural of top_level is

    -- 1. Camino de búsqueda: PC -> ROM -> IR.
    -- Separamos la instrucción que entrega la ROM de la que guarda el IR.
    signal direccion_programa : std_logic_vector(7 downto 0);
    signal instruccion_rom    : std_logic_vector(15 downto 0);
    signal instruccion_ir     : std_logic_vector(15 downto 0);

    -- 2. Campos de la instrucción guardada en el IR.
    signal opcode : std_logic_vector(3 downto 0);
    signal rd     : std_logic_vector(1 downto 0);
    signal rs     : std_logic_vector(1 downto 0);
    signal k      : std_logic_vector(7 downto 0);
