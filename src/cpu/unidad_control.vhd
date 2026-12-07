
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

 