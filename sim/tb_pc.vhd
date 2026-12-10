library ieee;
use ieee.std_logic_1164.all;

-- Este archivo lo utilizamos para comprobar el funcionamiento
-- del contador de programa antes de integrarlo con la CPU.

-- No necesitamos declarar entradas ni salidas externas,
-- ya que nosotros mismos vamos a generar las señales
-- necesarias para realizar las pruebas.

entity tb_pc is
end entity tb_pc;

architecture simulacion of tb_pc is

    -- Comenzamos declarando las señales que vamos a conectar
    -- con los puertos del contador de programa.

    -- Inicializamos el reloj en cero para poder generar
    -- posteriormente los flancos ascendentes.

    signal clk       : std_logic := '0';

    -- Inicialmente dejamos el reset desactivado.
    -- Lo activaremos durante la primera prueba.

    signal reset     : std_logic := '0';

    -- Con esta señal vamos a comprobar si el PC
    -- puede avanzar correctamente de una posicion a otra.

    signal pc_inc    : std_logic := '0';

    -- Nos permite comprobar la carga de direcciones de salto.

    signal pc_load   : std_logic := '0';

    -- Aqui colocaremos las diferentes direcciones
    -- a las que queremos hacer saltar el contador.

    signal jump_addr : std_logic_vector(7 downto 0) := (others => '0');

    -- Esta señal recibe la direccion que entrega el PC.
    -- El testbench no modifica directamente su valor,
    -- solamente lo observa para realizar las comprobaciones.

    signal pc_out    : std_logic_vector(7 downto 0);

    -- Definimos la duracion de cada mitad del ciclo de reloj.

    -- Para esta prueba utilizamos cinco nanosegundos
    -- con el reloj en cero y otros cinco con el reloj en uno.

    -- El periodo completo es de 10 ns.
    -- Este reloj solamente se utiliza en el testbench
    -- individual del PC, no es el reloj fisico de la DE0.

    constant SEMIPERIODO : time := 5 ns;

