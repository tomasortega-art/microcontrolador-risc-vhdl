library ieee;
use ieee.std_logic_1164.all;

-- La unidad de control se encarga de coordinar los componentes
-- del procesador dependiendo de la instruccion que estemos ejecutando.

entity unidad_control is
    port (

        -- Reloj general del sistema.
        clk              : in  std_logic;

        -- Permite regresar la maquina de estados a su estado inicial.
        reset            : in  std_logic;

        -- Recibimos los cuatro bits superiores de la instruccion.
        -- Con estos bits sabemos que operacion debemos realizar.
        opcode           : in  std_logic_vector(3 downto 0);

        -- Recibimos el valor de la bandera Z.
        -- Esta bandera nos permite saber si el ultimo resultado
        -- guardado de la ALU fue igual a cero.
        -- La necesitamos principalmente para la instruccion JZ.

        bandera_z        : in  std_logic;

        -- Señales que enviamos al contador de programa.
        -- Una permite incrementar la direccion y la otra
        -- permite cargar directamente una direccion de salto.

        pc_inc           : out std_logic;
        pc_load          : out std_logic;

        -- Con esta señal le indicamos al IR cuando debe
        -- guardar la instruccion que viene de la ROM.
        ir_load          : out std_logic;

        -- Habilita la escritura de un dato en el banco de registros.
        banco_escribir   : out std_logic;

        -- Con estos dos bits seleccionamos la entrada del MUX
        -- que queremos utilizar para escribir en el banco.
        sel_dato_banco   : out std_logic_vector(1 downto 0);

        -- Permite guardar el estado de la salida cero de la ALU
        -- en el registro que utilizamos como bandera Z.
        z_escribir       : out std_logic;

        -- Estas señales se encargan de solicitar una lectura
        -- o una escritura a la interfaz de entrada y salida.
        -- La interfaz determina si estamos trabajando con la RAM
        -- o con alguno de los dispositivos externos.

        leer             : out std_logic;
        escribir         : out std_logic
    );
end entity unidad_control;

architecture rtl of unidad_control is

    -- Definimos los diez estados que necesitamos para ejecutar
    -- las instrucciones de nuestro procesador.

    -- FETCH, DECODE y EXECUTE son las tres etapas generales.
    -- Dentro de estas etapas tenemos diferentes estados
    -- para respetar los tiempos de funcionamiento de cada componente.

    type tipo_estado is (
        FETCH_DIR, FETCH_IR, DECODE,
        EXEC_LDI, EXEC_ALU, LOAD_DIR, LOAD_REG,
        EXEC_STORE, EXEC_JMP, EXEC_JZ
    );

    -- Necesitamos una señal para guardar el estado en el que
    -- nos encontramos actualmente.

    signal estado_actual    : tipo_estado;

    -- En esta otra señal definimos a que estado debemos pasar
    -- cuando llegue el siguiente flanco de reloj.

    signal estado_siguiente : tipo_estado;

    -- Estas constantes representan las tres posibles entradas
    -- del multiplexor que alimenta el banco de registros.

    -- 00: dato inmediato que viene de la instruccion.
    -- 01: resultado de una operacion de la ALU.
    -- 10: dato leido desde la RAM o un puerto de entrada.

    constant DATO_INMEDIATO : std_logic_vector(1 downto 0) := "00";
    constant DATO_ALU       : std_logic_vector(1 downto 0) := "01";
    constant DATO_INTERFAZ  : std_logic_vector(1 downto 0) := "10";

