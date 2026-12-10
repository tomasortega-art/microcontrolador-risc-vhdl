library ieee;
use ieee.std_logic_1164.all;

-- Este testbench nos permite comprobar el funcionamiento
-- del microcontrolador completo con todos sus componentes conectados.

-- A diferencia del testbench del PC, aqui nos interesa
-- observar principalmente el comportamiento de las salidas
-- de iluminacion y ventilacion.

entity tb_top_level is

    -- Dejamos esta opcion para decidir si queremos realizar
    -- una simulacion corta o comprobar tambien la temporizacion.

    -- Si PRUEBA_LARGA vale false, verificamos el funcionamiento
    -- general del sistema sin esperar los intervalos completos.

    -- Si vale true, tambien comprobamos los tiempos de encendido
    -- y apagado del modo automatico.

    generic (
        PRUEBA_LARGA : boolean := false
    );

end entity tb_top_level;

architecture simulacion of tb_top_level is

    -- Declaramos las señales que vamos a utilizar
    -- para realizar las diferentes pruebas.

    -- El reloj comienza en cero y el reset en uno,
    -- para que el microcontrolador comience desde su estado inicial.

    signal clk   : std_logic := '0';
    signal reset : std_logic := '1';

    -- Estas señales representan los tres interruptores
    -- que tenemos conectados externamente en la maqueta.

    -- Inicialmente dejamos los tres en cero para comenzar
    -- con el modo manual y los actuadores apagados.

    signal sw_luz         : std_logic := '0';
    signal sw_ventilacion : std_logic := '0';
    signal sw_modo        : std_logic := '0';

    -- En estas señales recibimos los valores que entrega
    -- el microcontrolador despues de ejecutar el programa.

    -- El testbench no modifica directamente las salidas.
    -- Solamente las observa y comprueba sus valores.

    signal salida_luz         : std_logic;
    signal salida_ventilacion : std_logic;

    -- Utilizamos un reloj de 50 MHz para trabajar
    -- con la misma frecuencia que tenemos en la tarjeta DE0.

    -- El periodo correspondiente a esta frecuencia es de 20 ns.

    constant PERIODO : time := 20 ns;

    -- Calculamos el tiempo de cada fase del modo automatico.

    -- El programa necesita 150012245 ciclos de reloj
    -- para pasar de un estado de los actuadores al siguiente.

    -- Al multiplicar esta cantidad por el periodo de reloj
    -- obtenemos un tiempo aproximado de tres segundos.

    constant TIEMPO_AUTO : time := 150012245 * PERIODO;

    -- Esta señal nos permite detener la generacion del reloj
    -- cuando hayamos terminado todas las pruebas.

    signal fin : boolean := false;

