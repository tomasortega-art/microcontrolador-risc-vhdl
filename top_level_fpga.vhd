library ieee;
use ieee.std_logic_1164.all;

-- Este archivo nos sirve para llevar el microcontrolador
-- que diseñamos a la tarjeta FPGA DE0.

-- Mantenemos el top level original y sus componentes.
-- Aqui solamente nos encargamos de conectar el sistema
-- con las entradas y salidas fisicas de la tarjeta.

entity top_level_fpga is
    port (

        -- Utilizamos el reloj de 50 MHz integrado en la FPGA.
        clk                : in  std_logic;

        -- Estas tres entradas corresponden a los interruptores
        -- que tenemos conectados externamente en la maqueta.

        sw_luz             : in  std_logic;
        sw_ventilacion     : in  std_logic;
        sw_modo            : in  std_logic;

        -- Estas son las dos salidas con las que controlamos
        -- la iluminacion y la ventilacion de la maqueta.

        salida_luz         : out std_logic;
        salida_ventilacion : out std_logic

        -- No necesitamos una entrada externa para el reset,
        -- ya que lo vamos a generar dentro de este modulo.

    );
end entity top_level_fpga;

architecture estructural of top_level_fpga is

    -- Creamos un registro de ocho bits para realizar
    -- el reinicio automatico del microcontrolador.

    -- Cuando configuramos la FPGA, este registro
    -- comienza con todos sus bits en cero.

    signal inicio : std_logic_vector(7 downto 0)
        := (others => '0');

    -- Esta señal sera la encargada de reiniciar
    -- los componentes internos del microcontrolador.

    signal reset_interno : std_logic;

    -- En estas dos señales recibimos los valores
    -- de las salidas que genera nuestro microcontrolador.

    -- Las utilizamos antes de conectar los datos
    -- directamente a los pines fisicos de la FPGA.

    signal luz_cpu       : std_logic;
    signal vent_cpu      : std_logic;

begin

    -- Generacion del reset automatico.

    -- En cada flanco ascendente del reloj desplazamos
    -- los bits del registro inicio una posicion hacia
    -- la izquierda e introducimos un uno por la derecha.

    process (clk)
    begin
        if rising_edge(clk) then

            -- El registro va cambiando de la siguiente manera:
            -- 00000000
            -- 00000001
            -- 00000011
            -- 00000111
            -- Y asi sucesivamente hasta llegar a 11111111.

            inicio <= inicio(6 downto 0) & '1';

        end if;
    end process;

    -- Utilizamos el bit mas significativo del registro
    -- para determinar cuando debemos liberar el reset.

    -- Mientras el bit 7 sea cero, reset_interno vale uno
    -- y el microcontrolador permanece en reinicio.

    -- Despues de ocho flancos de reloj, el bit 7 vale uno
    -- y el reset pasa a cero.

    -- Con un reloj de 50 MHz, ocho ciclos corresponden
    -- a un tiempo de 160 ns.

    reset_interno <= not inicio(7);


    -- Conexion del microcontrolador.

    -- Aqui instanciamos el top level que contiene todos
    -- los componentes que diseñamos anteriormente.

    -- Dentro de este modulo se encuentran el PC, la ROM,
    -- el IR, la ALU, el banco de registros, la RAM,
    -- la interfaz de entrada y salida y la unidad de control.

    micro : entity work.top_level(estructural)
        port map (

            -- Compartimos el mismo reloj con todo el sistema.
            clk                => clk,

            -- Conectamos el reset generado anteriormente.
            -- De esta manera no necesitamos otro interruptor.
            reset              => reset_interno,

            -- Enviamos los valores de los tres interruptores
            -- hacia las entradas del microcontrolador.

            sw_luz             => sw_luz,
            sw_ventilacion     => sw_ventilacion,
            sw_modo            => sw_modo,

            -- Recibimos los resultados del programa ejecutado
            -- por nuestra CPU en las dos señales internas.

            salida_luz         => luz_cpu,
            salida_ventilacion => vent_cpu
        );


    -- Control de las salidas fisicas.

    -- Durante el arranque queremos mantener apagados
    -- tanto el LED como el ventilador.

    -- Por esta razon solamente permitimos que el valor
    -- de luz_cpu llegue a la salida cuando el reset vale cero.

    -- Una vez termina el reinicio, el estado del LED
    -- depende de las instrucciones ejecutadas por la CPU.

    salida_luz <= luz_cpu
        when reset_interno = '0' else '0';

    -- Aplicamos la misma condicion para la ventilacion.

    -- Si el reset esta activo, la salida permanece en cero.
    -- Si el reset ya termino, entregamos el valor de vent_cpu
    -- hacia el pin correspondiente de la FPGA.

    salida_ventilacion <= vent_cpu
        when reset_interno = '0' else '0';

    -- A partir de este momento, el funcionamiento de los
    -- actuadores depende del programa almacenado en la ROM.

end architecture estructural;