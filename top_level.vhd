library ieee;
use ieee.std_logic_1164.all;

-- En este archivo reunimos todos los componentes
-- que hemos desarrollado por separado.

-- La idea es conectar cada modulo con los demas
-- mediante las señales que definimos en la arquitectura
-- de nuestro microcontrolador.

entity top_level is
    port (

        -- Reloj compartido por los componentes del sistema.
        clk                : in  std_logic;

        -- Señal de reinicio que recibimos desde top_level_fpga
        -- cuando trabajamos con la tarjeta fisica.
        reset              : in  std_logic;

        -- Entradas correspondientes a los tres interruptores
        -- que utilizamos para controlar la maqueta.

        sw_luz             : in  std_logic;
        sw_ventilacion     : in  std_logic;
        sw_modo            : in  std_logic;

        -- Salidas que utilizamos para controlar
        -- el LED y el ventilador.

        salida_luz         : out std_logic;
        salida_ventilacion : out std_logic
    );
end entity top_level;

architecture estructural of top_level is

    -- Comenzamos declarando las señales internas
    -- que necesitamos para conectar todos los componentes.


    -- Busqueda de instrucciones.

    -- En esta señal tenemos la direccion que genera el PC.
    -- La utilizamos para seleccionar una posicion de la ROM.

    signal direccion_programa : std_logic_vector(7 downto 0);

    -- Aqui recibimos los 16 bits de la instruccion
    -- que entrega la memoria ROM.

    signal instruccion_rom    : std_logic_vector(15 downto 0);

    -- Necesitamos otra señal para manejar la instruccion
    -- que ya se encuentra guardada dentro del IR.

    -- Separamos ambas señales porque la salida de la ROM
    -- puede cambiar mientras estamos ejecutando una instruccion.

    signal instruccion_ir     : std_logic_vector(15 downto 0);


    -- Campos de la instruccion.

    -- Dividimos los 16 bits de acuerdo con el formato
    -- que establecimos para nuestro conjunto de instrucciones.

    -- El opcode identifica la operacion que debemos realizar.

    signal opcode : std_logic_vector(3 downto 0);

    -- Rd selecciona el primer registro y tambien
    -- el destino de las operaciones que escriben en el banco.

    signal rd     : std_logic_vector(1 downto 0);

    -- Rs selecciona el segundo registro que necesitamos
    -- para las operaciones que utilizan dos operandos.

    signal rs     : std_logic_vector(1 downto 0);

    -- El campo K puede contener un dato inmediato,
    -- una direccion de memoria o una direccion de salto.
    -- Su interpretacion depende de la instruccion ejecutada.

    signal k      : std_logic_vector(7 downto 0);


    -- Señales utilizadas para transportar los datos.

    -- Estas dos señales llevan el contenido de los registros
    -- seleccionados hacia las entradas de la ALU.

    signal dato_a          : std_logic_vector(7 downto 0);
    signal dato_b          : std_logic_vector(7 downto 0);

    -- Aqui recibimos el resultado de la operacion
    -- aritmetica o logica realizada por la ALU.

    signal resultado_alu   : std_logic_vector(7 downto 0);

    -- Dato que entrega la RAM al realizar una lectura.

    signal dato_ram        : std_logic_vector(7 downto 0);

    -- Dato que devuelve la interfaz de entrada y salida.
    -- Puede venir de la RAM o de alguno de los interruptores.

    signal dato_interfaz   : std_logic_vector(7 downto 0);

    -- Esta señal contiene el dato que finalmente seleccionamos
    -- mediante el MUX para escribir en el banco de registros.

    signal dato_para_banco : std_logic_vector(7 downto 0);


    -- Señales procedentes de la unidad de control.

    -- Con estas dos señales podemos incrementar el PC
    -- o cargar una direccion directamente.

    signal pc_inc         : std_logic;
    signal pc_load        : std_logic;

    -- Permiso para guardar una nueva instruccion en el IR.

    signal ir_load        : std_logic;

    -- Permiso para modificar el contenido de un registro.

    signal banco_escribir : std_logic;

    -- Seleccion de la entrada que utilizaremos en el MUX.
    -- Necesitamos dos bits porque tenemos tres datos posibles.

    signal sel_dato_banco : std_logic_vector(1 downto 0);

    -- Permite actualizar el valor almacenado en la bandera Z.

    signal z_escribir     : std_logic;

    -- Ordenes de lectura y escritura que recibe la interfaz.

    signal leer           : std_logic;
    signal escribir       : std_logic;


    -- Estas señales las genera la propia interfaz
    -- despues de comprobar la direccion recibida.

    -- Solo se habilita la RAM cuando la direccion
    -- se encuentra dentro del espacio reservado para ella.

    signal ram_habilitar : std_logic;
    signal ram_escribir  : std_logic;


    -- Necesitamos diferenciar la salida cero de la ALU
    -- del valor que guardamos como bandera Z.

    -- cero_alu cambia dependiendo del resultado actual
    -- que este entregando la ALU.

    signal cero_alu : std_logic;

    -- bandera_z conserva el valor de la ultima operacion
    -- cuya actualizacion fue autorizada por la unidad de control.

    signal bandera_z : std_logic;

