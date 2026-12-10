library ieee;
use ieee.std_logic_1164.all;

-- Utilizamos esta libreria para convertir los selectores
-- de los registros en valores numericos que nos permitan
-- acceder a cada posicion del banco.
use ieee.numeric_std.all;

entity banco_registros is
    port (

        -- El reloj se utiliza al momento de guardar un dato
        -- en alguno de los cuatro registros.
        clk              : in  std_logic;

        -- Esta señal viene de la unidad de control.
        -- Cuando vale uno se permite la escritura de un dato.
        escribir         : in  std_logic;

        -- Para seleccionar entre los cuatro registros
        -- necesitamos solamente dos bits.
        -- 00 corresponde a R0.
        -- 01 corresponde a R1.
        -- 10 corresponde a R2.
        -- 11 corresponde a R3.

        -- RD selecciona el primer operando y tambien
        -- el registro donde se puede guardar un resultado.
        sel_rd           : in  std_logic_vector(1 downto 0);

        -- RS selecciona el segundo operando que utilizaremos
        -- en las operaciones que requieren dos datos.
        sel_rs           : in  std_logic_vector(1 downto 0);

        -- Por esta entrada recibimos el dato que queremos guardar.
        -- El dato ya fue seleccionado anteriormente por el MUX.

        -- Dependiendo de la instruccion, puede ser un valor
        -- inmediato, un resultado de la ALU o un dato
        -- que venga de la interfaz de entrada y salida.

        dato_escritura   : in  std_logic_vector(7 downto 0);

        -- Tenemos dos salidas porque la ALU puede necesitar
        -- trabajar con dos registros al mismo tiempo.

        -- Por dato_a tambien enviamos el contenido de Rd
        -- hacia la interfaz cuando ejecutamos un STORE.

        dato_a           : out std_logic_vector(7 downto 0);
        dato_b           : out std_logic_vector(7 downto 0)
    );
end entity banco_registros;

architecture rtl of banco_registros is

    -- Aqui definimos la estructura del banco de registros.
    -- Tenemos cuatro posiciones numeradas desde cero hasta tres.
    -- Cada una de estas posiciones puede almacenar ocho bits.

    -- En total el banco tiene una capacidad de 32 bits,
    -- distribuidos entre los cuatro registros del procesador.

    type tipo_banco is array (0 to 3) of std_logic_vector(7 downto 0);

    -- Creamos la señal que contiene los cuatro registros.
    -- Cada posicion puede guardar un dato independiente
    -- de lo que tengamos almacenado en las otras posiciones.

    signal registros : tipo_banco;

begin

    -- Primero realizamos la lectura del banco de registros.
    -- No necesitamos esperar un flanco de reloj para leerlos.

    -- Convertimos sel_rd y sel_rs a numeros enteros para
    -- utilizarlos como indices dentro del arreglo registros.

    -- Por ejemplo, si sel_rd vale 00, estamos seleccionando R0.
    -- El contenido de R0 aparece directamente en dato_a.

    dato_a <= registros(to_integer(unsigned(sel_rd)));

    -- De la misma forma, si sel_rs vale 01,
    -- el contenido de R1 aparece en dato_b.

    dato_b <= registros(to_integer(unsigned(sel_rs)));

    -- Las dos lecturas se pueden hacer al mismo tiempo.
    -- Esto permite que la ALU tenga disponibles sus dos
    -- operandos sin necesidad de esperar otro ciclo de reloj.


    -- Ahora realizamos la parte de escritura.
    -- A diferencia de la lectura, esta si depende del reloj.

    process (clk)
    begin

        -- Esperamos el flanco ascendente para guardar el dato.
        -- Asi mantenemos sincronizada la escritura con el
        -- funcionamiento de los demas componentes de la CPU.

        if rising_edge(clk) then

            -- Antes de guardar cualquier dato comprobamos
            -- que la unidad de control habilite la escritura.

            if escribir = '1' then

                -- El selector sel_rd nos indica cual de los
                -- cuatro registros vamos a modificar.

                -- En dato_escritura tenemos los ocho bits
                -- que queremos almacenar en dicho registro.

                -- Por ejemplo, si sel_rd vale 10, el dato
                -- se guardara en R2.

                registros(to_integer(unsigned(sel_rd))) <= dato_escritura;

            end if;

            -- Si escribir vale cero no cambiamos ningun registro.
            -- Los datos se mantienen hasta que llegue una nueva
            -- instruccion que autorice su escritura.

        end if;
    end process;

end architecture rtl;