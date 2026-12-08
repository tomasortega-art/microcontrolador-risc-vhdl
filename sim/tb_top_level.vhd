
library ieee;
use ieee.std_logic_1164.all;

entity tb_top_level is

    -- Activar en true para verificar los intervalos
    -- completos de tres segundos del modo automatico.
    generic (
        PRUEBA_LARGA : boolean := false
    );

end entity tb_top_level;

architecture simulacion of tb_top_level is

    -- 1. Senales de entrada del microcontrolador.

    signal clk   : std_logic := '0';
    signal reset : std_logic := '1';

    signal sw_luz         : std_logic := '0';
    signal sw_ventilacion : std_logic := '0';
    signal sw_modo        : std_logic := '0';

    -- 2. Senales de salida que vamos a comprobar.

    signal salida_luz         : std_logic;
    signal salida_ventilacion : std_logic;

    -- 3. Reloj de 50 MHz.
    -- Periodo completo = 20 ns.

    constant PERIODO : time := 20 ns;

    -- Duracion calculada de cada fase automatica.
    constant TIEMPO_AUTO : time := 150012245 * PERIODO;

    signal fin : boolean := false;

begin

    -- ==========================================
    -- 4. GENERACION DEL RELOJ
    -- ==========================================

    proceso_reloj : process
    begin
        while not fin loop
            clk <= '0';
            wait for PERIODO / 2;

            clk <= '1';
            wait for PERIODO / 2;
        end loop;

        wait;
    end process;

    -- ==========================================
    -- 5. INSTANCIA DEL MICROCOUTROLADOR
    -- ==========================================

    micro : entity work.top_level
        port map (
            clk                => clk,
            reset              => reset,
            sw_luz             => sw_luz,
            sw_ventilacion     => sw_ventilacion,
            sw_modo            => sw_modo,
            salida_luz         => salida_luz,
            salida_ventilacion => salida_ventilacion
        );

    -- ==========================================
    -- 6. PROCESO DE PRUEBAS
    -- ==========================================

    pruebas : process

        variable inicio_fase : time;

        -- Procedimiento reutilizable.
        -- Asigna los switches y comprueba las salidas.

        procedure probar_manual (
            luz  : std_logic;
            vent : std_logic
        ) is
        begin

            sw_luz         <= luz;
            sw_ventilacion <= vent;

            -- Permitimos que la CPU lea los switches
            -- y ejecute las instrucciones LOAD y STORE.

            wait for 2 us;

            assert salida_luz = luz
                report "Error en iluminacion manual"
                severity failure;

            assert salida_ventilacion = vent
                report "Error en ventilacion manual"
                severity failure;

        end procedure;

    begin

        -- ==========================================
        -- PRUEBA INICIAL: RESET
        -- ==========================================

        reset <= '1';

        wait until rising_edge(clk);
        wait for 1 ns;

        assert salida_luz = '0' and
               salida_ventilacion = '0'
            report "Error en reset inicial"
            severity failure;

        reset <= '0';

        -- ==========================================
        -- PRUEBAS DEL MODO MANUAL
        -- ==========================================

        sw_modo <= '0';

        probar_manual('0', '0');
        probar_manual('1', '0');
        probar_manual('0', '1');
        probar_manual('1', '1');
        probar_manual('0', '0');

        report "Modo manual: pruebas correctas"
            severity note;

        -- ==========================================
        -- PRUEBA DEL MODO AUTOMATICO
        -- ==========================================

        sw_modo <= '1';

        -- Esperamos que el programa active ambas salidas.

        wait until salida_ventilacion = '1' for 2 us;

        assert salida_luz = '1' and
               salida_ventilacion = '1'
            report "Error al ingresar al modo automatico"
            severity failure;

        inicio_fase := now;

        report "Modo automatico: activacion correcta"
            severity note;

        -- Los interruptores individuales deben
        -- dejar de controlar directamente las salidas.

        sw_luz         <= '0';
        sw_ventilacion <= '0';

        wait for 2 us;

        assert salida_luz = '1' and
               salida_ventilacion = '1'
            report "Error: las entradas alteran el modo automatico"
            severity failure;

        -- ==========================================
        -- PRUEBA OPCIONAL DE TEMPORIZACION COMPLETA
        -- ==========================================

        if PRUEBA_LARGA then

            wait until salida_ventilacion = '0'
                for TIEMPO_AUTO + 1 us;

            assert salida_luz = '0' and
                   salida_ventilacion = '0'
                report "Error en apagado automatico"
                severity failure;

            assert now - inicio_fase = TIEMPO_AUTO
                report "Error en tiempo de encendido"
                severity failure;

            inicio_fase := now;

            wait until salida_ventilacion = '1'
                for TIEMPO_AUTO + 1 us;

            assert salida_luz = '1' and
                   salida_ventilacion = '1'
                report "Error en reencendido automatico"
                severity failure;

            assert now - inicio_fase = TIEMPO_AUTO
                report "Error en tiempo de apagado"
                severity failure;

            report "Temporizacion automatica correcta"
                severity note;

        end if;

        -- ==========================================
        -- REGRESO AL MODO MANUAL
        -- ==========================================

        sw_modo <= '0';

        -- El programa consulta el modo durante
        -- la temporizacion, aproximadamente cada 16 ms.

        wait until salida_luz = '0' and
                   salida_ventilacion = '0' for 17 ms;

        assert salida_luz = '0' and
               salida_ventilacion = '0'
            report "Error al regresar al modo manual"
            severity failure;

        probar_manual('1', '0');
        probar_manual('0', '1');
        probar_manual('1', '1');

        -- ==========================================
        -- PRUEBA FINAL DEL RESET
        -- ==========================================

        reset <= '1';

        wait until rising_edge(clk);
        wait for 1 ns;

        assert salida_luz = '0' and
               salida_ventilacion = '0'
            report "Error: el reset no apaga las salidas"
            severity failure;

        -- Liberamos el reset para verificar que
        -- el programa puede comenzar nuevamente.

        sw_luz         <= '0';
        sw_ventilacion <= '0';
        reset          <= '0';

        probar_manual('0', '0');

        report "Todas las pruebas habilitadas finalizaron correctamente"
            severity note;

        fin <= true;

        wait;

    end process;

end architecture simulacion;
