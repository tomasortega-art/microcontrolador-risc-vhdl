library ieee;
use ieee.std_logic_1164.all;

-- Esta libreria nos permite manejar la direccion como
-- un numero para saber si pertenece o no a la RAM.
use ieee.numeric_std.all;

-- Esta interfaz permite comunicar nuestro procesador
-- con la memoria RAM y los dispositivos externos.

entity interfaz_io is
    port (

        -- Reloj general del microcontrolador.
        clk                : in  std_logic;

        -- Al reiniciar el sistema dejamos las salidas apagadas.
        reset              : in  std_logic;

        -- Estas dos señales vienen de la unidad de control.

        -- Leer se activa durante LOAD_DIR para solicitar un dato.
        leer               : in  std_logic;

        -- Escribir se activa durante EXEC_STORE para enviar un dato.
        escribir           : in  std_logic;

        -- Recibimos la direccion que viene del campo K
        -- de la instruccion almacenada en el IR.
        direccion          : in  std_logic_vector(7 downto 0);

        -- Aqui recibimos el contenido del registro Rd
        -- cuando queremos ejecutar una instruccion STORE.
        dato_escritura     : in  std_logic_vector(7 downto 0);

        -- Por esta salida enviamos el dato que ha sido leido,
        -- ya sea de la RAM o de alguno de los interruptores.

        -- Despues este dato pasa por el MUX para poder
        -- guardarlo en el banco de registros.
        dato_lectura       : out std_logic_vector(7 downto 0);

        -- Señal que utilizamos para habilitar la memoria RAM
        -- cuando la direccion corresponde a una de sus posiciones.
        ram_habilitar      : out std_logic;

        -- Nos permite indicar a la RAM si debe escribir
        -- o leer el contenido de la posicion seleccionada.
        ram_escribir       : out std_logic;

        -- Por esta entrada recibimos el dato que entrega la RAM
        -- despues de realizar una lectura.
        ram_dato_salida    : in  std_logic_vector(7 downto 0);

        -- Estas son las tres entradas externas del microcontrolador.
        -- Cada interruptor proporciona un valor de un solo bit.

        sw_luz             : in  std_logic;
        sw_ventilacion     : in  std_logic;
        sw_modo            : in  std_logic;

        -- Estas dos señales se conectan a los pines de salida
        -- de la FPGA para controlar los actuadores.

        salida_luz         : out std_logic;
        salida_ventilacion : out std_logic
    );
end entity interfaz_io;

architecture rtl of interfaz_io is

    -- Definimos las direcciones que corresponden
    -- a cada uno de nuestros dispositivos externos.

    -- Utilizamos constantes para no tener que escribir
    -- los valores hexadecimales cada vez que los necesitemos.

    -- Las primeras tres direcciones corresponden a las entradas.

    constant DIR_SW_LUZ     : std_logic_vector(7 downto 0) := x"F0";
    constant DIR_SW_VENT    : std_logic_vector(7 downto 0) := x"F1";
    constant DIR_SW_MODO    : std_logic_vector(7 downto 0) := x"F2";

    -- Las siguientes dos corresponden a las salidas.

    constant DIR_SAL_LUZ    : std_logic_vector(7 downto 0) := x"F3";
    constant DIR_SAL_VENT   : std_logic_vector(7 downto 0) := x"F4";

    -- Estas direcciones no son posiciones fisicas de la RAM.
    -- Solamente nos permiten identificar los dispositivos
    -- utilizando el mismo bus de direccionamiento.

    -- Con esta señal sabremos si la direccion recibida
    -- corresponde a alguna posicion de la memoria RAM.

    signal es_ram : std_logic;

    -- Los interruptores pueden cambiar de estado en cualquier momento,
    -- independientemente del reloj que utiliza nuestro procesador.

    -- Por esta razon utilizamos dos etapas de sincronizacion
    -- antes de trabajar con el valor de los interruptores.

    -- Cada etapa tiene tres bits, uno por cada entrada.
    -- Esto ayuda a reducir el riesgo de metaestabilidad.

    signal sw_etapa_1 : std_logic_vector(2 downto 0);
    signal sw_etapa_2 : std_logic_vector(2 downto 0);

    -- En esta señal guardamos temporalmente el dato
    -- que recuperamos de alguno de los interruptores.

    -- Aunque cada interruptor solamente entrega un bit,
    -- necesitamos manejar el dato con los ocho bits
    -- que utiliza el banco de registros.

    signal lectura_puerto : std_logic_vector(7 downto 0);

