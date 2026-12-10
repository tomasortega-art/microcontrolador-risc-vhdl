library ieee;
use ieee.std_logic_1164.all;

-- Necesitamos esta libreria para convertir las direcciones
-- que recibimos en indices numericos de la memoria.
use ieee.numeric_std.all;

entity ram_datos is
    port (

        -- Reloj con el que sincronizamos las operaciones
        -- de lectura y escritura de la memoria.
        clk            : in  std_logic;

        -- Esta señal viene de la interfaz de entrada y salida.
        -- Solo se activa cuando necesitamos acceder a la RAM
        -- y la direccion se encuentra entre 0x00 y 0xEF.
        habilitar      : in  std_logic;

        -- Una vez habilitada la memoria, esta señal nos permite
        -- distinguir entre una lectura y una escritura.
        -- Si vale uno escribimos, si vale cero leemos.
        escribir       : in  std_logic;

        -- Por aqui recibimos la direccion de la celda
        -- con la que queremos trabajar.
        -- Esta direccion viene del campo K de la instruccion.
        direccion      : in  std_logic_vector(7 downto 0);

        -- Dato que viene del banco de registros.
        -- Lo utilizamos cuando ejecutamos una instruccion STORE.
        dato_entrada   : in  std_logic_vector(7 downto 0);

        -- Por esta salida entregamos el contenido de la celda
        -- que queremos leer mediante una instruccion LOAD.
        dato_salida    : out std_logic_vector(7 downto 0)
    );
end entity ram_datos;

architecture rtl of ram_datos is

    -- Nuestro bus de direcciones permite representar 256 posiciones.
    -- Sin embargo, no todas corresponden a la memoria RAM.

    -- Las primeras 240 posiciones se utilizan para almacenar datos.
    -- Las direcciones restantes corresponden al espacio de
    -- entrada y salida, incluyendo las direcciones reservadas.

    -- Creamos entonces un arreglo que va desde cero hasta 239.
    -- La ultima posicion corresponde a EF en hexadecimal.

    -- Cada posicion almacena ocho bits porque ese es el ancho
    -- de los datos con los que trabaja nuestro procesador.

    -- En total tenemos una capacidad de 1920 bits en la RAM.

    type tipo_ram is array (0 to 239) of std_logic_vector(7 downto 0);

    -- Declaramos la memoria utilizando el arreglo anterior.
    -- A diferencia de la ROM, aqui podemos modificar el contenido
    -- de las posiciones durante la ejecucion del programa.

    signal memoria : tipo_ram;

begin

    -- Tanto la lectura como la escritura de nuestra RAM
    -- se realizan de manera sincrona.

    -- Esperamos el flanco ascendente del reloj para acceder
    -- a la posicion de memoria que nos interesa.

    process (clk)
    begin
        if rising_edge(clk) then

            -- Antes de acceder a la memoria comprobamos
            -- que la interfaz haya habilitado su funcionamiento.

            -- La interfaz se encarga de verificar que la direccion
            -- corresponda realmente a una posicion de la RAM.

            if habilitar = '1' then

                -- Revisamos si debemos guardar un dato
                -- o recuperar uno que ya estaba almacenado.

                if escribir = '1' then

                    -- Esta parte se utiliza durante STORE.

                    -- Convertimos la direccion a un numero entero
                    -- para poder seleccionar una posicion del arreglo.

                    -- Una vez seleccionada la celda, guardamos
                    -- en ella los ocho bits de dato_entrada.

                    -- Por ejemplo, si direccion vale 0x10
                    -- y dato_entrada vale 0x08, guardamos
                    -- el numero 8 en la posicion 16 de la RAM.

                    -- Solamente se modifica la celda seleccionada.
                    -- Las demas posiciones conservan sus datos.

                    -- Durante la escritura tampoco modificamos
                    -- el valor que tenia la salida de lectura.

                    memoria(to_integer(unsigned(direccion))) <= dato_entrada;

                else

                    -- Esta parte se utiliza durante LOAD.

                    -- Buscamos la posicion de memoria indicada
                    -- por los ocho bits de la direccion.

                    -- Luego enviamos el contenido de esa posicion
                    -- hacia la salida de la RAM.

                    -- La lectura no modifica el dato almacenado.

                    -- Como debemos esperar el flanco de reloj,
                    -- la unidad de control utiliza LOAD_DIR
                    -- para solicitar la lectura y LOAD_REG
                    -- para guardar posteriormente el dato
                    -- en el banco de registros.

                    dato_salida <= memoria(to_integer(unsigned(direccion)));

                end if;

            end if;

            -- Si la memoria no esta habilitada, no realizamos
            -- ninguna operacion de lectura ni de escritura.

            -- Tanto los datos almacenados como el ultimo valor
            -- de la salida se mantienen sin cambios.

        end if;
    end process;

end architecture rtl;