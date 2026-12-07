library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity rom_programa is
    port (
        clk         : in  std_logic;
        direccion   : in  std_logic_vector(7 downto 0);  -- Dirección del PC.
        instruccion : out std_logic_vector(15 downto 0)  -- Instrucción hacia el IR.
    );
end entity rom_programa;

architecture rtl of rom_programa is

    -- La ROM tiene 256 filas. Cada fila guarda una instrucción de 16 bits.
    type memoria_t is array (0 to 255) of std_logic_vector(15 downto 0);

    -- A la izquierda de => está la dirección de la fila en decimal.
    -- A la derecha está la instrucción codificada en hexadecimal.
    constant programa : memoria_t := (

        -- 1. Calcular 5 + 3 y guardar el resultado en la RAM.
         0 => x"1005",  -- LDI   R0, 5       R0 recibe 5.
         1 => x"1403",  -- LDI   R1, 3       R1 recibe 3.
         2 => x"4100",  -- ADD   R0, R1      R0 recibe 8.
         3 => x"3010",  -- STORE R0, 0x10    RAM[0x10] recibe 8.

        -- 2. Recuperar el dato de la RAM y comprobar su valor.
         4 => x"2810",  -- LOAD  R2, 0x10    R2 recibe el byte de RAM[0x10].
         5 => x"1C08",  -- LDI   R3, 8       R3 contiene el valor esperado.
         6 => x"5B00",  -- SUB   R2, R3      Si son iguales, el resultado es 0 y Z = 1.
         7 => x"B009",  -- JZ    0x09        Si Z = 1, saltar a la fila 9.

        -- 3. Si la comparación falla, la CPU llega aquí.
         8 => x"A008",  -- JMP   0x08        Repite la fila 8. La luz sigue apagada.

        -- 4. Si la comparación acierta, la CPU enciende la luz.
         9 => x"1001",  -- LDI   R0, 1       R0 recibe el valor de encendido.
        10 => x"30F3",  -- STORE R0, 0xF3    Escribe 1 en la salida de iluminación.
        11 => x"A00B",  -- JMP   0x0B        Repite la fila 11. La luz queda encendida.

        -- Las filas restantes también contienen una instrucción definida.
        others => x"A00B"
    );

begin

    -- Lectura síncrona: en cada flanco de subida, la ROM toma la dirección
    -- del PC. Después del flanco aparece la instrucción de esa fila.
    process (clk)
    begin
        if rising_edge(clk) then
            instruccion <= programa(to_integer(unsigned(direccion)));
        end if;
    end process;

end architecture rtl;