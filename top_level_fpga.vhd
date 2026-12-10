library ieee;
use ieee.std_logic_1164.all;

-- Modulo de integracion fisica para la tarjeta DE0.
-- Conserva top_level y sus componentes sin modificaciones.
entity top_level_fpga is
    port (
        clk                : in  std_logic;
        sw_luz             : in  std_logic;
        sw_ventilacion     : in  std_logic;
        sw_modo            : in  std_logic;
        salida_luz         : out std_logic;
        salida_ventilacion : out std_logic
    );
end entity top_level_fpga;

architecture estructural of top_level_fpga is

    -- 1. Registro de arranque: al configurar la FPGA comienza en cero.
    -- Cada flanco de subida introduce un uno.
    signal inicio : std_logic_vector(7 downto 0)
        := (others => '0');

    signal reset_interno : std_logic;
    signal luz_cpu       : std_logic;
    signal vent_cpu      : std_logic;

begin

    -- 2. Desplazamiento sincronizado con el reloj de 50 MHz.
    process (clk)
    begin
        if rising_edge(clk) then
            inicio <= inicio(6 downto 0) & '1';
        end if;
    end process;

    -- 3. Reset activo en uno durante ocho flancos de subida.
    -- Al llegar el uno al bit 7, se libera el reset.
    reset_interno <= not inicio(7);

    -- 4. Se conecta el microcontrolador original.
    -- El reset permanece interno, sin un cuarto interruptor.
    micro : entity work.top_level(estructural)
        port map (
            clk                => clk,
            reset              => reset_interno,
            sw_luz             => sw_luz,
            sw_ventilacion     => sw_ventilacion,
            sw_modo            => sw_modo,
            salida_luz         => luz_cpu,
            salida_ventilacion => vent_cpu
        );

    -- 5. Mantener las salidas logicas a cero mientras hay reset.
    -- Despues, cada salida depende del programa de la ROM.
    salida_luz <= luz_cpu
        when reset_interno = '0' else '0';

    salida_ventilacion <= vent_cpu
        when reset_interno = '0' else '0';

end architecture estructural;