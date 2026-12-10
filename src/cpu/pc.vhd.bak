library ieee;
use ieee.std_logic_1164.all;  -- Define std_logic y std_logic_vector.
use ieee.numeric_std.all;     -- Permite sumar usando el tipo unsigned.

-- 1. Entidad: describe las conexiones externas del contador.
entity pc is
    port (
        clk       : in  std_logic;                     -- Reloj del sistema.
        reset     : in  std_logic;                     -- Reinicio activo en '1'.
        pc_inc    : in  std_logic;                     -- Orden de avanzar una fila.
        pc_load   : in  std_logic;                     -- Orden de cargar un salto.
        jump_addr : in  std_logic_vector(7 downto 0);  -- Dirección de destino.
        pc_out    : out std_logic_vector(7 downto 0)   -- Dirección enviada a la ROM.
    );
end entity pc;

architecture rtl of pc is

    -- 2. Registro interno: conserva la dirección entre flancos de reloj.
    -- unsigned permite tratar sus 8 bits como un número entre 0 y 255.
    signal direccion : unsigned(7 downto 0);

begin

    -- 3. El registro se actualiza únicamente en el flanco de subida.
    process (clk)
    begin
        if rising_edge(clk) then
            if reset = '1' then
                direccion <= (others => '0');      -- Reiniciar en la fila 0.
            elsif pc_load = '1' then
                direccion <= unsigned(jump_addr);  -- Cargar la dirección de salto.
            elsif pc_inc = '1' then
                direccion <= direccion + 1;       -- Avanzar a la siguiente fila.
            end if;
            -- Sin una orden activa, el registro conserva su dirección.
        end if;
    end process;

    -- 4. La ROM siempre ve la dirección que guarda actualmente el PC.
    pc_out <= std_logic_vector(direccion);

end architecture rtl;