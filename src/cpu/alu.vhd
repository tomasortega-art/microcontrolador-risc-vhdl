library ieee;
use ieee.std_logic_1164.all;

-- Esta libreria nos permite hacer operaciones aritmeticas
-- con los datos del banco de registros.
use ieee.numeric_std.all;

entity alu is
    port (
        -- Por estas dos entradas llegan los datos con los que
        -- vamos a realizar las distintas operaciones.
        -- Cada dato tiene un ancho de 8 bits.

        dato_a      : in  std_logic_vector(7 downto 0);  -- Dato de Rd.
        dato_b      : in  std_logic_vector(7 downto 0);  -- Dato de Rs.

        -- Dependiendo del codigo de operacion que llegue desde el IR,
        -- se selecciona una de las operaciones de la ALU.
        operacion   : in  std_logic_vector(3 downto 0);

        -- Por esta salida enviamos el resultado al multiplexor,
        -- para poder guardarlo despues en el banco de registros.
        resultado   : out std_logic_vector(7 downto 0);

        -- Esta salida nos permite saber si el resultado fue cero.
        -- Mas adelante se utiliza para actualizar la bandera Z.
        cero        : out std_logic
    );
end entity alu;

architecture rtl of alu is

    -- Declaramos una señal interna para manejar el resultado
    -- de cualquiera de las operaciones.
    -- Tambien nos sirve para hacer la comparacion con cero
    -- sin tener que leer directamente el puerto de salida.

    signal resultado_alu : std_logic_vector(7 downto 0);

begin

    -- La ALU funciona de manera combinacional.
    -- No necesitamos un reloj para realizar estas operaciones,
    -- ya que el resultado depende de las entradas que tengamos.

    -- Cuando cambia alguno de los datos o el codigo de operacion,
    -- se vuelve a evaluar el proceso.

    process (dato_a, dato_b, operacion)
    begin

        -- Con el case seleccionamos la operacion correspondiente
        -- segun los cuatro bits del opcode.

        case operacion is

            when "0100" =>  -- Suma (ADD).

                -- Sumamos los valores de Rd y Rs.
                -- Se utiliza unsigned para poder hacer la suma
                -- entre los dos vectores como valores numericos.

                -- Despues convertimos nuevamente el resultado
                -- a std_logic_vector para mantener el tipo de dato.

                resultado_alu <= std_logic_vector(unsigned(dato_a) + unsigned(dato_b));

            when "0101" =>  -- Resta (SUB).

                -- Restamos el contenido de Rs al contenido de Rd.
                -- En este caso si importa el orden de los datos.

                -- Esta operacion tambien la usamos para disminuir
                -- los contadores del modo automatico.

                resultado_alu <= std_logic_vector(unsigned(dato_a) - unsigned(dato_b));

            when "0110" =>  -- AND.

                -- Se comparan los bits de ambos datos.
                -- El resultado de cada bit sera uno solamente
                -- cuando los dos bits correspondientes sean uno.

                -- En nuestro programa la usamos para comprobar
                -- el valor del interruptor que selecciona el modo.

                resultado_alu <= dato_a and dato_b;

            when "0111" =>  -- OR.

                -- En esta operacion basta con que uno de los
                -- dos bits sea uno para obtener un uno.

                -- La dejamos disponible dentro del conjunto
                -- de instrucciones de nuestro procesador.

                resultado_alu <= dato_a or dato_b;

            when "1000" =>  -- XOR.

                -- El resultado de cada bit es uno cuando
                -- los bits que estamos comparando son diferentes.

                -- En el modo automatico usamos XOR con el valor 1
                -- para cambiar el estado de los actuadores.
                -- Asi podemos pasar de encendido a apagado
                -- y de apagado a encendido.

                resultado_alu <= dato_a xor dato_b;

            when "1001" =>  -- NOT.

                -- Para esta operacion solo necesitamos el dato de Rd.
                -- Cambiamos todos sus unos por ceros
                -- y todos sus ceros por unos.

                -- El dato de Rs no interviene en esta operacion.

                resultado_alu <= not dato_a;

            when others =>

                -- Si llega un opcode que no corresponde a una
                -- operacion de la ALU, dejamos el resultado en cero.

                -- De esta forma siempre tenemos un valor definido
                -- a la salida del proceso.

                -- La unidad de control determina si el resultado
                -- debe guardarse o no en el banco de registros.

                resultado_alu <= (others => '0');

        end case;
    end process;

    -- Una vez obtenemos el resultado de la operacion,
    -- lo enviamos a la salida de la ALU.

    -- Este dato llega al multiplexor y puede seleccionarse
    -- para escribirlo en el registro correspondiente.

    resultado <= resultado_alu;

    -- Comprobamos si los ocho bits del resultado son cero.
    -- Si es asi, la señal cero toma el valor de uno.
    -- En cualquier otro caso toma el valor de cero.

    -- Esta señal se guarda en la bandera Z cuando la unidad
    -- de control autoriza su escritura.
    -- La instruccion JZ utiliza despues esa bandera
    -- para determinar si debe realizar un salto.

    cero <= '1' when resultado_alu = x"00" else '0';

end architecture rtl;