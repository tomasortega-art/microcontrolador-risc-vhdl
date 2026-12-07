library ieee;
use ieee.std_logic_1164.all;

-- 1. El IR recibe una instrucción completa de la ROM.
-- Tanto la entrada como la salida tienen 16 bits.
entity ir is
    port (
        clk              : in  std_logic;
        reset            : in  std_logic;
        ir_load          : in  std_logic;
        instruccion_in   : in  std_logic_vector(15 downto 0);
        instruccion_out  : out std_logic_vector(15 downto 0)
    );
end entity ir;

architecture rtl of ir is

    -- 2. Este registro conserva los 16 bits entre flancos de reloj.
    signal instruccion_guardada : std_logic_vector(15 downto 0);

begin

    process (clk)
    begin
        if rising_edge(clk) then

            -- 3. Reinicio síncrono, igual que en el PC.
            -- En el flanco de subida, reset tiene prioridad sobre ir_load.
            if reset = '1' then
                instruccion_guardada <= (others => '0');

            -- 4. Si la unidad de control permite la carga,
            -- copiamos los 16 bits presentes en la salida de la ROM.
            elsif ir_load = '1' then
                instruccion_guardada <= instruccion_in;
            end if;

            -- Con reset = '0' e ir_load = '0', el registro conserva
            -- su instrucción, aunque cambie instruccion_in.
        end if;
    end process;

    -- 5. Los demás bloques pueden consultar continuamente la instrucción
    -- guardada. La unidad de control leerá el opcode de los bits 15 a 12.
    instruccion_out <= instruccion_guardada;

end architecture rtl;