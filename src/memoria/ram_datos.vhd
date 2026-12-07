library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;  -- Permite convertir la dirección en un índice.

entity ram_datos is
    port (
        clk            : in  std_logic;

        -- La interfaz activa esta señal cuando hay un acceso a la RAM
        -- y la dirección está entre 0x00 y 0xEF.
        habilitar      : in  std_logic;

        -- Con la RAM habilitada: '1' para escribir y '0' para leer.
        escribir       : in  std_logic;

        -- La dirección selecciona la celda. El dato es su contenido.
        -- Ejemplo: dirección x"10", dato de entrada x"08".
        direccion      : in  std_logic_vector(7 downto 0);
        dato_entrada   : in  std_logic_vector(7 downto 0);
        dato_salida    : out std_logic_vector(7 downto 0)
    );
