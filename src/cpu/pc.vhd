library ieee;

-- Libreria que nos permite trabajar con señales
-- de tipo std_logic y std_logic_vector.
use ieee.std_logic_1164.all;

-- La utilizamos para manejar la direccion como
-- un numero y poder incrementarla.
use ieee.numeric_std.all;

-- El PC se encarga de guardar la direccion de la
-- siguiente instruccion que debemos buscar en la ROM.
-- No guarda la instruccion, solamente su direccion.

entity pc is
    port (

        -- Reloj general del microcontrolador.
        clk       : in  std_logic;

        -- Cuando esta señal vale uno, regresamos
        -- al inicio del programa.
        reset     : in  std_logic;

        -- Señal que llega desde la unidad de control
        -- para avanzar a la siguiente posicion de la ROM.
        pc_inc    : in  std_logic;

        -- Se activa cuando necesitamos realizar un salto
        -- a otra posicion del programa.
        pc_load   : in  std_logic;

        -- Aqui recibimos la direccion a la que queremos saltar.
        -- Este valor viene del campo K de la instruccion.
        jump_addr : in  std_logic_vector(7 downto 0);

        -- Por esta salida enviamos la direccion actual
        -- directamente a la memoria ROM.
        pc_out    : out std_logic_vector(7 downto 0)
    );
end entity pc;

architecture rtl of pc is

    -- Creamos una señal interna para conservar la direccion
    -- mientras se ejecuta el programa.

    -- La declaramos como unsigned porque necesitamos
    -- realizar una suma cada vez que avanzamos una posicion.

    -- Con los ocho bits podemos representar las direcciones
    -- desde cero hasta 255, aunque nuestra ROM optimizada
    -- solamente almacena instrucciones desde cero hasta 42.

    signal direccion : unsigned(7 downto 0);

begin

    -- El contador funciona de manera sincrona.
    -- Esto significa que la direccion no cambia inmediatamente
    -- al recibir una orden de la unidad de control.

    -- Tenemos que esperar el siguiente flanco ascendente
    -- del reloj para realizar el cambio correspondiente.

    process (clk)
    begin
        if rising_edge(clk) then

            -- Primero comprobamos si estamos en reset.
            -- Esta condicion tiene prioridad sobre las demas.

            if reset = '1' then

                -- Colocamos todos los bits de la direccion en cero
                -- para comenzar desde la primera instruccion de la ROM.

                direccion <= (others => '0');

            -- Si no estamos reiniciando el sistema, comprobamos
            -- si la unidad de control solicita un salto.

            elsif pc_load = '1' then

                -- En lugar de aumentar la direccion en uno,
                -- cargamos directamente la direccion de destino.

                -- Esto lo utilizamos en las instrucciones JMP y JZ.
                -- Nos permite regresar a una parte del programa
                -- o continuar por otro camino de ejecucion.

                -- Convertimos jump_addr a unsigned para que tenga
                -- el mismo tipo que nuestra señal interna.

                direccion <= unsigned(jump_addr);

            -- Si no necesitamos realizar un salto, comprobamos
            -- si debemos avanzar a la siguiente instruccion.

            elsif pc_inc = '1' then

                -- Sumamos uno a la direccion que tenemos guardada.
                -- Por ejemplo, si estamos en la posicion 5,
                -- pasamos a la posicion 6 de la ROM.

                -- Esta señal se activa durante FETCH_IR,
                -- al mismo tiempo que guardamos la instruccion en el IR.

                direccion <= direccion + 1;

            end if;

            -- Si ninguna de las condiciones anteriores se cumple,
            -- el contador conserva la direccion que tenia.

            -- Esto evita que el PC avance en todos los ciclos
            -- de reloj mientras se esta ejecutando una instruccion.

        end if;
    end process;

    -- Enviamos la direccion guardada hacia la salida del PC.

    -- Como la salida es de tipo std_logic_vector, necesitamos
    -- convertir nuevamente el valor que manejamos como unsigned.

    -- La ROM recibe esta direccion y entrega la instruccion
    -- correspondiente en el siguiente flanco de reloj.

    pc_out <= std_logic_vector(direccion);

end architecture rtl;