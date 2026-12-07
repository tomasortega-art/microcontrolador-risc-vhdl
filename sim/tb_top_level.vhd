library ieee;
use ieee.std_logic_1164.all;

-- El testbench no necesita puertos externos.
-- Él mismo genera las entradas y observa las salidas del microcontrolador.
entity tb_top_level is
end entity tb_top_level;

architecture simulacion of tb_top_level is

    -- Empezamos en reset para que el primer flanco lleve al PC a cero
    -- y coloque la unidad de control en FETCH_DIR.
    signal clk   : std_logic := '0';
    signal reset : std_logic := '1';

    -- Este programa comprueba CPU y RAM. Dejamos los switches en cero.
    signal sw_luz         : std_logic := '0';
    signal sw_ventilacion : std_logic := '0';
    signal sw_modo        : std_logic := '0';

    -- Estas señales las maneja el circuito que estamos probando.
    signal salida_luz         : std_logic;
    signal salida_ventilacion : std_logic;

    constant SEMIPERIODO : time := 5 ns;

begin

    -- 1. Instanciamos el microcontrolador completo.
    -- Dentro de esta instancia están el PC, la ROM, el IR, el banco,
    -- la ALU, la RAM, la interfaz de E/S y la unidad de control.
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

    pruebas : process

        -- Un pulso genera un flanco de subida y uno de bajada.
        -- Cuando regresa el procedimiento, las salidas ya tuvieron
        -- medio período para reflejar la acción del flanco de subida.
        procedure pulso is
        begin
            wait for SEMIPERIODO;
            clk <= '1';
            wait for SEMIPERIODO;
            clk <= '0';
        end procedure;

    begin

        -- 2. Aplicamos el reinicio síncrono durante un flanco.
        pulso;

        assert salida_luz = '0' and salida_ventilacion = '0'
            report "Fallo: las salidas deben estar apagadas tras el reset."
            severity failure;

        -- 3. Liberamos el reinicio. Desde aquí la CPU ejecuta la ROM.
        -- El testbench solamente proporciona el reloj.
        reset <= '0';

        -- En la ruta correcta se ejecutan diez instrucciones:
        -- nueve de cuatro ciclos y un LOAD de cinco ciclos.
        -- Por tanto, la luz debe encenderse en el ciclo 41.
        for ciclo in 1 to 40 loop
            pulso;

            assert salida_luz = '0'
                report "Fallo: la luz se encendio antes del STORE de confirmacion."
                severity failure;

            assert salida_ventilacion = '0'
                report "Fallo: se modifico la salida de ventilacion."
                severity failure;
        end loop;

        -- 4. Este flanco completa STORE R0, 0xF3.
        pulso;

        assert salida_luz = '1' and salida_ventilacion = '0'
            report "Fallo: en el ciclo 41 se esperaba luz encendida y ventilacion apagada."
            severity failure;

        -- 5. Dejamos ejecutar dos vueltas del JMP final.
        -- La interfaz debe conservar el valor escrito en la salida.
        for ciclo in 1 to 8 loop
            pulso;

            assert salida_luz = '1' and salida_ventilacion = '0'
                report "Fallo: las salidas cambiaron durante el salto final."
                severity failure;
        end loop;

        report "Prueba de integracion completada correctamente."
            severity note;

        wait;
    end process;

end architecture simulacion;