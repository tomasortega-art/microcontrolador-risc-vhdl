library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;  -- Permite sumar y restar valores de tipo unsigned.

entity alu is
    port (
        -- Operandos procedentes de los dos puertos de lectura del banco.
        dato_a      : in  std_logic_vector(7 downto 0);  -- Contenido de Rd.
        dato_b      : in  std_logic_vector(7 downto 0);  -- Contenido de Rs.

        -- Usamos los mismos códigos de 4 bits que definimos en la ISA.
        operacion   : in  std_logic_vector(3 downto 0);

        -- El resultado irá al MUX de escritura del banco.
        resultado   : out std_logic_vector(7 downto 0);

        -- Indica si los ocho bits del resultado actual valen cero.
        cero        : out std_logic
    );
end entity alu;
