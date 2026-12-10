library ieee;
use ieee.std_logic_1164.all;

-- Utilizamos esta libreria para convertir la direccion
-- que viene del PC en un numero entero.
use ieee.numeric_std.all;

entity rom_programa is
    port (

        -- Reloj que utilizamos para realizar la lectura de la ROM.
        clk         : in  std_logic;

        -- Por aqui recibimos la direccion que tiene guardada el PC.
        -- Mantenemos los ocho bits del bus de direccionamiento.
        direccion   : in  std_logic_vector(7 downto 0);

        -- Cada posicion de la ROM contiene una instruccion
        -- de 16 bits que posteriormente se guardara en el IR.
        instruccion : out std_logic_vector(15 downto 0)
    );
end entity rom_programa;

architecture rtl of rom_programa is

    -- Inicialmente habiamos planteado una ROM de 256 posiciones.
    -- Sin embargo, nuestro programa solamente utiliza 43.

    -- Por esta razon reducimos el tamaño de la memoria
    -- para no declarar posiciones que no necesitamos.

    -- Comenzamos desde la posicion cero y terminamos en la 42.
    -- Cada una de estas posiciones contiene 16 bits.

    type memoria_t is array (0 to 42)
        of std_logic_vector(15 downto 0);

    -- Declaramos el programa como una constante porque
    -- las instrucciones no cambian durante su ejecucion.

    -- Los numeros de la izquierda representan las posiciones
    -- de la ROM en decimal, mientras que los valores de la
    -- derecha representan las instrucciones en hexadecimal.

    -- Cada instruccion esta formada por los siguientes campos:
    -- Bits 15 al 12: opcode.
    -- Bits 11 al 10: registro Rd.
    -- Bits 9 al 8: registro Rs.
    -- Bits 7 al 0: direccion o dato inmediato.

    constant programa : memoria_t := (

        -- Diagnostico inicial

        -- Antes de comenzar a controlar la iluminacion
        -- y la ventilacion hacemos una pequeña prueba.
        -- Con ella comprobamos operaciones de la ALU
        -- y el acceso de lectura y escritura a la RAM.

         0 => x"1005", -- Cargamos el numero 5 en R0.
         1 => x"1403", -- Cargamos el numero 3 en R1.

        -- Sumamos el contenido de los dos registros.
        -- El resultado se guarda nuevamente en R0.

         2 => x"4100", -- ADD R0, R1. El resultado debe ser 8.

        -- Guardamos el resultado en una posicion de la RAM
        -- para comprobar que podemos escribir correctamente.

         3 => x"3010", -- RAM[0x10] recibe el contenido de R0.

        -- Recuperamos el dato que acabamos de guardar.
        -- Esta vez utilizamos R2 como registro de destino.

         4 => x"2810", -- R2 recibe el contenido de RAM[0x10].

        -- Como sabemos que la suma debe dar 8,
        -- cargamos ese valor en otro registro.

         5 => x"1C08", -- R3 recibe el valor esperado.

        -- Restamos el dato recuperado de la RAM
        -- con el resultado que esperabamos obtener.

         6 => x"5B00", -- SUB R2, R3.

        -- Si ambos valores son iguales, la resta da cero
        -- y la bandera Z toma el valor de uno.

        -- En ese caso podemos continuar con el programa
        -- saltando directamente a la posicion 9.

         7 => x"B009", -- JZ 0x09.

        -- Si el resultado no es cero, el procesador llega
        -- a esta instruccion y permanece en este bucle.
        -- Asi evitamos continuar con el programa si falla la prueba.

         8 => x"A008", -- JMP 0x08.


        -- Seleccion del modo de funcionamiento

        -- A partir de este punto sabemos que el diagnostico
        -- inicial ha sido satisfactorio.

        -- Dejamos el numero 1 guardado en R1 porque vamos
        -- a utilizarlo varias veces durante el programa.

         9 => x"1401", -- LDI R1, 1.

        -- Leemos el interruptor encargado de seleccionar
        -- entre el modo manual y el modo automatico.
        -- Este interruptor tiene asignada la direccion F2.

        10 => x"20F2", -- LOAD R0, 0xF2.

        -- Hacemos un AND entre el dato recibido y el valor de R1.
        -- Necesitamos esta operacion para actualizar la bandera Z,
        -- ya que LOAD por si sola no la modifica.

        11 => x"6100", -- AND R0, R1.

        -- Si el interruptor esta apagado, el resultado es cero.
        -- Por lo tanto, Z vale uno y entramos al modo manual.

        12 => x"B00E", -- Salto a la posicion 14.

        -- Si el interruptor esta encendido, Z vale cero.
        -- No se realiza el salto anterior y llegamos
        -- a esta instruccion para entrar al modo automatico.

        13 => x"A013", -- Salto a la posicion 19.


        -- Funcionamiento manual

        -- Primero leemos el estado del interruptor
        -- que controla la iluminacion.

        14 => x"20F0", -- LOAD R0, 0xF0.

        -- Una vez tenemos el dato guardado en R0,
        -- lo enviamos a la direccion de salida del LED.
        -- Si el dato es uno se enciende, si es cero se apaga.

        15 => x"30F3", -- STORE R0, 0xF3.

        -- Hacemos lo mismo con el interruptor de ventilacion.
        -- Podemos reutilizar R0 porque ya enviamos el dato
        -- de iluminacion a su salida correspondiente.

        16 => x"20F1", -- LOAD R0, 0xF1.

        -- Enviamos el estado del interruptor hacia
        -- la salida encargada de controlar el ventilador.

        17 => x"30F4", -- STORE R0, 0xF4.

        -- Necesitamos volver a consultar el interruptor de modo
        -- para saber si seguimos en manual o pasamos al automatico.

        -- Si seguimos en manual, volvemos a leer los interruptores
        -- y actualizamos nuevamente las dos salidas.

        18 => x"A00A", -- Regresar a la posicion 10.


        -- Funcionamiento automatico

        -- Al entrar al modo automatico comenzamos
        -- con los dos actuadores encendidos.

        -- Cargamos un uno en R0 y guardamos una copia
        -- de este valor en la primera posicion de la RAM.

        19 => x"1001", -- LDI R0, 1.

        -- Necesitamos conservar el estado en la RAM porque
        -- durante la temporizacion vamos a utilizar R0
        -- para almacenar otros valores.

        20 => x"3000", -- STORE R0, RAM[0x00].

        -- Enviamos el mismo valor a las dos salidas.
        -- De esta manera encendemos el LED y el ventilador.

        21 => x"30F3", -- Actualizar la iluminacion.
        22 => x"30F4", -- Actualizar la ventilacion.


        -- Temporizacion del modo automatico

        -- Para generar el tiempo de espera aprovechamos
        -- las instrucciones que ya tiene nuestro procesador.

        -- No necesitamos un temporizador independiente,
        -- sino que utilizamos varios ciclos de instrucciones.

        -- Con el reloj de 50 MHz y los contadores definidos
        -- obtenemos una espera de aproximadamente tres segundos.

        -- El numero 190 corresponde a la cantidad de veces
        -- que se repite el bloque principal de temporizacion.

        23 => x"10BE", -- Cargamos 190 en R0.

        -- Guardamos este contador en la segunda posicion de la RAM
        -- para poder recuperarlo cada vez que termine un bloque.

        24 => x"3001", -- STORE R0, RAM[0x01].

        -- Utilizamos R3 y R2 como contadores internos.

        -- Como nuestros registros son de ocho bits,
        -- al restarle uno al valor cero obtenemos 255.
        -- Si seguimos restando uno, recorremos todos los
        -- valores hasta llegar nuevamente a cero.

        25 => x"1C00", -- Inicializamos R3 en cero.
        26 => x"1800", -- Inicializamos R2 en cero.

        -- Disminuimos el contador R2 utilizando el uno
        -- que dejamos guardado anteriormente en R1.

        27 => x"5900", -- SUB R2, R1.

        -- Si R2 llega a cero, terminamos este ciclo
        -- y pasamos a disminuir el contador R3.

        28 => x"B01E", -- Salto a la posicion 30.

        -- Mientras R2 sea diferente de cero,
        -- continuamos realizando la resta.

        29 => x"A01B", -- Regresar a la posicion 27.

        -- Una vez termina el ciclo completo de R2,
        -- disminuimos el contador R3.

        30 => x"5D00", -- SUB R3, R1.

        -- Cuando R3 tambien llega a cero,
        -- terminamos los dos ciclos internos.

        31 => x"B021", -- Salto a la posicion 33.

        -- Si R3 aun no llega a cero, volvemos a inicializar R2
        -- para repetir nuevamente el contador interno.

        32 => x"A01A", -- Regresar a la posicion 26.


        -- Comprobacion del interruptor de modo

        -- Durante el tiempo de espera necesitamos comprobar
        -- si el usuario cambio el interruptor de modo.

        -- De esta forma no tenemos que esperar los tres segundos
        -- completos para regresar al funcionamiento manual.

        33 => x"20F2", -- Leer nuevamente el interruptor de modo.

        -- Volvemos a realizar el AND con R1
        -- para actualizar el valor de la bandera Z.

        34 => x"6100", -- AND R0, R1.

        -- Si el interruptor esta en cero,
        -- abandonamos la temporizacion y regresamos al modo manual.

        35 => x"B00E", -- Salto a la posicion 14.


        -- Si continuamos en automatico, recuperamos el contador
        -- externo que habiamos guardado en la RAM.

        36 => x"2001", -- LOAD R0, RAM[0x01].

        -- Disminuimos en uno el numero de repeticiones pendientes.

        37 => x"5100", -- SUB R0, R1.

        -- Si el contador llega a cero, significa que
        -- ya terminamos el tiempo de espera.

        38 => x"B028", -- Salto a la posicion 40.

        -- Si todavia quedan repeticiones, regresamos
        -- a guardar el contador actualizado en la RAM
        -- y volvemos a ejecutar los contadores internos.

        39 => x"A018", -- Regresar a la posicion 24.


        -- Cambio de estado de los actuadores

        -- Despues de terminar la espera recuperamos de la RAM
        -- el estado en el que se encontraban las salidas.

        40 => x"2000", -- LOAD R0, RAM[0x00].

        -- Utilizamos XOR con el valor de uno para cambiar
        -- el estado anterior de los actuadores.

        -- Si el valor anterior era cero, obtenemos uno.
        -- Si el valor anterior era uno, obtenemos cero.

        -- Asi podemos alternar entre encendido y apagado
        -- sin tener que definir dos programas diferentes.

        41 => x"8100", -- XOR R0, R1.

        -- Volvemos a la posicion 20 para guardar el nuevo estado,
        -- actualizar las dos salidas y comenzar otra temporizacion.

        -- No regresamos a la posicion 19 porque volveriamos
        -- a cargar un uno y perderiamos el estado obtenido.

        42 => x"A014"  -- Regresar a la posicion 20.

    );

