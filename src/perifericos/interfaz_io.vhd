library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity interfaz_io is
    port (
        clk                : in  std_logic;
        reset              : in  std_logic;

        -- Órdenes de la unidad de control:
        -- leer se activa en LOAD_DIR y escribir en EXEC_STORE.
        leer               : in  std_logic;
        escribir           : in  std_logic;

        -- La dirección viene del campo K de la instrucción.
        -- En STORE, dato_escritura viene del registro fuente.
        direccion          : in  std_logic_vector(7 downto 0);
        dato_escritura     : in  std_logic_vector(7 downto 0);

        -- En LOAD_REG, el MUX del banco seleccionará este byte.
        dato_lectura       : out std_logic_vector(7 downto 0);

        -- Conexión con el módulo ram_datos.
        -- En el top_level conectaremos direccion y dato_escritura
        -- también a las entradas correspondientes de la RAM.
        ram_habilitar      : out std_logic;
        ram_escribir       : out std_logic;
        ram_dato_salida    : in  std_logic_vector(7 downto 0);

        -- Pines físicos de entrada y salida de la FPGA.
        sw_luz             : in  std_logic;
        sw_ventilacion     : in  std_logic;
        sw_modo            : in  std_logic;
        salida_luz         : out std_logic;
        salida_ventilacion : out std_logic
    );
end entity interfaz_io;

