library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity rom_programa is
    port (
        clk         : in  std_logic;
        direccion   : in  std_logic_vector(7 downto 0);
        instruccion : out std_logic_vector(15 downto 0)
    );
end entity rom_programa;

architecture rtl of rom_programa is

    -- ROM optimizada de 43 posiciones de 16 bits.
    -- Conservamos exclusivamente las instrucciones utilizadas.
    -- El bus de direccionamiento permanece de 8 bits.

    type memoria_t is array (0 to 42)
        of std_logic_vector(15 downto 0);

    constant programa : memoria_t := (

        -- ==========================================
        -- 1. DIAGNOSTICO INICIAL DE CPU Y RAM
        -- ==========================================

         0 => x"1005", -- LDI R0, 5
         1 => x"1403", -- LDI R1, 3
         2 => x"4100", -- ADD R0, R1
         3 => x"3010", -- STORE R0, RAM[0x10]
         4 => x"2810", -- LOAD R2, RAM[0x10]
         5 => x"1C08", -- LDI R3, 8
         6 => x"5B00", -- SUB R2, R3

        -- Si el resultado es cero, el diagnostico
        -- ha sido satisfactorio y podemos continuar.

         7 => x"B009", -- JZ 0x09
         8 => x"A008", -- JMP 0x08: bucle si falla

        -- ==========================================
        -- 2. SELECCION DEL MODO DE FUNCIONAMIENTO
        -- ==========================================

         9 => x"1401", -- R1 = 1, constante de trabajo

        10 => x"20F2", -- LOAD R0, switch de modo
        11 => x"6100", -- AND R0, R1

        -- Si Z = 1, el switch de modo vale cero.
        -- Saltamos al modo manual, fila 14 (0x0E).

        12 => x"B00E", -- JZ 0x0E
        13 => x"A013", -- JMP 0x13: modo automatico

        -- ==========================================
        -- 3. MODO MANUAL
        -- ==========================================

        -- Leer el interruptor de iluminacion
        -- y copiar su valor a la salida del LED.

        14 => x"20F0", -- LOAD R0, 0xF0
        15 => x"30F3", -- STORE R0, 0xF3

        -- Leer el interruptor de ventilacion
        -- y copiar su valor a la salida correspondiente.

        16 => x"20F1", -- LOAD R0, 0xF1
        17 => x"30F4", -- STORE R0, 0xF4

        -- Volver a consultar el interruptor de modo.

        18 => x"A00A", -- JMP 0x0A

        -- ==========================================
        -- 4. MODO AUTOMATICO
        -- ==========================================

        -- R0 contiene el estado de los actuadores.
        -- RAM[0x00] conserva dicho estado.

        19 => x"1001", -- LDI R0, 1
        20 => x"3000", -- STORE R0, RAM[0x00]
        21 => x"30F3", -- Actualizar iluminacion
        22 => x"30F4", -- Actualizar ventilacion

        -- ==========================================
        -- 5. TEMPORIZACION POR SOFTWARE
        -- ==========================================

        -- Los siguientes contadores generan
        -- aproximadamente 3 segundos a 50 MHz.

        23 => x"10BE", -- LDI R0, 190
        24 => x"3001", -- STORE R0, RAM[0x01]

        -- Contadores internos de ocho bits.
        -- Partir de cero y restar uno permite
        -- recorrer 256 valores hasta volver a cero.

        25 => x"1C00", -- LDI R3, 0
        26 => x"1800", -- LDI R2, 0
        27 => x"5900", -- SUB R2, R1
        28 => x"B01E", -- JZ 0x1E
        29 => x"A01B", -- JMP 0x1B

        30 => x"5D00", -- SUB R3, R1
        31 => x"B021", -- JZ 0x21
        32 => x"A01A", -- JMP 0x1A

        -- ==========================================
        -- 6. COMPROBAR SI CAMBIO EL MODO
        -- ==========================================

        -- Consultamos el switch periodicamente
        -- durante la temporizacion.

        33 => x"20F2", -- LOAD R0, switch de modo
        34 => x"6100", -- AND R0, R1
        35 => x"B00E", -- JZ: regresar al modo manual

        -- Recuperar y disminuir el contador externo.

        36 => x"2001", -- LOAD R0, RAM[0x01]
        37 => x"5100", -- SUB R0, R1
        38 => x"B028", -- JZ: termino la espera
        39 => x"A018", -- Continuar temporizacion

        -- ==========================================
        -- 7. CAMBIAR ESTADO DE LOS ACTUADORES
        -- ==========================================

        -- XOR con 1 permite cambiar:
        -- 0 a 1 y 1 a 0.

        40 => x"2000", -- LOAD R0, RAM[0x00]
        41 => x"8100", -- XOR R0, R1
        42 => x"A014"  -- Volver a actualizar salidas

    );

begin

    -- ==============================================
    -- 8. LECTURA SINCRONA Y VALIDACION DE DIRECCIONES
    -- ==============================================

    process (clk)

        -- Convierte la direccion de 8 bits del PC
        -- en un indice numerico.

        variable indice : natural range 0 to 255;

    begin

        if rising_edge(clk) then

            indice := to_integer(unsigned(direccion));

            -- Verificamos que la direccion corresponda
            -- a una posicion existente de nuestra ROM.
            -- programa'high representa el indice 42.

            if indice <= programa'high then

                instruccion <= programa(indice);

            else

                -- Si la direccion esta fuera del rango,
                -- entregamos un salto al bucle de error.
                -- No necesitamos almacenar posiciones
                -- adicionales para realizar esta accion.

                instruccion <= x"A008";

            end if;

        end if;

    end process;

end architecture rtl;