begin

    -- Generacion del reloj para la simulacion.

    -- En este proceso vamos cambiando el valor del reloj
    -- continuamente mientras la señal fin sea false.

    proceso_reloj : process
    begin
        while not fin loop

            -- Durante la primera mitad del periodo
            -- mantenemos el reloj en cero.

            clk <= '0';
            wait for PERIODO / 2;

            -- Durante la segunda mitad lo mantenemos en uno.
            -- Con esto generamos el flanco ascendente que
            -- necesitan los componentes sincronicos.

            clk <= '1';
            wait for PERIODO / 2;

        end loop;

        -- Cuando fin vale true, salimos del ciclo
        -- y dejamos de generar pulsos de reloj.

        wait;
    end process;


    -- Conexion del microcontrolador que queremos comprobar.

    -- Utilizamos directamente top_level porque contiene
    -- todos los componentes de nuestra arquitectura.

    -- En esta simulacion manejamos el reset nosotros mismos,
    -- por eso no necesitamos utilizar top_level_fpga.

    micro : entity work.top_level
        port map (

            -- Conectamos el reloj y el reset de la simulacion.

            clk                => clk,
            reset              => reset,

            -- Entradas que vamos a modificar durante las pruebas.

            sw_luz             => sw_luz,
            sw_ventilacion     => sw_ventilacion,
            sw_modo            => sw_modo,

            -- Salidas cuyos valores vamos a comprobar.

            salida_luz         => salida_luz,
            salida_ventilacion => salida_ventilacion
        );


    -- Aqui comenzamos a definir las pruebas del sistema.

    pruebas : process

        -- Utilizamos esta variable para guardar el instante
        -- en el que comienza una fase del modo automatico.

        -- Despues podemos comparar ese instante con el tiempo
        -- actual de simulacion para conocer cuanto duro la fase.

        variable inicio_fase : time;

        -- Creamos un procedimiento para comprobar el modo manual.

        -- Como necesitamos probar varias combinaciones
        -- de interruptores, podemos reutilizar este procedimiento
        -- sin tener que repetir todas las comprobaciones.

        procedure probar_manual (
            luz  : std_logic;
            vent : std_logic
        ) is
        begin

            -- Colocamos los valores que queremos probar
            -- en los interruptores de iluminacion y ventilacion.

            sw_luz         <= luz;
            sw_ventilacion <= vent;

            -- Esperamos dos microsegundos para darle tiempo
            -- a la CPU de consultar las entradas y ejecutar
            -- las instrucciones LOAD y STORE.

            -- No esperamos que las salidas cambien inmediatamente,
            -- ya que el proceso requiere varios ciclos de reloj.

            wait for 2 us;

            -- Comprobamos que el LED tenga el mismo estado
            -- que le asignamos al interruptor de iluminacion.

            assert salida_luz = luz
                report "Error en iluminacion manual"
                severity failure;

            -- Hacemos la misma comprobacion con el ventilador.

            assert salida_ventilacion = vent
                report "Error en ventilacion manual"
                severity failure;

            -- Si alguna de las condiciones no se cumple,
            -- el simulador mostrara el mensaje correspondiente.

        end procedure;

    begin

        -- Primero verificamos el reinicio del sistema.

        -- Queremos comprobar que los actuadores comiencen
        -- apagados antes de ejecutar el programa de la ROM.

        reset <= '1';

        -- Como el reset es sincrono, necesitamos esperar
        -- un flanco ascendente para que tenga efecto.

        wait until rising_edge(clk);

        -- Dejamos pasar un nanosegundo para que las señales
        -- de salida reflejen los cambios del ultimo flanco.

        wait for 1 ns;

        -- Las dos salidas deben tener el valor cero.

        assert salida_luz = '0' and
               salida_ventilacion = '0'
            report "Error en reset inicial"
            severity failure;

        -- Una vez comprobado el reset, permitimos que
        -- el microcontrolador comience a ejecutar el programa.

        reset <= '0';


        -- Comprobacion del modo manual.

        -- Para seleccionar este modo dejamos el interruptor
        -- de modo con un valor de cero.

        sw_modo <= '0';

        -- Probamos las cuatro combinaciones posibles
        -- de los interruptores de iluminacion y ventilacion.

        -- Ambos actuadores apagados.
        probar_manual('0', '0');

        -- LED encendido y ventilador apagado.
        probar_manual('1', '0');

        -- LED apagado y ventilador encendido.
        probar_manual('0', '1');

        -- Ambos actuadores encendidos.
        probar_manual('1', '1');

        -- Volvemos a apagar las dos salidas antes
        -- de comenzar las pruebas del modo automatico.
        probar_manual('0', '0');

        -- Si todas las combinaciones fueron correctas,
        -- mostramos un mensaje de confirmacion.

        report "Modo manual: pruebas correctas"
            severity note;


        -- Comprobacion del modo automatico.

        -- Cambiamos el interruptor de modo a uno.
        -- La CPU debe identificar este cambio al consultar
        -- nuevamente la direccion F2 del mapa de memoria.

        sw_modo <= '1';

        -- Al entrar al modo automatico, nuestro programa
        -- comienza encendiendo los dos actuadores.

        -- Esperamos hasta que se encienda el ventilador,
        -- con un limite de dos microsegundos.

        wait until salida_ventilacion = '1' for 2 us;

        -- Verificamos que tanto la iluminacion como
        -- la ventilacion se encuentren encendidas.

        assert salida_luz = '1' and
               salida_ventilacion = '1'
            report "Error al ingresar al modo automatico"
            severity failure;

        -- Guardamos el instante en el que se encendio
        -- el ventilador para medir la duracion de esta fase.

        inicio_fase := now;

        report "Modo automatico: activacion correcta"
            severity note;

        -- En modo automatico las salidas deben depender
        -- del programa y no del estado de los interruptores
        -- individuales de iluminacion y ventilacion.

        -- Mantenemos ambos interruptores en cero
        -- para comprobar que las salidas siguen encendidas.

        sw_luz         <= '0';
        sw_ventilacion <= '0';

        wait for 2 us;

        -- Los actuadores deben continuar encendidos
        -- mientras el programa realiza la temporizacion.

        assert salida_luz = '1' and
               salida_ventilacion = '1'
            report "Error: las entradas alteran el modo automatico"
            severity failure;


        -- Comprobacion de la temporizacion completa.

        -- Esta parte solamente se ejecuta cuando
        -- PRUEBA_LARGA tiene el valor true.

        -- La simulacion tarda mas porque necesitamos
        -- representar millones de ciclos de reloj.

        if PRUEBA_LARGA then

            -- Esperamos hasta que el programa termine
            -- la primera fase y apague el ventilador.

            -- Añadimos un microsegundo al tiempo maximo
            -- de espera para evitar quedarnos esperando
            -- indefinidamente si el sistema presenta un fallo.

            wait until salida_ventilacion = '0'
                for TIEMPO_AUTO + 1 us;

            -- En este punto los dos actuadores
            -- deben encontrarse apagados.

            assert salida_luz = '0' and
                   salida_ventilacion = '0'
                report "Error en apagado automatico"
                severity failure;

            -- Calculamos cuanto tiempo transcurrio
            -- desde que se encendieron los actuadores.

            -- El tiempo obtenido debe coincidir
            -- con el valor calculado en TIEMPO_AUTO.

            assert now - inicio_fase = TIEMPO_AUTO
                report "Error en tiempo de encendido"
                severity failure;

            -- Guardamos un nuevo instante de referencia
            -- para medir ahora la fase de apagado.

            inicio_fase := now;

            -- Esperamos que termine la siguiente temporizacion
            -- y que el programa encienda nuevamente el ventilador.

            wait until salida_ventilacion = '1'
                for TIEMPO_AUTO + 1 us;

            -- Verificamos que los dos actuadores
            -- hayan regresado al estado de encendido.

            assert salida_luz = '1' and
                   salida_ventilacion = '1'
                report "Error en reencendido automatico"
                severity failure;

            -- Comprobamos que el tiempo durante el cual
            -- estuvieron apagados tambien sea el esperado.

            assert now - inicio_fase = TIEMPO_AUTO
                report "Error en tiempo de apagado"
                severity failure;

            -- Si ambas fases tienen la duracion esperada,
            -- confirmamos el funcionamiento de la temporizacion.

            report "Temporizacion automatica correcta"
                severity note;

        end if;


        -- Regreso al funcionamiento manual.

        -- Cambiamos nuevamente el interruptor de modo a cero.

        -- Con esto queremos comprobar que el microcontrolador
        -- puede abandonar el modo automatico mientras
        -- se encuentra realizando la temporizacion.

        sw_modo <= '0';

        -- Durante el modo automatico, el programa consulta
        -- el interruptor de modo aproximadamente cada 16 ms.

        -- Por esta razon esperamos hasta 17 ms para permitir
        -- que la CPU detecte el cambio y actualice las salidas.

        wait until salida_luz = '0' and
                   salida_ventilacion = '0' for 17 ms;

        -- Como los interruptores individuales estan en cero,
        -- ambas salidas deben regresar al estado apagado.

        assert salida_luz = '0' and
               salida_ventilacion = '0'
            report "Error al regresar al modo manual"
            severity failure;

        -- Volvemos a probar algunas combinaciones manuales
        -- para comprobar que recuperamos el control individual
        -- de la iluminacion y la ventilacion.

        probar_manual('1', '0');
        probar_manual('0', '1');
        probar_manual('1', '1');


        -- Ultima comprobacion del reset.

        -- En la prueba anterior dejamos los dos actuadores
        -- encendidos para poder observar su apagado.

        -- Activamos nuevamente el reset.

        reset <= '1';

        -- Esperamos el flanco en el que se realiza el reinicio.

        wait until rising_edge(clk);
        wait for 1 ns;

        -- Independientemente del estado anterior del sistema,
        -- las dos salidas deben quedar en cero.

        assert salida_luz = '0' and
               salida_ventilacion = '0'
            report "Error: el reset no apaga las salidas"
            severity failure;

        -- Preparamos nuevamente las entradas para comprobar
        -- el comportamiento despues de liberar el reset.

        -- Dejamos los dos interruptores individuales en cero
        -- y conservamos el modo manual.

        sw_luz         <= '0';
        sw_ventilacion <= '0';
        reset          <= '0';

        -- Comprobamos que las dos salidas permanezcan apagadas.

        probar_manual('0', '0');

        -- Si llegamos hasta aqui sin que falle ningun assert,
        -- todas las pruebas que habilitamos fueron correctas.

        report "Todas las pruebas habilitadas finalizaron correctamente"
            severity note;

        -- Activamos fin para detener el proceso
        -- encargado de generar el reloj.

        fin <= true;

        -- Dejamos el proceso de pruebas en espera.

        wait;

    end process;

end architecture simulacion;