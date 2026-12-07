library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity interfaz_io is
    port (
        clk                : in  std_logic;
        reset              : in  std_logic;

        -- Órdenes de la unidad de control:
        -- leer se activa en LOAD_DIR y escribir en EXEC_STORE.
        leer               : in  std_logic;
        escribir           : in  std_logic;

        -- La dirección viene del campo K de la instrucción.
        -- En STORE, dato_escritura viene del registro fuente.
        direccion          : in  std_logic_vector(7 downto 0);
        dato_escritura     : in  std_logic_vector(7 downto 0);

        -- En LOAD_REG, el MUX del banco seleccionará este byte.
        dato_lectura       : out std_logic_vector(7 downto 0);

        -- Conexión con el módulo ram_datos.
        -- En el top_level conectaremos direccion y dato_escritura
        -- también a las entradas correspondientes de la RAM.
        ram_habilitar      : out std_logic;
        ram_escribir       : out std_logic;
        ram_dato_salida    : in  std_logic_vector(7 downto 0);

        -- Pines físicos de entrada y salida de la FPGA.
        sw_luz             : in  std_logic;
        sw_ventilacion     : in  std_logic;
        sw_modo            : in  std_logic;
        salida_luz         : out std_logic;
        salida_ventilacion : out std_logic
    );
end entity interfaz_io;

architecture rtl of interfaz_io is

    -- Asignamos nombres a las direcciones para que el mapa sea legible.
    constant DIR_SW_LUZ     : std_logic_vector(7 downto 0) := x"F0";
    constant DIR_SW_VENT    : std_logic_vector(7 downto 0) := x"F1";
    constant DIR_SW_MODO    : std_logic_vector(7 downto 0) := x"F2";
    constant DIR_SAL_LUZ    : std_logic_vector(7 downto 0) := x"F3";
    constant DIR_SAL_VENT   : std_logic_vector(7 downto 0) := x"F4";

    signal es_ram : std_logic;

    -- Los switches físicos pueden cambiar entre dos flancos del reloj.
    -- Cada entrada pasa por dos registros antes de que la lea la CPU.
    signal sw_etapa_1 : std_logic_vector(2 downto 0);
    signal sw_etapa_2 : std_logic_vector(2 downto 0);

    -- Aquí conservamos el byte leído de un puerto hasta LOAD_REG.
    signal lectura_puerto : std_logic_vector(7 downto 0);

begin

    -- 1. Decodificación de RAM.
    -- Las direcciones menores que 240 van de 0x00 a 0xEF.
    es_ram <= '1' when unsigned(direccion) < 240 else '0';

    -- Estas órdenes son combinacionales: deben llegar a la RAM
    -- ANTES del flanco en que la RAM realiza la lectura o escritura.
    ram_habilitar <= es_ram and (leer or escribir) and (not reset);
    ram_escribir  <= es_ram and escribir and (not reset);

    -- 2. Sincronización de los switches.
    -- El operador & reúne los tres bits en un vector:
    -- bit 2 = modo, bit 1 = ventilación, bit 0 = iluminación.
    process (clk)
    begin
        if rising_edge(clk) then
            if reset = '1' then
                sw_etapa_1 <= (others => '0');
                sw_etapa_2 <= (others => '0');
            else
                sw_etapa_1 <= sw_modo & sw_ventilacion & sw_luz;
                sw_etapa_2 <= sw_etapa_1;
            end if;
        end if;
    end process;

    -- 3. Acceso a los puertos.
    process (clk)
    begin
        if rising_edge(clk) then
            if reset = '1' then
                lectura_puerto     <= (others => '0');
                salida_luz         <= '0';
                salida_ventilacion <= '0';

            elsif escribir = '1' then
                -- STORE: solo se actualiza la salida seleccionada.
                -- Cada actuador necesita un bit y conserva su valor
                -- hasta que llegue otra escritura o un reinicio.
                case direccion is
                    when DIR_SAL_LUZ =>
                        salida_luz <= dato_escritura(0);

                    when DIR_SAL_VENT =>
                        salida_ventilacion <= dato_escritura(0);

                    when others =>
                        null;
                end case;

            elsif leer = '1' then
                -- LOAD_DIR: capturamos una muestra del switch.
                -- Siete ceros y el bit leído forman un byte de valor 0 o 1.
                case direccion is
                    when DIR_SW_LUZ =>
                        lectura_puerto <= "0000000" & sw_etapa_2(0);

                    when DIR_SW_VENT =>
                        lectura_puerto <= "0000000" & sw_etapa_2(1);

                    when DIR_SW_MODO =>
                        lectura_puerto <= "0000000" & sw_etapa_2(2);

                    when others =>
                        lectura_puerto <= (others => '0');
                end case;
            end if;
        end if;
    end process;

    -- 4. Camino de regreso hacia la CPU.
    -- El IR mantiene la dirección estable durante LOAD_DIR y LOAD_REG.
    -- Por eso podemos usar es_ram para elegir qué byte recibe el banco.
    dato_lectura <= ram_dato_salida when es_ram = '1' else lectura_puerto;

end architecture rtl;