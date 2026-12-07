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