begin

    -- Lectura de la memoria de programa

    -- La lectura de nuestra ROM es sincrona.
    -- Por esta razon esperamos un flanco ascendente del reloj
    -- antes de entregar la instruccion correspondiente.

    process (clk)

        -- La direccion viene del PC como un vector de ocho bits.
        -- Necesitamos convertirla a un numero entero para
        -- utilizarla como indice dentro del arreglo programa.

        variable indice : natural range 0 to 255;

    begin

        if rising_edge(clk) then

            -- Convertimos el valor que recibimos en direccion.

            indice := to_integer(unsigned(direccion));

            -- Aunque el PC puede representar 256 direcciones,
            -- nuestra ROM solamente tiene 43 posiciones.

            -- Antes de acceder al arreglo comprobamos que
            -- el indice no supere la ultima posicion disponible.

            -- programa'high nos devuelve el indice mas alto
            -- del arreglo, que en este caso es 42.

            if indice <= programa'high then

                -- Si la direccion es valida, entregamos
                -- los 16 bits almacenados en esa posicion.

                -- La unidad de control habilitara despues
                -- la escritura de estos bits en el IR.

                instruccion <= programa(indice);

            else

                -- Si recibimos una direccion mayor que 42,
                -- evitamos acceder a una posicion inexistente.

                -- En su lugar entregamos la instruccion A008,
                -- que corresponde a un salto al bucle de error.

                -- De esta manera mantenemos el comportamiento
                -- de la ROM anterior sin tener que almacenar
                -- las otras 213 posiciones.

                instruccion <= x"A008";

            end if;

        end if;

    end process;

end architecture rtl;