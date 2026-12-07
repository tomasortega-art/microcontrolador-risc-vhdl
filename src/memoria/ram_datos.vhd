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
end entity ram_datos;

architecture rtl of ram_datos is

    -- 1. Creamos 240 celdas, numeradas de 0 a 239.
    -- Cada celda contiene ocho bits. La última dirección es 239 = 0xEF.
    type tipo_ram is array (0 to 239) of std_logic_vector(7 downto 0);
    signal memoria : tipo_ram;

begin

    -- 2. Tanto la lectura como la escritura son síncronas.
    -- La RAM atiende una operación en el flanco de subida del reloj.
    process (clk)
    begin
        if rising_edge(clk) then
            if habilitar = '1' then

                if escribir = '1' then
                    -- STORE: copiamos el dato de entrada en la celda elegida.
                    -- Solo cambia esa celda. La salida conserva su valor.
                    memoria(to_integer(unsigned(direccion))) <= dato_entrada;

                else
                    -- LOAD: el contenido de la celda pasa a la salida
                    -- justo después de este flanco. La celda conserva el dato.
                    dato_salida <= memoria(to_integer(unsigned(direccion)));
                end if;

            end if;
            -- Con habilitar = '0', la RAM conserva sus celdas y su salida.
        end if;
    end process;

end architecture rtl;