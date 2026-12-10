  library ieee;
use ieee.std_logic_1164.all;

entity top_level is
    port (
        clk                : in  std_logic;
        reset              : in  std_logic;

        sw_luz             : in  std_logic;
        sw_ventilacion     : in  std_logic;
        sw_modo            : in  std_logic;

        salida_luz         : out std_logic;
        salida_ventilacion : out std_logic
    );
end entity top_level;

architecture estructural of top_level is

    -- 1. Camino de búsqueda: PC -> ROM -> IR.
    -- Separamos la instrucción que entrega la ROM de la que guarda el IR.
    signal direccion_programa : std_logic_vector(7 downto 0);
    signal instruccion_rom    : std_logic_vector(15 downto 0);
    signal instruccion_ir     : std_logic_vector(15 downto 0);

    -- 2. Campos de la instrucción guardada en el IR.
    signal opcode : std_logic_vector(3 downto 0);
    signal rd     : std_logic_vector(1 downto 0);
    signal rs     : std_logic_vector(1 downto 0);
    signal k      : std_logic_vector(7 downto 0);

    -- 3. Buses de datos: todos transportan ocho bits.
    signal dato_a          : std_logic_vector(7 downto 0);
    signal dato_b          : std_logic_vector(7 downto 0);
    signal resultado_alu   : std_logic_vector(7 downto 0);
    signal dato_ram        : std_logic_vector(7 downto 0);
    signal dato_interfaz   : std_logic_vector(7 downto 0);
    signal dato_para_banco : std_logic_vector(7 downto 0);

    -- 4. Señales que genera la unidad de control.
    signal pc_inc         : std_logic;
    signal pc_load        : std_logic;
    signal ir_load        : std_logic;
    signal banco_escribir : std_logic;
    signal sel_dato_banco : std_logic_vector(1 downto 0);
    signal z_escribir     : std_logic;
    signal leer           : std_logic;
    signal escribir       : std_logic;

    -- La interfaz genera estas dos señales después de revisar la dirección.
    signal ram_habilitar : std_logic;
    signal ram_escribir  : std_logic;

    -- cero_alu refleja el resultado actual. bandera_z conserva el último
    -- valor que la FSM autorizó guardar al ejecutar una operación de ALU.
    signal cero_alu : std_logic;
    signal bandera_z : std_logic;

begin

    -- 5. Extraemos los campos de la instrucción.
    -- Son conexiones directas a grupos de bits del IR.
    -- Ejemplo: x"4100" se divide en opcode=4, Rd=00, Rs=01, K=00.
    -- Esa instrucción representa ADD R0, R1.
    opcode <= instruccion_ir(15 downto 12);
    rd     <= instruccion_ir(11 downto 10);
    rs     <= instruccion_ir(9 downto 8);
    k      <= instruccion_ir(7 downto 0);

    -- 6. Contador de programa.
    -- La dirección actual sale hacia la ROM. En JMP o JZ, el destino
    -- de salto llega desde el campo K de la instrucción guardada.
    u_pc : entity work.pc
        port map (
            clk       => clk,
            reset     => reset,
            pc_inc    => pc_inc,
            pc_load   => pc_load,
            jump_addr => k,
            pc_out    => direccion_programa
        );

    -- 7. ROM de programa y registro de instrucción.
    -- FETCH_DIR permite que la ROM lea la fila indicada por el PC.
    -- En FETCH_IR, el IR captura la palabra que ya entregó la ROM.
    u_rom : entity work.rom_programa
        port map (
            clk         => clk,
            direccion   => direccion_programa,
            instruccion => instruccion_rom
        );

    u_ir : entity work.ir
        port map (
            clk             => clk,
            reset           => reset,
            ir_load         => ir_load,
            instruccion_in  => instruccion_rom,
            instruccion_out => instruccion_ir
        );

    -- 8. Banco de registros.
    -- Rd selecciona el registro que aparece en dato_a y también
    -- el registro de destino cuando banco_escribir está activo.
    u_banco : entity work.banco_registros
        port map (
            clk            => clk,
            escribir       => banco_escribir,
            sel_rd         => rd,
            sel_rs         => rs,
            dato_escritura => dato_para_banco,
            dato_a         => dato_a,
            dato_b         => dato_b
        );

    -- 9. ALU.
    -- Recibe los dos operandos del banco. El opcode selecciona
    -- directamente la operación con la codificación de nuestra ISA.
    u_alu : entity work.alu
        port map (
            dato_a    => dato_a,
            dato_b    => dato_b,
            operacion => opcode,
            resultado => resultado_alu,
            cero      => cero_alu
        );

    -- 10. Registro de la bandera Z.
    -- Solo cambia durante reset o cuando la FSM activa z_escribir.
    -- Así, JZ puede consultar el resultado de una instrucción anterior.
    process (clk)
    begin
        if rising_edge(clk) then
            if reset = '1' then
                bandera_z <= '0';
            elsif z_escribir = '1' then
                bandera_z <= cero_alu;
            end if;
        end if;
    end process;

    -- 11. RAM de datos.
    -- K indica la celda y dato_a contiene el byte que escribe STORE.
    -- La interfaz habilita esta memoria solo para direcciones 0x00 a 0xEF.
    u_ram : entity work.ram_datos
        port map (
            clk          => clk,
            habilitar    => ram_habilitar,
            escribir     => ram_escribir,
            direccion    => k,
            dato_entrada => dato_a,
            dato_salida  => dato_ram
        );

    -- 12. Interfaz entre la CPU, la RAM y los pines físicos.
    -- En una lectura, dato_interfaz devuelve el byte de RAM o del switch.
    -- En una escritura, la dirección decide qué dispositivo recibe dato_a.
    u_interfaz : entity work.interfaz_io
        port map (
            clk                => clk,
            reset              => reset,
            leer               => leer,
            escribir           => escribir,
            direccion          => k,
            dato_escritura     => dato_a,
            dato_lectura       => dato_interfaz,
            ram_habilitar      => ram_habilitar,
            ram_escribir       => ram_escribir,
            ram_dato_salida    => dato_ram,
            sw_luz             => sw_luz,
            sw_ventilacion     => sw_ventilacion,
            sw_modo            => sw_modo,
            salida_luz         => salida_luz,
            salida_ventilacion => salida_ventilacion
        );

    -- 13. MUX de escritura del banco.
    -- La selección coincide con la que definimos en unidad_control.vhd:
    -- 00 para LDI, 01 para la ALU y 10 para LOAD.
    with sel_dato_banco select
        dato_para_banco <= k             when "00",
                           resultado_alu when "01",
                           dato_interfaz when "10",
                           x"00"         when others;

    -- 14. Unidad de control.
    -- Recibe el opcode y la bandera guardada. Sus salidas gobiernan
    -- los bloques anteriores durante los diez estados de la FSM.
    u_control : entity work.unidad_control
        port map (
            clk            => clk,
            reset          => reset,
            opcode         => opcode,
            bandera_z      => bandera_z,
            pc_inc         => pc_inc,
            pc_load        => pc_load,
            ir_load        => ir_load,
            banco_escribir => banco_escribir,
            sel_dato_banco => sel_dato_banco,
            z_escribir     => z_escribir,
            leer           => leer,
            escribir       => escribir
        );

end architecture estructural;