begin

    -- Primero comprobamos a que parte del mapa de memoria
    -- pertenece la direccion que estamos recibiendo.

    -- Si la direccion es menor que 240 en decimal,
    -- significa que estamos accediendo a la RAM.

    -- Este rango va desde 00 hasta EF en hexadecimal.
    -- Las direcciones desde F0 en adelante no habilitan la RAM.

    es_ram <= '1' when unsigned(direccion) < 240 else '0';

    -- Para habilitar la memoria necesitamos que la direccion
    -- pertenezca a la RAM y que exista una orden de acceso.

    -- Tambien comprobamos que el sistema no este en reset.

    ram_habilitar <= es_ram and (leer or escribir) and (not reset);

    -- Para escribir en la RAM necesitamos una direccion valida
    -- y que la unidad de control active la señal escribir.

    ram_escribir  <= es_ram and escribir and (not reset);

    -- Estas asignaciones son combinacionales.
    -- Necesitamos que las señales esten disponibles antes
    -- del flanco en el que la RAM realiza la operacion.


    -- Sincronizacion de los interruptores externos.

    process (clk)
    begin
        if rising_edge(clk) then

            -- Al reiniciar el sistema dejamos las dos etapas
            -- de sincronizacion con todos sus bits en cero.

            if reset = '1' then
                sw_etapa_1 <= (others => '0');
                sw_etapa_2 <= (others => '0');

            else

                -- Reunimos los tres interruptores en un vector
                -- utilizando el operador de concatenacion &.

                -- Bit 2: interruptor de modo.
                -- Bit 1: interruptor de ventilacion.
                -- Bit 0: interruptor de iluminacion.

                -- La primera etapa recibe directamente
                -- los valores de las entradas fisicas.

                sw_etapa_1 <= sw_modo & sw_ventilacion & sw_luz;

                -- La segunda etapa recibe el valor anterior
                -- que tenia almacenado la primera.

                -- Trabajaremos con esta segunda etapa
                -- cuando la CPU necesite leer un interruptor.

                sw_etapa_2 <= sw_etapa_1;

            end if;
        end if;
    end process;


    -- En este proceso realizamos las lecturas y escrituras
    -- que corresponden a los dispositivos externos.

    process (clk)
    begin
        if rising_edge(clk) then

            -- Primero comprobamos si estamos reiniciando el sistema.

            if reset = '1' then

                -- Limpiamos el ultimo dato que habiamos leido.

                lectura_puerto     <= (others => '0');

                -- Dejamos apagados los dos actuadores
                -- antes de comenzar a ejecutar el programa.

                salida_luz         <= '0';
                salida_ventilacion <= '0';

            elsif escribir = '1' then

                -- Cuando ejecutamos STORE recibimos un dato
                -- que ya se encuentra en el banco de registros.

                -- Revisamos la direccion para determinar
                -- cual de las dos salidas debemos actualizar.

                -- Aunque recibimos ocho bits, los actuadores
                -- solamente necesitan un bit para encenderse
                -- o apagarse.

                case direccion is

                    when DIR_SAL_LUZ =>

                        -- Si la direccion es F3, utilizamos
                        -- el bit menos significativo del dato
                        -- para controlar la salida de iluminacion.

                        salida_luz <= dato_escritura(0);

                    when DIR_SAL_VENT =>

                        -- Si la direccion es F4, hacemos lo mismo
                        -- con la salida de ventilacion.

                        salida_ventilacion <= dato_escritura(0);

                    when others =>

                        -- Si la direccion no corresponde a una
                        -- de nuestras salidas, no modificamos
                        -- el estado de los actuadores.

                        -- Si corresponde a la RAM, esta se encarga
                        -- de realizar su propia escritura.

                        null;

                end case;

                -- Cada salida conserva su estado hasta que
                -- reciba otra instruccion STORE o un reset.

            elsif leer = '1' then

                -- Esta parte se utiliza al ejecutar LOAD.

                -- Revisamos la direccion para saber cual
                -- de los tres interruptores debemos consultar.

                -- Añadimos siete ceros al bit que recibimos
                -- para formar un dato completo de ocho bits.

                -- Por ejemplo, si el interruptor vale uno,
                -- el dato que recibe la CPU sera 00000001.

                case direccion is

                    when DIR_SW_LUZ =>

                        -- Leemos el bit cero de la segunda
                        -- etapa de sincronizacion.

                        lectura_puerto <= "0000000" & sw_etapa_2(0);

                    when DIR_SW_VENT =>

                        -- El bit uno corresponde al interruptor
                        -- encargado de controlar la ventilacion.

                        lectura_puerto <= "0000000" & sw_etapa_2(1);

                    when DIR_SW_MODO =>

                        -- El bit dos corresponde al interruptor
                        -- con el que seleccionamos el modo.

                        -- Este dato se utiliza posteriormente
                        -- para decidir que parte del programa
                        -- almacenado en la ROM debemos ejecutar.

                        lectura_puerto <= "0000000" & sw_etapa_2(2);

                    when others =>

                        -- Si la direccion no corresponde a un
                        -- interruptor, dejamos este dato en cero.

                        -- Cuando la lectura es de la RAM,
                        -- utilizaremos directamente su salida.

                        lectura_puerto <= (others => '0');

                end case;
            end if;

            -- Si no recibimos ninguna orden, conservamos
            -- los valores que ya teniamos almacenados.

        end if;
    end process;


    -- Finalmente necesitamos seleccionar que dato
    -- vamos a devolver hacia el procesador.

    -- Si es_ram vale uno, entregamos el contenido
    -- de la posicion que hemos leido de la RAM.

    -- En caso contrario, entregamos el dato obtenido
    -- durante la lectura de los puertos externos.

    -- La direccion permanece estable en el IR durante
    -- LOAD_DIR y LOAD_REG, por lo que podemos utilizar
    -- es_ram para seleccionar correctamente el dato.

    dato_lectura <= ram_dato_salida when es_ram = '1' else lectura_puerto;

end architecture rtl;