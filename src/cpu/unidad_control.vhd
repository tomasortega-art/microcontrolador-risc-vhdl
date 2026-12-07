
library ieee;
use ieee.std_logic_1164.all;

entity unidad_control is
    port (
        clk              : in  std_logic;
        reset            : in  std_logic;

        -- Los cuatro bits superiores del IR identifican la instrucción.
        opcode           : in  std_logic_vector(3 downto 0);

        -- Valor guardado al finalizar la última operación de la ALU.
        -- JZ consulta esta bandera para decidir si carga el PC.
        bandera_z        : in  std_logic;

        -- Órdenes para el contador de programa y el registro de instrucción.
        pc_inc           : out std_logic;
        pc_load          : out std_logic;
        ir_load          : out std_logic;

        -- Órdenes para escribir en el banco de registros.
        banco_escribir   : out std_logic;
        sel_dato_banco   : out std_logic_vector(1 downto 0);

        -- Permite que el registro Z capture la salida "cero" de la ALU.
        z_escribir       : out std_logic;

        -- Órdenes hacia interfaz_io.
        leer             : out std_logic;
        escribir         : out std_logic
    );
end entity unidad_control;

architecture rtl of unidad_control is

    -- 1. Estos son los diez estados de nuestro diseño en papel.
    type tipo_estado is (
        FETCH_DIR, FETCH_IR, DECODE,
        EXEC_LDI, EXEC_ALU, LOAD_DIR, LOAD_REG,
        EXEC_STORE, EXEC_JMP, EXEC_JZ
    );

    signal estado_actual    : tipo_estado;
    signal estado_siguiente : tipo_estado;

    -- Los nombres hacen legible la selección del MUX en cada estado.
    constant DATO_INMEDIATO : std_logic_vector(1 downto 0) := "00";
    constant DATO_ALU       : std_logic_vector(1 downto 0) := "01";
    constant DATO_INTERFAZ  : std_logic_vector(1 downto 0) := "10";

begin

    -- 2. Memoria de la FSM: conserva el estado entre flancos.
    -- El reinicio es síncrono, igual que en el PC y en el IR.
    process (clk)
    begin
        if rising_edge(clk) then
            if reset = '1' then
                estado_actual <= FETCH_DIR;
            else
                estado_actual <= estado_siguiente;
            end if;
        end if;
    end process;

    -- 3. Lógica de control: durante cada ciclo prepara las señales
    -- que los demás módulos usarán en el próximo flanco de subida.
    process (estado_actual, opcode, bandera_z, reset)
    begin
        -- Por defecto, ninguna escritura está autorizada.
        -- Así, por ejemplo, DECODE puede examinar la instrucción
        -- sin modificar el PC, los registros, la RAM ni las salidas.
        pc_inc         <= '0';
        pc_load        <= '0';
        ir_load        <= '0';
        banco_escribir <= '0';
        z_escribir     <= '0';
        leer           <= '0';
        escribir       <= '0';

        -- El MUX siempre tiene una selección definida. Mientras
        -- banco_escribir sea cero, ese dato no se guarda.
        sel_dato_banco   <= DATO_INMEDIATO;
        estado_siguiente <= FETCH_DIR;

        -- Durante reset permanecen desactivadas las órdenes.
        if reset = '0' then
            case estado_actual is

                when FETCH_DIR =>
                    -- El PC ya está conectado a la dirección de la ROM.
                    -- En el flanco, la ROM registra la fila indicada.
                    -- El PC permanece quieto y el IR todavía no carga.
                    estado_siguiente <= FETCH_IR;

                when FETCH_IR =>
                    -- La ROM ya presenta la instrucción solicitada.
                    -- En el mismo flanco, el IR la captura y el PC avanza.
                    ir_load <= '1';
                    pc_inc  <= '1';
                    estado_siguiente <= DECODE;

                when DECODE =>
                    -- El opcode del IR elige el camino de ejecución.
                    case opcode is
                        when x"1" => estado_siguiente <= EXEC_LDI;
                        when x"2" => estado_siguiente <= LOAD_DIR;
                        when x"3" => estado_siguiente <= EXEC_STORE;

                        -- ADD, SUB, AND, OR, XOR y NOT comparten estado.
                        -- El propio opcode selecciona la operación de la ALU.
                        when x"4" | x"5" | x"6" | x"7" | x"8" | x"9" =>
                            estado_siguiente <= EXEC_ALU;

                        when x"A" => estado_siguiente <= EXEC_JMP;
                        when x"B" => estado_siguiente <= EXEC_JZ;

                        -- Política para códigos reservados: continuar
                        -- con la siguiente instrucción sin escribir datos.
                        when others => estado_siguiente <= FETCH_DIR;
                    end case;

                when EXEC_LDI =>
                    -- Rd recibe el inmediato de ocho bits del IR.
                    sel_dato_banco <= DATO_INMEDIATO;
                    banco_escribir <= '1';

                when EXEC_ALU =>
                    -- En el mismo flanco, Rd recibe el resultado y Z
                    -- guarda si ese resultado de ocho bits vale cero.
                    sel_dato_banco <= DATO_ALU;
                    banco_escribir <= '1';
                    z_escribir     <= '1';

                when LOAD_DIR =>
                    -- La interfaz inicia la lectura de RAM o captura
                    -- el puerto seleccionado. El byte estará disponible
                    -- después del flanco que cierra este estado.
                    leer <= '1';
                    estado_siguiente <= LOAD_REG;

                when LOAD_REG =>
                    -- Ahora sí podemos guardar el byte leído en Rd.
                    sel_dato_banco <= DATO_INTERFAZ;
                    banco_escribir <= '1';

                when EXEC_STORE =>
                    -- La interfaz usa la dirección del IR para decidir
                    -- si el dato del banco va a la RAM o a una salida.
                    escribir <= '1';

                when EXEC_JMP =>
                    -- El PC carga la dirección K que presenta el IR.
                    pc_load <= '1';

                when EXEC_JZ =>
                    -- Si Z vale 1, el PC carga K. Si vale 0, conserva
                    -- la dirección a la que ya avanzó en FETCH_IR.
                    pc_load <= bandera_z;

            end case;
        end if;
    end process;

end architecture rtl;