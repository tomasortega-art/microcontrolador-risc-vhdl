library ieee;
use ieee.std_logic_1164.all;  -- Define los tipos para las señales digitales.
use ieee.numeric_std.all;     -- Permite convertir la dirección en un índice.

entity rom_programa is
    port (
        clk         : in  std_logic;
        direccion   : in  std_logic_vector(7 downto 0);   -- Viene del PC.
        instruccion : out std_logic_vector(15 downto 0)   -- Va hacia el IR.
    );
end entity rom_programa;

architecture rtl of rom_programa is

    -- 1. Definimos la forma de la memoria.
    -- "0 to 255" enumera las 256 filas.
    -- "15 downto 0" indica que cada fila contiene 16 bits.
    type memoria_t is array (0 to 255) of std_logic_vector(15 downto 0);

    -- 2. Escribimos el programa de prueba.
    -- A la izquierda de => está el número de fila.
    -- A la derecha está la instrucción almacenada en esa fila.
    constant programa : memoria_t := (
        0 => x"1005",  -- LDI   R0, 5     | R0 recibe 5.
        1 => x"1403",  -- LDI   R1, 3     | R1 recibe 3.
        2 => x"4100",  -- ADD   R0, R1    | R0 recibe 5 + 3.
        3 => x"3010",  -- STORE R0, 0x10  | RAM[0x10] recibe 8.
        4 => x"A004",  -- JMP   0x04      | Vuelve a esta misma fila.

        -- Completamos las filas 5 a 255 con el mismo salto.
        -- Así todas las posiciones contienen una instrucción definida.
        others => x"A004"
    );

begin

    -- 3. Lectura síncrona: la ROM toma la dirección en el flanco de subida.
    process (clk)
    begin
        if rising_edge(clk) then

            -- Ejemplo: si direccion = "00000010",
            -- unsigned la interpreta como un número sin signo,
            -- to_integer obtiene el índice 2,
            -- y programa(2) entrega x"4100".
            instruccion <= programa(to_integer(unsigned(direccion)));

        end if;
    end process;

end architecture rtl;