library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;  -- Permite convertir un selector en un índice.

entity banco_registros is
    port (
        clk              : in  std_logic;
        escribir         : in  std_logic;  -- Permiso de la unidad de control.

        -- Cada selector tiene 2 bits para elegir entre cuatro registros:
        -- "00" = R0, "01" = R1, "10" = R2 y "11" = R3.
        sel_rd           : in  std_logic_vector(1 downto 0);
        sel_rs           : in  std_logic_vector(1 downto 0);

        -- Aquí llegará el dato elegido por el MUX de escritura.
        -- Puede venir del IR (LDI), de la interfaz (LOAD) o de la ALU.
        dato_escritura   : in  std_logic_vector(7 downto 0);

        -- Estas son las dos flechas que dibujamos del banco a la ALU.
        dato_a           : out std_logic_vector(7 downto 0);
        dato_b           : out std_logic_vector(7 downto 0)
    );
end entity banco_registros;

architecture rtl of banco_registros is

    -- 1. Definimos cuatro posiciones, cada una con espacio para 8 bits.
    -- registros(0) representa R0; registros(3) representa R3.
    type tipo_banco is array (0 to 3) of std_logic_vector(7 downto 0);
    signal registros : tipo_banco;

begin

    -- 2. Lectura combinacional: ambas salidas están disponibles a la vez.
    -- Por ejemplo, con sel_rd = "00" y sel_rs = "01",
    -- dato_a muestra el contenido de R0 y dato_b el contenido de R1.
    dato_a <= registros(to_integer(unsigned(sel_rd)));
    dato_b <= registros(to_integer(unsigned(sel_rs)));

    -- 3. Escritura síncrona: solo se modifica un registro por flanco.
    process (clk)
    begin
        if rising_edge(clk) then
            if escribir = '1' then

                -- sel_rd indica DÓNDE guardar.
                -- dato_escritura contiene QUÉ guardar.
                registros(to_integer(unsigned(sel_rd))) <= dato_escritura;

            end if;
            -- Si escribir = '0', los cuatro registros conservan su valor.
        end if;
    end process;

end architecture rtl;