begin

    -- Instanciamos el contador de programa que queremos comprobar.
    -- De esta manera estamos probando el mismo componente
    -- que posteriormente forma parte del microcontrolador.

    -- Con port map conectamos los puertos del PC
    -- con las señales que declaramos anteriormente.

    pc_en_prueba : entity work.pc(rtl)
        port map (
            clk       => clk,
            reset     => reset,
            pc_inc    => pc_inc,
            pc_load   => pc_load,
            jump_addr => jump_addr,
            pc_out    => pc_out
        );


    -- Dentro de este proceso vamos a realizar las siete pruebas
    -- que consideramos necesarias para verificar el contador.

    pruebas : process

        -- Creamos un procedimiento para generar los pulsos de reloj.

        -- Asi evitamos tener que escribir las mismas instrucciones
        -- cada vez que necesitamos avanzar un ciclo.

        procedure pulso is
        begin

            -- Primero esperamos cinco nanosegundos.
            -- Esto permite que las señales de entrada
            -- esten disponibles antes de que suba el reloj.

            wait for SEMIPERIODO;

            -- Generamos el flanco ascendente.
            -- En este momento el PC realiza la operacion solicitada.

            clk <= '1';

            -- Esperamos otros cinco nanosegundos para que
            -- podamos comprobar el nuevo valor de la salida.

            wait for SEMIPERIODO;

            -- Regresamos el reloj a cero para dejarlo
            -- preparado para el siguiente pulso.

            clk <= '0';

        end procedure;

    begin

        -- Primera prueba: reinicio del contador.

        -- Activamos reset para comprobar que el PC
        -- pueda comenzar desde la direccion cero.

        -- Como el reset es sincrono, necesitamos generar
        -- un flanco ascendente para que tenga efecto.

        reset <= '1';
        pulso;

        -- Utilizamos assert para comparar el valor obtenido
        -- con el valor que esperamos recibir.

        -- Si la condicion no se cumple, report muestra
        -- el mensaje que describe el error encontrado.

        -- Con severity failure indicamos que se trata
        -- de un fallo en la prueba.

        assert pc_out = x"00"
            report "Prueba 1: el reset no llevo el PC a 0x00"
            severity failure;

        -- Una vez comprobado el reinicio, desactivamos reset
        -- para poder realizar las siguientes operaciones.

        reset <= '0';


        -- Segunda prueba: incremento del contador.

        -- Partimos desde cero y activamos la señal pc_inc.
        -- El contador debe aumentar una posicion
        -- por cada flanco ascendente que reciba.

        pc_inc <= '1';
        pulso;

        -- Despues del primer pulso esperamos obtener uno.

        assert pc_out = x"01"
            report "Prueba 2: se esperaba 0x01 en el primer avance"
            severity failure;

        -- Como pc_inc sigue activo, generamos otro pulso.
        -- En este caso el contador debe pasar de uno a dos.

        pulso;
        assert pc_out = x"02"
            report "Prueba 2: se esperaba 0x02 en el segundo avance"
            severity failure;


        -- Tercera prueba: conservacion de la direccion.

        -- Durante la ejecucion de una instruccion no siempre
        -- queremos que el PC avance.

        -- Por esta razon desactivamos pc_inc y generamos
        -- otro ciclo de reloj para comprobar que la direccion
        -- se mantenga sin cambios.

        pc_inc <= '0';
        pulso;

        -- El contador debe conservar el valor anterior,
        -- que en este caso corresponde a la direccion dos.

        assert pc_out = x"02"
            report "Prueba 3: el PC cambio sin recibir una orden"
            severity failure;


        -- Cuarta prueba: carga de una direccion de salto.

        -- Ahora queremos comprobar si podemos cargar
        -- una direccion sin tener que incrementar el PC.

        -- Elegimos la direccion 14 en hexadecimal,
        -- que corresponde al numero 20 en decimal.

        jump_addr <= x"14";

        -- Activamos la señal que autoriza la carga del salto.

        pc_load   <= '1';
        pulso;

        -- El contador debe tomar directamente el valor
        -- que colocamos en jump_addr.

        assert pc_out = x"14"
            report "Prueba 4: el PC no cargo el destino 0x14"
            severity failure;


        -- Quinta prueba: prioridad entre salto e incremento.

        -- En esta prueba dejamos activa la señal pc_load
        -- y tambien activamos pc_inc.

        -- Queremos comprobar que el contador respete
        -- el orden de prioridad que definimos en pc.vhd.

        -- Como el salto se evalua antes que el incremento,
        -- el PC debe cargar la direccion que le indiquemos.

        jump_addr <= x"FF";
        pc_inc    <= '1';

        pulso;

        -- Aunque ambas ordenes estan activas,
        -- esperamos obtener directamente FF.

        assert pc_out = x"FF"
            report "Prueba 5: el salto debe tener prioridad sobre el avance"
            severity failure;


        -- Sexta prueba: limite del contador de ocho bits.

        -- En la prueba anterior dejamos el PC en FF,
        -- que es el mayor numero representable con ocho bits.

        -- FF en hexadecimal equivale a 255 en decimal.

        -- Desactivamos el salto, pero dejamos activo pc_inc
        -- para comprobar que sucede al sumar uno a 255.

        pc_load <= '0';
        pulso;

        -- Como el contador solamente tiene ocho bits,
        -- al superar su valor maximo regresa a cero.

        -- Esta prueba verifica el ancho y funcionamiento del PC,
        -- independientemente del tamaño de la ROM.

        assert pc_out = x"00"
            report "Prueba 6: despues de 0xFF se esperaba 0x00"
            severity failure;


        -- Septima prueba: reset sincrono y orden de prioridad.

        -- Primero generamos otro pulso para dejar el contador en uno.
        -- La señal pc_inc continua activa desde la prueba anterior.

        pulso;

        assert pc_out = x"01"
            report "Prueba 7: se esperaba 0x01 antes del reset"
            severity failure;

        -- Ahora activamos el reset mientras el reloj esta en cero.

        -- Tambien solicitamos un salto a la direccion 35
        -- y mantenemos activa la orden de incremento.

        reset     <= '1';
        pc_load   <= '1';
        jump_addr <= x"35";

        -- Esperamos un nanosegundo sin generar un flanco.

        wait for 1 ns;

        -- Si el reset es realmente sincrono,
        -- el contador todavia debe conservar el valor uno.

        -- No debe reiniciarse inmediatamente
        -- por el simple hecho de activar reset.

        assert pc_out = x"01"
            report "Prueba 7: el PC se reinicio antes del flanco"
            severity failure;

        -- Ahora si generamos el flanco ascendente.

        -- En este momento coinciden las tres ordenes:
        -- reinicio, salto e incremento.

        -- El reset debe tener prioridad sobre las otras dos.

        pulso;

        -- Comprobamos que el resultado final sea cero
        -- y no la direccion de salto ni la direccion incrementada.

        assert pc_out = x"00"
            report "Prueba 7: el reset debe tener la mayor prioridad"
            severity failure;


        -- Si llegamos hasta este punto sin ningun fallo,
        -- significa que el contador supero las siete pruebas.

        report "PC: las siete pruebas finalizaron correctamente."
            severity note;

        -- Dejamos el proceso en espera para finalizar las pruebas.
        -- Como no volvemos a llamar al procedimiento pulso,
        -- tampoco se generan mas ciclos de reloj.

        wait;

    end process;

end architecture simulacion;