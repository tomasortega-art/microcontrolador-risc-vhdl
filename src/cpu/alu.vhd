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

architecture rtl of alu is

    -- Usamos la misma señal interna para entregar el resultado al banco
    -- y para comprobar si ese resultado vale cero.
    signal resultado_alu : std_logic_vector(7 downto 0);

begin

    -- 1. Este proceso vuelve a evaluar la operación cuando cambia
    -- cualquiera de sus entradas. No espera un flanco de reloj.
    process (dato_a, dato_b, operacion)
    begin
        case operacion is

            when "0100" =>  -- ADD: Rd + Rs.
                -- unsigned interpreta los 8 bits como un número de 0 a 255.
                -- Convertimos la suma de vuelta al tipo del bus de salida.
                resultado_alu <= std_logic_vector(unsigned(dato_a) + unsigned(dato_b));

            when "0101" =>  -- SUB: Rd - Rs. El orden de los operandos importa.
                resultado_alu <= std_logic_vector(unsigned(dato_a) - unsigned(dato_b));

            when "0110" =>  -- AND: un bit vale 1 si ambos bits valen 1.
                resultado_alu <= dato_a and dato_b;

            when "0111" =>  -- OR: un bit vale 1 si al menos uno vale 1.
                resultado_alu <= dato_a or dato_b;

            when "1000" =>  -- XOR: un bit vale 1 si los dos bits son distintos.
                resultado_alu <= dato_a xor dato_b;

            when "1001" =>  -- NOT Rd: invierte cada bit de Rd. Solo usa dato_a.
                resultado_alu <= not dato_a;

            when others =>
                -- Para los demás opcodes damos una salida definida.
                -- La unidad de control decidirá cuándo utilizarla.
                resultado_alu <= (others => '0');

        end case;
    end process;

    -- 2. Entregamos los ocho bits calculados al resto del circuito.
    resultado <= resultado_alu;

    -- 3. Comparamos el resultado completo con 00000000.
    cero <= '1' when resultado_alu = x"00" else '0';

end architecture rtl;