begin

    -- Este primer proceso se encarga de guardar el estado
    -- en el que se encuentra nuestra maquina.

    -- Los cambios de estado solamente se realizan cuando
    -- llega un flanco ascendente del reloj.

    process (clk)
    begin
        if rising_edge(clk) then

            -- Si el reset esta activo, comenzamos nuevamente
            -- desde la primera etapa de busqueda.

            if reset = '1' then
                estado_actual <= FETCH_DIR;

            else

                -- Si no hay reset, pasamos al estado que fue
                -- seleccionado por la logica de control.

                estado_actual <= estado_siguiente;

            end if;
        end if;
    end process;

    -- En este segundo proceso definimos que debe hacer el sistema
    -- dependiendo del estado actual y de la instruccion recibida.

    -- Tambien utilizamos la bandera Z porque algunas instrucciones
    -- necesitan conocer el resultado de una operacion anterior.

    -- Este proceso es combinacional, por lo que no necesita
    -- esperar directamente un flanco de reloj.

    process (estado_actual, opcode, bandera_z, reset)
    begin

        -- Antes de analizar los estados dejamos desactivadas
        -- todas las señales que permiten realizar cambios.

        -- Esto evita que se modifiquen los registros, la memoria
        -- o las salidas cuando no corresponde hacerlo.

        pc_inc         <= '0';
        pc_load        <= '0';
        ir_load        <= '0';
        banco_escribir <= '0';
        z_escribir     <= '0';
        leer           <= '0';
        escribir       <= '0';

        -- Le damos un valor inicial a la seleccion del MUX.
        -- Este dato no se guardara mientras la señal
        -- banco_escribir permanezca en cero.

        sel_dato_banco   <= DATO_INMEDIATO;

        -- Por defecto regresamos a buscar otra instruccion.
        -- Los estados que necesiten continuar con otra operacion
        -- cambiaran este valor mas adelante.

        estado_siguiente <= FETCH_DIR;

        -- Al definir estos valores por defecto evitamos dejar
        -- señales sin asignar en algunos caminos del proceso.

        -- Solamente ejecutamos las operaciones normales
        -- cuando el sistema no se encuentra en reset.

        if reset = '0' then
            case estado_actual is

                when FETCH_DIR =>

                    -- El PC mantiene disponible la direccion
                    -- de la instruccion que queremos buscar.

                    -- Como la lectura de la ROM es sincrona,
                    -- debemos esperar un flanco de reloj para
                    -- que la instruccion aparezca en su salida.

                    -- Todavia no habilitamos la carga del IR.

                    estado_siguiente <= FETCH_IR;

                when FETCH_IR =>

                    -- En este punto la ROM ya tiene disponible
                    -- la instruccion que solicitamos anteriormente.

                    -- Habilitamos la carga del IR para guardar
                    -- los 16 bits correspondientes a la instruccion.

                    ir_load <= '1';

                    -- Aprovechamos el mismo flanco para incrementar
                    -- el PC y preparar la siguiente direccion.

                    pc_inc  <= '1';

                    -- Una vez guardada la instruccion,
                    -- podemos comenzar a interpretarla.

                    estado_siguiente <= DECODE;

                when DECODE =>

                    -- Aqui revisamos los cuatro bits del opcode.
                    -- Dependiendo de su valor, seleccionamos
                    -- el estado encargado de ejecutar la instruccion.

                    -- En esta etapa todavia no modificamos
                    -- los datos del banco ni de la memoria.

                    case opcode is

                        -- LDI: cargar un valor inmediato.
                        when x"1" => estado_siguiente <= EXEC_LDI;

                        -- LOAD: comenzar la lectura de un dato.
                        when x"2" => estado_siguiente <= LOAD_DIR;

                        -- STORE: guardar un dato en memoria o salida.
                        when x"3" => estado_siguiente <= EXEC_STORE;

                        -- Las operaciones aritmeticas y logicas
                        -- pueden utilizar el mismo estado.

                        -- No necesitamos un estado diferente
                        -- para cada operacion porque la ALU
                        -- recibe directamente el opcode.

                        -- Aqui incluimos ADD, SUB, AND,
                        -- OR, XOR y NOT.

                        when x"4" | x"5" | x"6" | x"7" | x"8" | x"9" =>
                            estado_siguiente <= EXEC_ALU;

                        -- JMP: salto sin ninguna condicion.
                        when x"A" => estado_siguiente <= EXEC_JMP;

                        -- JZ: salto dependiendo de la bandera Z.
                        when x"B" => estado_siguiente <= EXEC_JZ;

                        -- Si llega un codigo que no utilizamos,
                        -- continuamos con la siguiente instruccion
                        -- sin modificar los datos del procesador.

                        when others => estado_siguiente <= FETCH_DIR;

                    end case;

                when EXEC_LDI =>

                    -- Para esta instruccion no necesitamos
                    -- consultar la RAM ni realizar una operacion.

                    -- El dato que queremos guardar ya se encuentra
                    -- en los ocho bits inferiores de la instruccion.

                    -- Seleccionamos la entrada del MUX que
                    -- corresponde al valor inmediato.

                    sel_dato_banco <= DATO_INMEDIATO;

                    -- Permitimos que el dato seleccionado
                    -- se guarde en el registro Rd.

                    banco_escribir <= '1';

                when EXEC_ALU =>

                    -- La ALU ya dispone de los operandos
                    -- que recibe desde el banco de registros.

                    -- Seleccionamos el resultado de la ALU
                    -- como entrada del banco.

                    sel_dato_banco <= DATO_ALU;

                    -- Habilitamos la escritura para guardar
                    -- el resultado en el registro Rd.

                    banco_escribir <= '1';

                    -- Al mismo tiempo guardamos la informacion
                    -- que indica si el resultado fue cero.

                    -- Asi podemos consultar este valor despues
                    -- mediante una instruccion JZ.

                    z_escribir     <= '1';

                when LOAD_DIR =>

                    -- Para realizar un LOAD necesitamos solicitar
                    -- primero la lectura del dato.

                    -- La interfaz revisara la direccion para saber
                    -- si debe leer la RAM o un interruptor.

                    leer <= '1';

                    -- Como la lectura es sincrona, necesitamos
                    -- esperar antes de guardar el dato en el banco.

                    estado_siguiente <= LOAD_REG;

                when LOAD_REG =>

                    -- Ya tenemos disponible el dato que solicitamos
                    -- durante el estado anterior.

                    -- Seleccionamos mediante el MUX el dato
                    -- que viene desde la interfaz.

                    sel_dato_banco <= DATO_INTERFAZ;

                    -- Ahora podemos guardar los ocho bits
                    -- en el registro seleccionado.

                    banco_escribir <= '1';

                    -- Por esta razon LOAD necesita un ciclo adicional
                    -- respecto a la mayoria de las otras instrucciones.

                when EXEC_STORE =>

                    -- Para ejecutar STORE utilizamos un dato
                    -- que ya se encuentra en el banco de registros.

                    -- La interfaz recibe este dato junto con
                    -- la direccion incluida en la instruccion.

                    -- Dependiendo de la direccion, el dato se
                    -- guardara en la RAM o en uno de los actuadores.

                    escribir <= '1';

                when EXEC_JMP =>

                    -- En este caso queremos cambiar directamente
                    -- la direccion que tiene guardada el PC.

                    -- La nueva direccion viene del campo K
                    -- de la instruccion que estamos ejecutando.

                    -- El salto se realiza sin ninguna condicion.

                    pc_load <= '1';

                when EXEC_JZ =>

                    -- Este salto depende del valor de la bandera Z.

                    -- Si Z vale uno, habilitamos la carga
                    -- de la nueva direccion en el PC.

                    -- Si Z vale cero, el PC conserva la direccion
                    -- a la que habia avanzado durante FETCH_IR.

                    -- Con esta instruccion podemos tomar decisiones
                    -- y controlar los ciclos de nuestro programa.

                    pc_load <= bandera_z;

            end case;
        end if;
    end process;

end architecture rtl;