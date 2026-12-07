library ieee;
use ieee.std_logic_1164.all;

-- 1. El banco de pruebas es el circuito de simulación completo.
-- Genera dentro de sí mismo el reloj, el reset y las órdenes del PC.
-- Por eso su entidad no necesita puertos externos.
entity tb_pc is
end entity tb_pc;

architecture simulacion of tb_pc is

    -- 2. Estos son los cables que conectaremos al PC.
    -- Empezamos con el reloj en '0' y las órdenes desactivadas.
    -- Inicializar estas entradas no reinicia el registro interno del PC:
    -- para eso tendremos que aplicar reset durante un flanco de subida.
    signal clk       : std_logic := '0';
    signal reset     : std_logic := '0';
    signal pc_inc    : std_logic := '0';
    signal pc_load   : std_logic := '0';
    signal jump_addr : std_logic_vector(7 downto 0) := (others => '0');

    -- Esta señal la maneja el PC. El testbench solamente observa su valor.
    signal pc_out    : std_logic_vector(7 downto 0);

    -- Un ciclo completo durará 10 ns: 5 ns por cada mitad del ciclo.
    constant SEMIPERIODO : time := 5 ns;

begin

    -- 3. Colocamos dentro del testbench una instancia del PC real.
    -- "work.pc" se refiere a la entidad pc que escribimos en pc.vhd.
    -- A la izquierda de => está el puerto del PC.
    -- A la derecha está el cable del testbench que conectamos a ese puerto.
    pc_en_prueba : entity work.pc(rtl)
        port map (
            clk       => clk,
            reset     => reset,
            pc_inc    => pc_inc,
            pc_load   => pc_load,
            jump_addr => jump_addr,
            pc_out    => pc_out
        );

    pruebas : process

        -- 4. Cada vez que escribamos "pulso;", generaremos un ciclo.
        -- Primero esperamos con el reloj bajo. Así, las órdenes que
        -- acabamos de colocar están estables antes del flanco de subida.
        procedure pulso is
        begin
            wait for SEMIPERIODO;
            clk <= '1';              -- Aquí sube el reloj: el PC toma la orden.
            wait for SEMIPERIODO;    -- Damos tiempo para observar la nueva salida.
            clk <= '0';              -- Dejamos preparado el siguiente ciclo.
        end procedure;

    begin

        -- PRUEBA 1. Reinicio
        -- Aplicamos reset y generamos el primer flanco de subida.
        -- (others => '0') en pc.vhd debe dejar los ocho bits en cero.
        reset <= '1';
        pulso;

        -- assert significa "compruebe que esta condición sea verdadera".
        -- Si es falsa, el simulador muestra el mensaje de report.
        assert pc_out = x"00"
            report "Prueba 1: el reset no llevo el PC a 0x00"
            severity failure;

        reset <= '0';

        -- PRUEBA 2. Avance
        -- El PC parte de 0. Dejamos pc_inc activo durante dos flancos.
        -- Debe avanzar exactamente una posición por cada uno.
        pc_inc <= '1';
        pulso;
        assert pc_out = x"01"
            report "Prueba 2: se esperaba 0x01 en el primer avance"
            severity failure;

        pulso;
        assert pc_out = x"02"
            report "Prueba 2: se esperaba 0x02 en el segundo avance"
            severity failure;

        -- PRUEBA 3. Retención
        -- Seguimos enviando reloj, pero retiramos la orden de avanzar.
        -- Esto representa, por ejemplo, un ciclo de decodificación:
        -- la CPU sigue trabajando y el PC debe conservar su dirección.
        pc_inc <= '0';
        pulso;
        assert pc_out = x"02"
            report "Prueba 3: el PC cambio sin recibir una orden"
            severity failure;

        -- PRUEBA 4. Salto
        -- x"14" son ocho bits escritos en hexadecimal: 00010100.
        -- jump_addr ofrece el destino y pc_load autoriza cargarlo.
        jump_addr <= x"14";
        pc_load   <= '1';
        pulso;
        assert pc_out = x"14"
            report "Prueba 4: el PC no cargo el destino 0x14"
            severity failure;

        -- PRUEBA 5. Prioridad del salto sobre el avance
        -- Activamos ambas órdenes a propósito. En pc.vhd comprobamos
        -- pc_load antes que pc_inc, así que debe ganar el salto.
        jump_addr <= x"FF";
        pc_inc    <= '1';            -- pc_load sigue activo desde la prueba 4.
        pulso;
        assert pc_out = x"FF"
            report "Prueba 5: el salto debe tener prioridad sobre el avance"
            severity failure;

        -- PRUEBA 6. Límite de ocho bits
        -- Quitamos la orden de salto y dejamos activo el incremento.
        -- Al sumar uno a 11111111, los ocho bits del PC quedan en cero.
        pc_load <= '0';
        pulso;
        assert pc_out = x"00"
            report "Prueba 6: despues de 0xFF se esperaba 0x00"
            severity failure;

        -- PRUEBA 7. Reinicio síncrono y prioridad del reset
        -- Primero dejamos el PC en 1 para poder observar el cambio a 0.
        pulso;                       -- pc_inc sigue activo.
        assert pc_out = x"01"
            report "Prueba 7: se esperaba 0x01 antes del reset"
            severity failure;

        -- Ahora activamos reset mientras el reloj está bajo.
        -- También pedimos un salto. Antes del flanco, el PC debe seguir en 1.
        reset     <= '1';
        pc_load   <= '1';
        jump_addr <= x"35";
        wait for 1 ns;
        assert pc_out = x"01"
            report "Prueba 7: el PC se reinicio antes del flanco"
            severity failure;

        -- En el flanco coinciden reset, salto y avance. Debe ganar reset.
        pulso;
        assert pc_out = x"00"
            report "Prueba 7: el reset debe tener la mayor prioridad"
            severity failure;

        report "PC: las siete pruebas finalizaron correctamente."
            severity note;

        -- El proceso queda en reposo. Como el reloj se genera con pulso,
        -- tampoco habrá más flancos después de la última prueba.
        wait;

    end process;

end architecture simulacion;