begin

    -- Separamos los campos de la instruccion.

    -- El IR entrega los 16 bits completos, por lo que
    -- debemos seleccionar los grupos de bits que necesita
    -- cada componente del procesador.

    -- Los cuatro bits superiores identifican la operacion.

    opcode <= instruccion_ir(15 downto 12);

    -- Los siguientes dos bits seleccionan Rd.

    rd     <= instruccion_ir(11 downto 10);

    -- Los otros dos bits seleccionan Rs.

    rs     <= instruccion_ir(9 downto 8);

    -- Los ocho bits inferiores corresponden al campo K.

    k      <= instruccion_ir(7 downto 0);

    -- Por ejemplo, si recibimos la instruccion 4100,
    -- tenemos un opcode de 4, Rd igual a 00 y Rs igual a 01.
    -- Esto representa la operacion ADD R0, R1.


    -- Conexion del contador de programa.

    -- Instanciamos el modulo PC que desarrollamos anteriormente.
    -- Mediante port map conectamos sus entradas y salidas
    -- con las señales internas de este archivo.

    u_pc : entity work.pc
        port map (

            -- Compartimos el reloj y el reset del sistema.

            clk       => clk,
            reset     => reset,

            -- La unidad de control decide cuando incrementar
            -- el contador o cargar una direccion de salto.

            pc_inc    => pc_inc,
            pc_load   => pc_load,

            -- En JMP y JZ utilizamos el campo K como destino.

            jump_addr => k,

            -- La direccion que genera el PC llega a la ROM.

            pc_out    => direccion_programa
        );


    -- Conexion de la memoria de programa.

    -- La ROM recibe la direccion que tiene guardada el PC
    -- y entrega la instruccion correspondiente.

    -- Nuestra ROM contiene las 43 instrucciones del programa,
    -- pero conservamos el bus de direccionamiento de ocho bits.

    u_rom : entity work.rom_programa
        port map (

            -- La lectura de la ROM depende del reloj.

            clk         => clk,

            -- Direccion procedente del contador de programa.

            direccion   => direccion_programa,

            -- Instruccion que posteriormente guardaremos en el IR.

            instruccion => instruccion_rom
        );


    -- Conexion del registro de instrucciones.

    -- Como la ROM tiene lectura sincrona, primero debemos
    -- esperar a que la instruccion este disponible.

    -- Despues la unidad de control activa ir_load
    -- durante el estado FETCH_IR.

    u_ir : entity work.ir
        port map (
            clk             => clk,
            reset           => reset,

            -- Permiso para cargar una nueva instruccion.

            ir_load         => ir_load,

            -- Recibimos la instruccion que entrega la ROM.

            instruccion_in  => instruccion_rom,

            -- La instruccion permanece guardada en el IR
            -- mientras realizamos su decodificacion y ejecucion.

            instruccion_out => instruccion_ir
        );


    -- Conexion del banco de registros.

    -- En este componente tenemos cuatro registros de ocho bits
    -- que utilizamos para almacenar operandos y resultados.

    u_banco : entity work.banco_registros
        port map (
            clk            => clk,

            -- La escritura se realiza solamente cuando
            -- la unidad de control la habilita.

            escribir       => banco_escribir,

            -- Seleccionamos los registros mediante los campos
            -- que extraemos de la instruccion guardada en el IR.

            sel_rd         => rd,
            sel_rs         => rs,

            -- Aqui conectamos la salida del multiplexor.

            -- Dependiendo de la instruccion podemos guardar
            -- un inmediato, un resultado de la ALU o un dato leido.

            dato_escritura => dato_para_banco,

            -- Por estas dos salidas entregamos el contenido
            -- de los registros seleccionados.

            dato_a         => dato_a,
            dato_b         => dato_b
        );


    -- Conexion de la ALU.

    -- La ALU recibe los operandos directamente
    -- desde las salidas del banco de registros.

    -- No necesitamos una señal adicional para seleccionar
    -- la operacion porque podemos utilizar el mismo opcode
    -- que definimos en nuestra ISA.

    u_alu : entity work.alu
        port map (

            -- Datos con los que realizamos la operacion.

            dato_a    => dato_a,
            dato_b    => dato_b,

            -- Aqui indicamos si queremos sumar, restar
            -- o realizar alguna operacion logica.

            operacion => opcode,

            -- Este resultado se envia hacia el multiplexor.

            resultado => resultado_alu,

            -- Tambien recibimos la indicacion de si
            -- el resultado de la operacion fue cero.

            cero      => cero_alu
        );


    -- Almacenamiento de la bandera Z.

    -- No podemos conectar directamente cero_alu
    -- a la unidad de control porque su valor puede cambiar
    -- cuando cambia el opcode o alguno de los operandos.

    -- Por eso utilizamos un registro para conservar el valor
    -- correspondiente a la ultima operacion autorizada.

    process (clk)
    begin
        if rising_edge(clk) then

            -- Durante el reinicio dejamos la bandera en cero.

            if reset = '1' then
                bandera_z <= '0';

            -- Solo actualizamos la bandera cuando la FSM
            -- activa la señal z_escribir.

            -- Esto ocurre durante las instrucciones de la ALU.

            elsif z_escribir = '1' then

                bandera_z <= cero_alu;

            end if;

            -- En las demas instrucciones conservamos el valor
            -- anterior para poder utilizarlo posteriormente.

            -- De esta manera JZ puede consultar el resultado
            -- de una operacion que ya fue ejecutada.

        end if;
    end process;


    -- Conexion de la memoria RAM.

    -- La RAM nos permite guardar datos que necesitamos
    -- recuperar durante la ejecucion del programa.

    -- En nuestro caso tenemos 240 posiciones de ocho bits,
    -- desde la direccion hexadecimal 00 hasta EF.

    u_ram : entity work.ram_datos
        port map (
            clk          => clk,

            -- Estas señales vienen de la interfaz,
            -- que previamente verifica la direccion.

            habilitar    => ram_habilitar,
            escribir     => ram_escribir,

            -- El campo K indica la posicion de la RAM
            -- a la que queremos acceder.

            direccion    => k,

            -- Durante STORE utilizamos el contenido de Rd,
            -- que se encuentra disponible en dato_a.

            dato_entrada => dato_a,

            -- En LOAD recibimos por aqui el contenido
            -- de la posicion de memoria seleccionada.

            dato_salida  => dato_ram
        );


    -- Conexion de la interfaz de entrada y salida.

    -- Este componente nos permite utilizar las mismas
    -- instrucciones LOAD y STORE tanto para la RAM
    -- como para los dispositivos externos.

    -- La diferencia esta en la direccion que recibe la interfaz.

    -- Por ejemplo, F0 corresponde al interruptor de iluminacion,
    -- mientras que F3 corresponde a la salida del LED.

    u_interfaz : entity work.interfaz_io
        port map (
            clk                => clk,
            reset              => reset,

            -- Ordenes que vienen desde la unidad de control.

            leer               => leer,
            escribir           => escribir,

            -- Utilizamos el campo K para identificar
            -- la memoria o el dispositivo al que queremos acceder.

            direccion          => k,

            -- Si estamos ejecutando un STORE, enviamos
            -- el dato que tenemos guardado en Rd.

            dato_escritura     => dato_a,

            -- Si estamos ejecutando un LOAD, recibimos
            -- el dato que ha recuperado la interfaz.

            dato_lectura       => dato_interfaz,

            -- La interfaz genera las ordenes necesarias
            -- para habilitar la RAM cuando corresponda.

            ram_habilitar      => ram_habilitar,
            ram_escribir       => ram_escribir,

            -- Conexion con la salida de lectura de la RAM.

            ram_dato_salida    => dato_ram,

            -- Conectamos los tres interruptores externos.

            sw_luz             => sw_luz,
            sw_ventilacion     => sw_ventilacion,
            sw_modo            => sw_modo,

            -- Finalmente conectamos las dos salidas
            -- encargadas de controlar los actuadores.

            salida_luz         => salida_luz,
            salida_ventilacion => salida_ventilacion
        );


    -- Multiplexor de escritura del banco de registros.

    -- Tenemos tres posibles datos que podemos guardar
    -- en el registro seleccionado.

    -- Para evitar tener tres entradas de escritura diferentes,
    -- utilizamos un multiplexor que selecciona solo un dato.

    -- La unidad de control se encarga de generar
    -- los dos bits necesarios para realizar esta seleccion.

    -- Cuando la seleccion vale 00, utilizamos el campo K.
    -- Esto corresponde a una instruccion LDI.

    -- Cuando vale 01, utilizamos el resultado de la ALU.

    -- Cuando vale 10, utilizamos el dato que viene
    -- de la RAM o de los dispositivos externos durante LOAD.

    -- Para cualquier otra combinacion entregamos cero.

    with sel_dato_banco select
        dato_para_banco <= k             when "00",
                           resultado_alu when "01",
                           dato_interfaz when "10",
                           x"00"         when others;

    -- El multiplexor solamente selecciona el dato.
    -- El registro donde se guarda sigue dependiendo de Rd.

    -- Ademas, necesitamos que banco_escribir este activo
    -- para que el dato seleccionado pueda almacenarse.


    -- Conexion de la unidad de control.

    -- Este es el componente encargado de coordinar
    -- el funcionamiento de todos los modulos anteriores.

    -- Recibe el opcode de la instruccion y la bandera Z
    -- para determinar las operaciones que debe realizar.

    -- Mediante los diez estados de nuestra FSM organizamos
    -- la busqueda, decodificacion y ejecucion de instrucciones.

    u_control : entity work.unidad_control
        port map (
            clk            => clk,
            reset          => reset,

            -- Informacion que necesita la unidad de control
            -- para interpretar y ejecutar la instruccion.

            opcode         => opcode,
            bandera_z      => bandera_z,

            -- Control del contador de programa.

            pc_inc         => pc_inc,
            pc_load        => pc_load,

            -- Control de la carga de instrucciones en el IR.

            ir_load        => ir_load,

            -- Control de escritura del banco de registros
            -- y seleccion del dato que vamos a guardar.

            banco_escribir => banco_escribir,
            sel_dato_banco => sel_dato_banco,

            -- Permiso para actualizar la bandera Z.

            z_escribir     => z_escribir,

            -- Control de las operaciones de lectura y escritura
            -- que se realizan a traves de la interfaz.

            leer           => leer,
            escribir       => escribir
        );

    -- Con estas conexiones queda integrado el microcontrolador.

    -- El funcionamiento de los actuadores depende del programa
    -- almacenado en la ROM y no de conexiones directas
    -- entre los interruptores y las salidas.

end architecture estructural;