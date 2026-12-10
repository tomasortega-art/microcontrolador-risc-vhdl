library ieee;
use ieee.std_logic_1164.all;

-- El IR es el registro encargado de guardar temporalmente
-- la instruccion que recibimos desde la memoria ROM.

-- Como nuestras instrucciones son de 16 bits, tanto la
-- entrada como la salida deben tener ese mismo ancho.

entity ir is
    port (

        -- Reloj con el que sincronizamos la carga de instrucciones.
        clk              : in  std_logic;

        -- Señal que utilizamos para reiniciar el registro.
        reset            : in  std_logic;

        -- Esta señal viene de la unidad de control y nos
        -- indica cuando debemos guardar una nueva instruccion.
        ir_load          : in  std_logic;

        -- Por aqui recibimos los 16 bits que entrega la ROM,
        -- de acuerdo con la direccion indicada por el PC.
        instruccion_in   : in  std_logic_vector(15 downto 0);

        -- Por esta salida entregamos la instruccion guardada
        -- para que pueda ser interpretada por la CPU.
        instruccion_out  : out std_logic_vector(15 downto 0)
    );
end entity ir;

architecture rtl of ir is

    -- Declaramos una señal de 16 bits en la que vamos
    -- a conservar la instruccion que se esta ejecutando.

    -- Necesitamos guardarla porque su ejecucion puede tomar
    -- varios ciclos de reloj y no queremos que cambie
    -- mientras la unidad de control realiza las operaciones.

    signal instruccion_guardada : std_logic_vector(15 downto 0);

begin

    -- Este proceso funciona de manera sincrona.
    -- La instruccion solamente puede cambiar cuando llega
    -- un flanco ascendente del reloj.

    process (clk)
    begin
        if rising_edge(clk) then

            -- Primero verificamos si el reset esta activo.
            -- En ese caso colocamos los 16 bits en cero.

            -- Le damos prioridad al reset sobre la carga
            -- de una nueva instruccion.

            if reset = '1' then
                instruccion_guardada <= (others => '0');

            -- Si no estamos en reset, comprobamos si la
            -- unidad de control nos permite cargar la instruccion.

            -- Esta señal se activa durante FETCH_IR, cuando
            -- la ROM ya tiene disponible la instruccion solicitada.

            elsif ir_load = '1' then

                -- Copiamos los 16 bits que llegan desde la ROM
                -- y los guardamos en nuestro registro interno.

                instruccion_guardada <= instruccion_in;

            end if;

            -- Si ninguna de las dos condiciones se cumple,
            -- el registro mantiene la instruccion anterior.

            -- Esto nos permite incrementar el PC sin perder
            -- la instruccion que estamos ejecutando actualmente.

        end if;
    end process;

    -- Conectamos el contenido del registro interno con la salida.
    -- De esta manera los demas componentes pueden consultar
    -- la instruccion sin tener que esperar otro ciclo de reloj.

    -- Posteriormente, en el top level, separamos estos 16 bits
    -- en los diferentes campos que definimos para nuestra ISA.

    -- Bits 15 al 12: codigo de operacion.
    -- Bits 11 al 10: selector del registro Rd.
    -- Bits 9 al 8: selector del registro Rs.
    -- Bits 7 al 0: direccion o valor inmediato.

    instruccion_out <= instruccion_guardada;

end architecture rtl;