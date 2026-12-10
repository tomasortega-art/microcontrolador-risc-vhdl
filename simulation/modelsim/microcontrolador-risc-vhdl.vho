-- Copyright (C) 1991-2013 Altera Corporation
-- Your use of Altera Corporation's design tools, logic functions 
-- and other software and tools, and its AMPP partner logic 
-- functions, and any output files from any of the foregoing 
-- (including device programming or simulation files), and any 
-- associated documentation or information are expressly subject 
-- to the terms and conditions of the Altera Program License 
-- Subscription Agreement, Altera MegaCore Function License 
-- Agreement, or other applicable license agreement, including, 
-- without limitation, that your use is for the sole purpose of 
-- programming logic devices manufactured by Altera and sold by 
-- Altera or its authorized distributors.  Please refer to the 
-- applicable agreement for further details.

-- VENDOR "Altera"
-- PROGRAM "Quartus II 64-Bit"
-- VERSION "Version 13.1.0 Build 162 10/23/2013 SJ Web Edition"

-- DATE "12/08/2026 16:58:57"

-- 
-- Device: Altera EP3C16F484C6 Package FBGA484
-- 

-- 
-- This VHDL file should be used for ModelSim-Altera (VHDL) only
-- 

LIBRARY ALTERA;
LIBRARY CYCLONEIII;
LIBRARY IEEE;
USE ALTERA.ALTERA_PRIMITIVES_COMPONENTS.ALL;
USE CYCLONEIII.CYCLONEIII_COMPONENTS.ALL;
USE IEEE.STD_LOGIC_1164.ALL;

ENTITY 	top_level_fpga IS
    PORT (
	clk : IN std_logic;
	sw_luz : IN std_logic;
	sw_ventilacion : IN std_logic;
	sw_modo : IN std_logic;
	salida_luz : BUFFER std_logic;
	salida_ventilacion : BUFFER std_logic
	);
END top_level_fpga;

-- Design Ports Information
-- salida_luz	=>  Location: PIN_AA20,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 8mA
-- salida_ventilacion	=>  Location: PIN_AB20,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 8mA
-- clk	=>  Location: PIN_G21,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: Default
-- sw_modo	=>  Location: PIN_AA15,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: Default
-- sw_luz	=>  Location: PIN_AB16,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: Default
-- sw_ventilacion	=>  Location: PIN_AA16,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: Default


ARCHITECTURE structure OF top_level_fpga IS
SIGNAL gnd : std_logic := '0';
SIGNAL vcc : std_logic := '1';
SIGNAL unknown : std_logic := 'X';
SIGNAL devoe : std_logic := '1';
SIGNAL devclrn : std_logic := '1';
SIGNAL devpor : std_logic := '1';
SIGNAL ww_devoe : std_logic;
SIGNAL ww_devclrn : std_logic;
SIGNAL ww_devpor : std_logic;
SIGNAL ww_clk : std_logic;
SIGNAL ww_sw_luz : std_logic;
SIGNAL ww_sw_ventilacion : std_logic;
SIGNAL ww_sw_modo : std_logic;
SIGNAL ww_salida_luz : std_logic;
SIGNAL ww_salida_ventilacion : std_logic;
SIGNAL \micro|u_rom|Mux15_rtl_0|auto_generated|ram_block1a0_PORTAADDR_bus\ : std_logic_vector(7 DOWNTO 0);
SIGNAL \micro|u_rom|Mux15_rtl_0|auto_generated|ram_block1a0_PORTADATAOUT_bus\ : std_logic_vector(17 DOWNTO 0);
SIGNAL \micro|u_ram|memoria_rtl_0|auto_generated|ram_block1a0_PORTADATAIN_bus\ : std_logic_vector(35 DOWNTO 0);
SIGNAL \micro|u_ram|memoria_rtl_0|auto_generated|ram_block1a0_PORTAADDR_bus\ : std_logic_vector(7 DOWNTO 0);
SIGNAL \micro|u_ram|memoria_rtl_0|auto_generated|ram_block1a0_PORTBADDR_bus\ : std_logic_vector(7 DOWNTO 0);
SIGNAL \micro|u_ram|memoria_rtl_0|auto_generated|ram_block1a0_PORTBDATAOUT_bus\ : std_logic_vector(35 DOWNTO 0);
SIGNAL \clk~inputclkctrl_INCLK_bus\ : std_logic_vector(3 DOWNTO 0);
SIGNAL \salida_luz~output_o\ : std_logic;
SIGNAL \salida_ventilacion~output_o\ : std_logic;
SIGNAL \clk~input_o\ : std_logic;
SIGNAL \clk~inputclkctrl_outclk\ : std_logic;
SIGNAL \micro|u_pc|Add0~0_combout\ : std_logic;
SIGNAL \inicio[0]~feeder_combout\ : std_logic;
SIGNAL \inicio[2]~feeder_combout\ : std_logic;
SIGNAL \inicio[3]~feeder_combout\ : std_logic;
SIGNAL \inicio[4]~feeder_combout\ : std_logic;
SIGNAL \inicio[5]~feeder_combout\ : std_logic;
SIGNAL \inicio[6]~feeder_combout\ : std_logic;
SIGNAL \micro|u_control|estado_actual~20_combout\ : std_logic;
SIGNAL \micro|u_control|estado_actual.DECODE~q\ : std_logic;
SIGNAL \micro|u_pc|Add0~1\ : std_logic;
SIGNAL \micro|u_pc|Add0~3_combout\ : std_logic;
SIGNAL \micro|u_pc|Add0~4\ : std_logic;
SIGNAL \micro|u_pc|Add0~7\ : std_logic;
SIGNAL \micro|u_pc|Add0~10\ : std_logic;
SIGNAL \micro|u_pc|Add0~13\ : std_logic;
SIGNAL \micro|u_pc|Add0~15_combout\ : std_logic;
SIGNAL \micro|u_rom|Mux15_rtl_0|auto_generated|ram_block1a7\ : std_logic;
SIGNAL \micro|u_ir|instruccion_guardada~6_combout\ : std_logic;
SIGNAL \micro|u_pc|Add0~16\ : std_logic;
SIGNAL \micro|u_pc|Add0~19\ : std_logic;
SIGNAL \micro|u_pc|Add0~21_combout\ : std_logic;
SIGNAL \micro|u_pc|Add0~23_combout\ : std_logic;
SIGNAL \micro|u_pc|direccion[3]~0_combout\ : std_logic;
SIGNAL \micro|u_rom|Mux15_rtl_0|auto_generated|ram_block1a6\ : std_logic;
SIGNAL \micro|u_ir|instruccion_guardada~5_combout\ : std_logic;
SIGNAL \micro|u_pc|Add0~18_combout\ : std_logic;
SIGNAL \micro|u_pc|Add0~20_combout\ : std_logic;
SIGNAL \micro|u_rom|Mux15_rtl_0|auto_generated|ram_block1a5\ : std_logic;
SIGNAL \micro|u_ir|instruccion_guardada~4_combout\ : std_logic;
SIGNAL \micro|u_pc|Add0~17_combout\ : std_logic;
SIGNAL \micro|u_rom|Mux15_rtl_0|auto_generated|ram_block1a4\ : std_logic;
SIGNAL \micro|u_ir|instruccion_guardada~3_combout\ : std_logic;
SIGNAL \micro|u_pc|Add0~12_combout\ : std_logic;
SIGNAL \micro|u_pc|Add0~14_combout\ : std_logic;
SIGNAL \micro|u_rom|Mux15_rtl_0|auto_generated|ram_block1a3\ : std_logic;
SIGNAL \micro|u_ir|instruccion_guardada~8_combout\ : std_logic;
SIGNAL \micro|u_pc|Add0~9_combout\ : std_logic;
SIGNAL \micro|u_pc|Add0~11_combout\ : std_logic;
SIGNAL \micro|u_rom|Mux15_rtl_0|auto_generated|ram_block1a2\ : std_logic;
SIGNAL \micro|u_ir|instruccion_guardada~7_combout\ : std_logic;
SIGNAL \micro|u_pc|Add0~6_combout\ : std_logic;
SIGNAL \micro|u_pc|Add0~8_combout\ : std_logic;
SIGNAL \micro|u_rom|Mux15_rtl_0|auto_generated|ram_block1a1\ : std_logic;
SIGNAL \micro|u_ir|instruccion_guardada~10_combout\ : std_logic;
SIGNAL \micro|u_pc|Add0~5_combout\ : std_logic;
SIGNAL \micro|u_rom|Mux15_rtl_0|auto_generated|ram_block1a13\ : std_logic;
SIGNAL \micro|u_ir|instruccion_guardada~14_combout\ : std_logic;
SIGNAL \micro|u_ir|instruccion_guardada~1_combout\ : std_logic;
SIGNAL \micro|u_control|estado_actual~14_combout\ : std_logic;
SIGNAL \micro|u_rom|Mux15_rtl_0|auto_generated|ram_block1a11\ : std_logic;
SIGNAL \micro|u_ir|instruccion_guardada~11_combout\ : std_logic;
SIGNAL \micro|u_rom|Mux15_rtl_0|auto_generated|ram_block1a14\ : std_logic;
SIGNAL \micro|u_ir|instruccion_guardada~12_combout\ : std_logic;
SIGNAL \micro|u_control|estado_actual~24_combout\ : std_logic;
SIGNAL \micro|u_control|estado_actual.EXEC_JZ~q\ : std_logic;
SIGNAL \micro|u_control|estado_actual~23_combout\ : std_logic;
SIGNAL \micro|u_control|estado_actual.EXEC_JMP~q\ : std_logic;
SIGNAL \micro|u_control|estado_actual~21_combout\ : std_logic;
SIGNAL \micro|u_control|estado_actual.LOAD_DIR~q\ : std_logic;
SIGNAL \micro|u_control|estado_actual~16_combout\ : std_logic;
SIGNAL \micro|u_control|estado_actual.LOAD_REG~q\ : std_logic;
SIGNAL \micro|u_control|sel_dato_banco[1]~0_combout\ : std_logic;
SIGNAL \micro|u_control|estado_actual~15_combout\ : std_logic;
SIGNAL \micro|u_control|estado_actual.EXEC_STORE~q\ : std_logic;
SIGNAL \micro|u_interfaz|Mux0~0_combout\ : std_logic;
SIGNAL \micro|u_ram|memoria~24_combout\ : std_logic;
SIGNAL \micro|u_ram|memoria_rtl_0_bypass[15]~feeder_combout\ : std_logic;
SIGNAL \micro|u_ram|memoria~21_combout\ : std_logic;
SIGNAL \micro|u_ram|memoria~18_combout\ : std_logic;
SIGNAL \micro|u_ram|memoria~17_combout\ : std_logic;
SIGNAL \micro|u_ram|memoria~19_combout\ : std_logic;
SIGNAL \micro|u_ram|memoria_rtl_0_bypass[11]~feeder_combout\ : std_logic;
SIGNAL \micro|u_ram|memoria~20_combout\ : std_logic;
SIGNAL \micro|u_ram|memoria~22_combout\ : std_logic;
SIGNAL \micro|u_control|estado_actual~17_combout\ : std_logic;
SIGNAL \micro|u_control|estado_actual~25_combout\ : std_logic;
SIGNAL \micro|u_control|estado_actual.EXEC_ALU~q\ : std_logic;
SIGNAL \micro|u_control|sel_dato_banco[0]~1_combout\ : std_logic;
SIGNAL \micro|u_alu|Mux0~1_combout\ : std_logic;
SIGNAL \micro|u_rom|Mux6~0_combout\ : std_logic;
SIGNAL \micro|u_rom|Mux6~1_combout\ : std_logic;
SIGNAL \micro|u_rom|Mux6~2_combout\ : std_logic;
SIGNAL \micro|u_ir|instruccion_guardada~15_combout\ : std_logic;
SIGNAL \micro|u_rom|Mux15_rtl_0|auto_generated|ram_block1a9\ : std_logic;
SIGNAL \micro|u_ir|instruccion_guardada~2_combout\ : std_logic;
SIGNAL \micro|u_alu|Mux0~4_combout\ : std_logic;
SIGNAL \micro|u_control|estado_actual~18_combout\ : std_logic;
SIGNAL \micro|u_control|estado_actual.EXEC_LDI~q\ : std_logic;
SIGNAL \micro|u_control|banco_escribir~0_combout\ : std_logic;
SIGNAL \micro|u_rom|Mux15_rtl_0|auto_generated|ram_block1a10\ : std_logic;
SIGNAL \micro|u_ir|instruccion_guardada~0_combout\ : std_logic;
SIGNAL \micro|u_banco|registros~47_combout\ : std_logic;
SIGNAL \micro|u_banco|registros~31_q\ : std_logic;
SIGNAL \micro|u_banco|registros~48_combout\ : std_logic;
SIGNAL \micro|u_banco|registros~23_q\ : std_logic;
SIGNAL \micro|u_banco|registros~49_combout\ : std_logic;
SIGNAL \micro|u_banco|registros~15_q\ : std_logic;
SIGNAL \micro|u_rom|Mux15_rtl_0|auto_generated|ram_block1a8\ : std_logic;
SIGNAL \micro|u_ir|instruccion_guardada~16_combout\ : std_logic;
SIGNAL \micro|u_banco|registros~65_combout\ : std_logic;
SIGNAL \micro|u_banco|registros~66_combout\ : std_logic;
SIGNAL \micro|u_alu|Mux0~2_combout\ : std_logic;
SIGNAL \micro|u_alu|Add0~15_combout\ : std_logic;
SIGNAL \micro|u_banco|registros~30_q\ : std_logic;
SIGNAL \micro|u_banco|registros~14_q\ : std_logic;
SIGNAL \micro|u_banco|registros~57_combout\ : std_logic;
SIGNAL \micro|u_banco|registros~22_q\ : std_logic;
SIGNAL \micro|u_banco|registros~58_combout\ : std_logic;
SIGNAL \micro|u_alu|Add0~8_combout\ : std_logic;
SIGNAL \micro|u_banco|registros~21_q\ : std_logic;
SIGNAL \micro|u_banco|registros~13_q\ : std_logic;
SIGNAL \micro|u_banco|registros~61_combout\ : std_logic;
SIGNAL \micro|u_banco|registros~29_q\ : std_logic;
SIGNAL \micro|u_banco|registros~62_combout\ : std_logic;
SIGNAL \micro|u_alu|Add0~9_combout\ : std_logic;
SIGNAL \micro|u_banco|registros~28_q\ : std_logic;
SIGNAL \micro|u_banco|registros~12_q\ : std_logic;
SIGNAL \micro|u_banco|registros~53_combout\ : std_logic;
SIGNAL \micro|u_banco|registros~20_q\ : std_logic;
SIGNAL \micro|u_banco|registros~54_combout\ : std_logic;
SIGNAL \micro|u_alu|Add0~5_combout\ : std_logic;
SIGNAL \micro|u_banco|registros~27_q\ : std_logic;
SIGNAL \micro|u_banco|registros~19_q\ : std_logic;
SIGNAL \micro|u_banco|registros~11_q\ : std_logic;
SIGNAL \micro|u_banco|registros~45_combout\ : std_logic;
SIGNAL \micro|u_banco|registros~46_combout\ : std_logic;
SIGNAL \micro|u_alu|Add0~0_combout\ : std_logic;
SIGNAL \micro|u_alu|Add0~2_cout\ : std_logic;
SIGNAL \micro|u_alu|Add0~4\ : std_logic;
SIGNAL \micro|u_alu|Add0~7\ : std_logic;
SIGNAL \micro|u_alu|Add0~11\ : std_logic;
SIGNAL \micro|u_alu|Add0~13\ : std_logic;
SIGNAL \micro|u_alu|Add0~16_combout\ : std_logic;
SIGNAL \micro|u_alu|Mux0~3_combout\ : std_logic;
SIGNAL \micro|u_alu|Mux3~0_combout\ : std_logic;
SIGNAL \micro|u_alu|Mux3~1_combout\ : std_logic;
SIGNAL \micro|u_alu|Mux3~2_combout\ : std_logic;
SIGNAL \micro|u_alu|Mux0~0_combout\ : std_logic;
SIGNAL \micro|u_alu|Mux3~3_combout\ : std_logic;
SIGNAL \micro|u_banco|registros~50_combout\ : std_logic;
SIGNAL \micro|u_banco|registros~40_q\ : std_logic;
SIGNAL \micro|u_banco|registros~24_q\ : std_logic;
SIGNAL \micro|u_banco|registros~16_q\ : std_logic;
SIGNAL \micro|u_banco|registros~69_combout\ : std_logic;
SIGNAL \micro|u_banco|registros~70_combout\ : std_logic;
SIGNAL \micro|u_alu|Add0~18_combout\ : std_logic;
SIGNAL \micro|u_alu|Add0~17\ : std_logic;
SIGNAL \micro|u_alu|Add0~19_combout\ : std_logic;
SIGNAL \micro|u_alu|Mux2~0_combout\ : std_logic;
SIGNAL \micro|u_alu|Mux2~1_combout\ : std_logic;
SIGNAL \micro|u_alu|Mux2~2_combout\ : std_logic;
SIGNAL \micro|u_alu|Mux2~3_combout\ : std_logic;
SIGNAL \micro|u_banco|registros~18_q\ : std_logic;
SIGNAL \micro|u_banco|registros~75_combout\ : std_logic;
SIGNAL \micro|u_banco|registros~26_q\ : std_logic;
SIGNAL \micro|u_banco|registros~42_q\ : std_logic;
SIGNAL \micro|u_banco|registros~76_combout\ : std_logic;
SIGNAL \micro|u_alu|Mux0~5_combout\ : std_logic;
SIGNAL \micro|u_alu|Add0~24_combout\ : std_logic;
SIGNAL \micro|u_banco|registros~17_q\ : std_logic;
SIGNAL \micro|u_banco|registros~25_q\ : std_logic;
SIGNAL \micro|u_banco|registros~71_combout\ : std_logic;
SIGNAL \micro|u_banco|registros~33_q\ : std_logic;
SIGNAL \micro|u_banco|registros~72_combout\ : std_logic;
SIGNAL \micro|u_alu|Add0~21_combout\ : std_logic;
SIGNAL \micro|u_alu|Add0~20\ : std_logic;
SIGNAL \micro|u_alu|Add0~23\ : std_logic;
SIGNAL \micro|u_alu|Add0~25_combout\ : std_logic;
SIGNAL \micro|u_alu|Mux0~6_combout\ : std_logic;
SIGNAL \micro|u_alu|Mux0~7_combout\ : std_logic;
SIGNAL \micro|u_alu|Mux0~8_combout\ : std_logic;
SIGNAL \micro|u_ram|memoria_rtl_0|auto_generated|ram_block1a7\ : std_logic;
SIGNAL \micro|u_ram|memoria~31_combout\ : std_logic;
SIGNAL \micro|u_ram|dato_salida[0]~0_combout\ : std_logic;
SIGNAL \micro|Mux0~0_combout\ : std_logic;
SIGNAL \micro|Mux0~1_combout\ : std_logic;
SIGNAL \micro|u_banco|registros~34_q\ : std_logic;
SIGNAL \micro|u_banco|registros~77_combout\ : std_logic;
SIGNAL \micro|u_banco|registros~78_combout\ : std_logic;
SIGNAL \micro|u_ram|memoria_rtl_0|auto_generated|ram_block1a6\ : std_logic;
SIGNAL \micro|u_ram|memoria~30_combout\ : std_logic;
SIGNAL \micro|Mux1~0_combout\ : std_logic;
SIGNAL \micro|u_alu|Add0~22_combout\ : std_logic;
SIGNAL \micro|u_alu|Mux1~0_combout\ : std_logic;
SIGNAL \micro|u_alu|Mux1~1_combout\ : std_logic;
SIGNAL \micro|u_alu|Mux1~2_combout\ : std_logic;
SIGNAL \micro|u_alu|Mux1~3_combout\ : std_logic;
SIGNAL \micro|Mux1~1_combout\ : std_logic;
SIGNAL \micro|u_banco|registros~41_q\ : std_logic;
SIGNAL \micro|u_banco|registros~73_combout\ : std_logic;
SIGNAL \micro|u_banco|registros~74_combout\ : std_logic;
SIGNAL \micro|u_ram|memoria_rtl_0|auto_generated|ram_block1a5\ : std_logic;
SIGNAL \micro|u_ram|memoria~29_combout\ : std_logic;
SIGNAL \micro|Mux2~0_combout\ : std_logic;
SIGNAL \micro|Mux2~1_combout\ : std_logic;
SIGNAL \micro|u_banco|registros~32_q\ : std_logic;
SIGNAL \micro|u_banco|registros~67_combout\ : std_logic;
SIGNAL \micro|u_banco|registros~68_combout\ : std_logic;
SIGNAL \micro|u_ram|memoria_rtl_0|auto_generated|ram_block1a4\ : std_logic;
SIGNAL \micro|u_ram|memoria~28_combout\ : std_logic;
SIGNAL \micro|Mux3~0_combout\ : std_logic;
SIGNAL \micro|Mux3~1_combout\ : std_logic;
SIGNAL \micro|u_banco|registros~39_q\ : std_logic;
SIGNAL \micro|u_banco|registros~63_combout\ : std_logic;
SIGNAL \micro|u_banco|registros~64_combout\ : std_logic;
SIGNAL \micro|u_ram|memoria_rtl_0|auto_generated|ram_block1a3\ : std_logic;
SIGNAL \micro|u_ram|memoria~26_combout\ : std_logic;
SIGNAL \micro|Mux4~0_combout\ : std_logic;
SIGNAL \micro|u_alu|resultado_alu~0_combout\ : std_logic;
SIGNAL \micro|u_alu|Add0~12_combout\ : std_logic;
SIGNAL \micro|u_alu|Add0~14_combout\ : std_logic;
SIGNAL \micro|u_alu|Mux4~0_combout\ : std_logic;
SIGNAL \micro|u_alu|Mux4~1_combout\ : std_logic;
SIGNAL \micro|u_alu|Mux4~2_combout\ : std_logic;
SIGNAL \micro|Mux4~1_combout\ : std_logic;
SIGNAL \micro|u_banco|registros~38_q\ : std_logic;
SIGNAL \micro|u_banco|registros~55_combout\ : std_logic;
SIGNAL \micro|u_banco|registros~56_combout\ : std_logic;
SIGNAL \micro|u_ram|memoria_rtl_0|auto_generated|ram_block1a2\ : std_logic;
SIGNAL \micro|u_ram|memoria~27_combout\ : std_logic;
SIGNAL \micro|Mux5~0_combout\ : std_logic;
SIGNAL \micro|u_alu|Add0~10_combout\ : std_logic;
SIGNAL \micro|u_alu|Mux5~0_combout\ : std_logic;
SIGNAL \micro|u_alu|Mux5~2_combout\ : std_logic;
SIGNAL \micro|u_alu|Mux5~1_combout\ : std_logic;
SIGNAL \micro|u_alu|Mux5~3_combout\ : std_logic;
SIGNAL \micro|Mux5~1_combout\ : std_logic;
SIGNAL \micro|u_banco|registros~37_q\ : std_logic;
SIGNAL \micro|u_banco|registros~59_combout\ : std_logic;
SIGNAL \micro|u_banco|registros~60_combout\ : std_logic;
SIGNAL \micro|u_ram|memoria_rtl_0|auto_generated|ram_block1a1\ : std_logic;
SIGNAL \micro|u_ram|memoria~25_combout\ : std_logic;
SIGNAL \micro|Mux6~0_combout\ : std_logic;
SIGNAL \micro|u_alu|Add0~6_combout\ : std_logic;
SIGNAL \micro|u_alu|Mux6~0_combout\ : std_logic;
SIGNAL \micro|u_alu|Mux6~2_combout\ : std_logic;
SIGNAL \micro|u_alu|Mux6~1_combout\ : std_logic;
SIGNAL \micro|u_alu|Mux6~3_combout\ : std_logic;
SIGNAL \micro|Mux6~1_combout\ : std_logic;
SIGNAL \micro|u_banco|registros~36_q\ : std_logic;
SIGNAL \micro|u_banco|registros~51_combout\ : std_logic;
SIGNAL \micro|u_banco|registros~52_combout\ : std_logic;
SIGNAL \micro|u_ram|memoria_rtl_0|auto_generated|ram_block1a0~portbdataout\ : std_logic;
SIGNAL \micro|u_ram|memoria~23_combout\ : std_logic;
SIGNAL \sw_luz~input_o\ : std_logic;
SIGNAL \micro|u_interfaz|sw_etapa_1~1_combout\ : std_logic;
SIGNAL \micro|u_interfaz|sw_etapa_2~1_combout\ : std_logic;
SIGNAL \sw_ventilacion~input_o\ : std_logic;
SIGNAL \micro|u_interfaz|sw_etapa_1~2_combout\ : std_logic;
SIGNAL \micro|u_interfaz|sw_etapa_2~2_combout\ : std_logic;
SIGNAL \micro|u_interfaz|lectura_puerto~0_combout\ : std_logic;
SIGNAL \sw_modo~input_o\ : std_logic;
SIGNAL \micro|u_interfaz|sw_etapa_1~0_combout\ : std_logic;
SIGNAL \micro|u_interfaz|sw_etapa_2~0_combout\ : std_logic;
SIGNAL \micro|u_interfaz|lectura_puerto~1_combout\ : std_logic;
SIGNAL \micro|u_interfaz|Mux0~1_combout\ : std_logic;
SIGNAL \micro|u_interfaz|lectura_puerto~2_combout\ : std_logic;
SIGNAL \micro|u_interfaz|lectura_puerto~3_combout\ : std_logic;
SIGNAL \micro|Mux7~1_combout\ : std_logic;
SIGNAL \micro|Mux7~0_combout\ : std_logic;
SIGNAL \micro|Mux7~2_combout\ : std_logic;
SIGNAL \micro|u_banco|registros~35_q\ : std_logic;
SIGNAL \micro|u_banco|registros~43_combout\ : std_logic;
SIGNAL \micro|u_banco|registros~44_combout\ : std_logic;
SIGNAL \micro|u_alu|Add0~3_combout\ : std_logic;
SIGNAL \micro|u_alu|Mux7~0_combout\ : std_logic;
SIGNAL \micro|u_alu|Mux7~2_combout\ : std_logic;
SIGNAL \micro|u_alu|Mux7~1_combout\ : std_logic;
SIGNAL \micro|u_alu|Mux7~3_combout\ : std_logic;
SIGNAL \micro|bandera_z~0_combout\ : std_logic;
SIGNAL \micro|bandera_z~1_combout\ : std_logic;
SIGNAL \micro|bandera_z~2_combout\ : std_logic;
SIGNAL \micro|bandera_z~3_combout\ : std_logic;
SIGNAL \micro|bandera_z~q\ : std_logic;
SIGNAL \micro|u_control|pc_load~0_combout\ : std_logic;
SIGNAL \micro|u_pc|Add0~2_combout\ : std_logic;
SIGNAL \micro|u_rom|Mux15_rtl_0|auto_generated|ram_block1a12\ : std_logic;
SIGNAL \micro|u_ir|instruccion_guardada~13_combout\ : std_logic;
SIGNAL \micro|u_control|Mux0~0_combout\ : std_logic;
SIGNAL \micro|u_control|WideOr1~0_combout\ : std_logic;
SIGNAL \micro|u_control|estado_actual~22_combout\ : std_logic;
SIGNAL \micro|u_control|estado_actual.FETCH_DIR~q\ : std_logic;
SIGNAL \micro|u_control|estado_actual~19_combout\ : std_logic;
SIGNAL \micro|u_control|estado_actual.FETCH_IR~q\ : std_logic;
SIGNAL \micro|u_rom|Mux15_rtl_0|auto_generated|ram_block1a0~portadataout\ : std_logic;
SIGNAL \micro|u_ir|instruccion_guardada~9_combout\ : std_logic;
SIGNAL \micro|u_interfaz|salida_luz~0_combout\ : std_logic;
SIGNAL \micro|u_interfaz|salida_luz~1_combout\ : std_logic;
SIGNAL \micro|u_interfaz|salida_luz~q\ : std_logic;
SIGNAL \salida_luz~0_combout\ : std_logic;
SIGNAL \micro|u_interfaz|salida_ventilacion~0_combout\ : std_logic;
SIGNAL \micro|u_interfaz|salida_ventilacion~1_combout\ : std_logic;
SIGNAL \micro|u_interfaz|salida_ventilacion~2_combout\ : std_logic;
SIGNAL \micro|u_interfaz|salida_ventilacion~q\ : std_logic;
SIGNAL \salida_ventilacion~0_combout\ : std_logic;
SIGNAL \micro|u_interfaz|sw_etapa_1\ : std_logic_vector(2 DOWNTO 0);
SIGNAL \micro|u_rom|instruccion\ : std_logic_vector(15 DOWNTO 0);
SIGNAL \micro|u_interfaz|lectura_puerto\ : std_logic_vector(7 DOWNTO 0);
SIGNAL \micro|u_pc|direccion\ : std_logic_vector(7 DOWNTO 0);
SIGNAL \micro|u_interfaz|sw_etapa_2\ : std_logic_vector(2 DOWNTO 0);
SIGNAL \micro|u_ram|dato_salida\ : std_logic_vector(7 DOWNTO 0);
SIGNAL inicio : std_logic_vector(7 DOWNTO 0);
SIGNAL \micro|u_ram|memoria_rtl_0_bypass\ : std_logic_vector(0 TO 24);
SIGNAL \micro|u_ir|instruccion_guardada\ : std_logic_vector(15 DOWNTO 0);
SIGNAL ALT_INV_inicio : std_logic_vector(7 DOWNTO 7);

BEGIN

ww_clk <= clk;
ww_sw_luz <= sw_luz;
ww_sw_ventilacion <= sw_ventilacion;
ww_sw_modo <= sw_modo;
salida_luz <= ww_salida_luz;
salida_ventilacion <= ww_salida_ventilacion;
ww_devoe <= devoe;
ww_devclrn <= devclrn;
ww_devpor <= devpor;

\micro|u_rom|Mux15_rtl_0|auto_generated|ram_block1a0_PORTAADDR_bus\ <= (\micro|u_pc|direccion\(7) & \micro|u_pc|direccion\(6) & \micro|u_pc|direccion\(5) & \micro|u_pc|direccion\(4) & \micro|u_pc|direccion\(3) & \micro|u_pc|direccion\(2) & 
\micro|u_pc|direccion\(1) & \micro|u_pc|direccion\(0));

\micro|u_rom|Mux15_rtl_0|auto_generated|ram_block1a0~portadataout\ <= \micro|u_rom|Mux15_rtl_0|auto_generated|ram_block1a0_PORTADATAOUT_bus\(0);
\micro|u_rom|Mux15_rtl_0|auto_generated|ram_block1a1\ <= \micro|u_rom|Mux15_rtl_0|auto_generated|ram_block1a0_PORTADATAOUT_bus\(1);
\micro|u_rom|Mux15_rtl_0|auto_generated|ram_block1a2\ <= \micro|u_rom|Mux15_rtl_0|auto_generated|ram_block1a0_PORTADATAOUT_bus\(2);
\micro|u_rom|Mux15_rtl_0|auto_generated|ram_block1a3\ <= \micro|u_rom|Mux15_rtl_0|auto_generated|ram_block1a0_PORTADATAOUT_bus\(3);
\micro|u_rom|Mux15_rtl_0|auto_generated|ram_block1a4\ <= \micro|u_rom|Mux15_rtl_0|auto_generated|ram_block1a0_PORTADATAOUT_bus\(4);
\micro|u_rom|Mux15_rtl_0|auto_generated|ram_block1a5\ <= \micro|u_rom|Mux15_rtl_0|auto_generated|ram_block1a0_PORTADATAOUT_bus\(5);
\micro|u_rom|Mux15_rtl_0|auto_generated|ram_block1a6\ <= \micro|u_rom|Mux15_rtl_0|auto_generated|ram_block1a0_PORTADATAOUT_bus\(6);
\micro|u_rom|Mux15_rtl_0|auto_generated|ram_block1a7\ <= \micro|u_rom|Mux15_rtl_0|auto_generated|ram_block1a0_PORTADATAOUT_bus\(7);
\micro|u_rom|Mux15_rtl_0|auto_generated|ram_block1a8\ <= \micro|u_rom|Mux15_rtl_0|auto_generated|ram_block1a0_PORTADATAOUT_bus\(8);
\micro|u_rom|Mux15_rtl_0|auto_generated|ram_block1a9\ <= \micro|u_rom|Mux15_rtl_0|auto_generated|ram_block1a0_PORTADATAOUT_bus\(9);
\micro|u_rom|Mux15_rtl_0|auto_generated|ram_block1a10\ <= \micro|u_rom|Mux15_rtl_0|auto_generated|ram_block1a0_PORTADATAOUT_bus\(10);
\micro|u_rom|Mux15_rtl_0|auto_generated|ram_block1a11\ <= \micro|u_rom|Mux15_rtl_0|auto_generated|ram_block1a0_PORTADATAOUT_bus\(11);
\micro|u_rom|Mux15_rtl_0|auto_generated|ram_block1a12\ <= \micro|u_rom|Mux15_rtl_0|auto_generated|ram_block1a0_PORTADATAOUT_bus\(12);
\micro|u_rom|Mux15_rtl_0|auto_generated|ram_block1a13\ <= \micro|u_rom|Mux15_rtl_0|auto_generated|ram_block1a0_PORTADATAOUT_bus\(13);
\micro|u_rom|Mux15_rtl_0|auto_generated|ram_block1a14\ <= \micro|u_rom|Mux15_rtl_0|auto_generated|ram_block1a0_PORTADATAOUT_bus\(14);

\micro|u_ram|memoria_rtl_0|auto_generated|ram_block1a0_PORTADATAIN_bus\ <= (gnd & gnd & gnd & gnd & gnd & gnd & gnd & gnd & gnd & gnd & gnd & gnd & gnd & gnd & gnd & gnd & gnd & gnd & gnd & gnd & gnd & gnd & gnd & gnd & gnd & gnd & gnd & gnd & 
\micro|u_banco|registros~78_combout\ & \micro|u_banco|registros~74_combout\ & \micro|u_banco|registros~68_combout\ & \micro|u_banco|registros~64_combout\ & \micro|u_banco|registros~56_combout\ & \micro|u_banco|registros~60_combout\ & 
\micro|u_banco|registros~52_combout\ & \micro|u_banco|registros~44_combout\);

\micro|u_ram|memoria_rtl_0|auto_generated|ram_block1a0_PORTAADDR_bus\ <= (\micro|u_ir|instruccion_guardada\(7) & \micro|u_ir|instruccion_guardada\(6) & \micro|u_ir|instruccion_guardada\(5) & \micro|u_ir|instruccion_guardada\(4) & 
\micro|u_ir|instruccion_guardada\(3) & \micro|u_ir|instruccion_guardada\(2) & \micro|u_ir|instruccion_guardada\(1) & \micro|u_ir|instruccion_guardada\(0));

\micro|u_ram|memoria_rtl_0|auto_generated|ram_block1a0_PORTBADDR_bus\ <= (\micro|u_ir|instruccion_guardada~6_combout\ & \micro|u_ir|instruccion_guardada~5_combout\ & \micro|u_ir|instruccion_guardada~4_combout\ & \micro|u_ir|instruccion_guardada~3_combout\
& \micro|u_ir|instruccion_guardada~8_combout\ & \micro|u_ir|instruccion_guardada~7_combout\ & \micro|u_ir|instruccion_guardada~10_combout\ & \micro|u_ir|instruccion_guardada~9_combout\);

\micro|u_ram|memoria_rtl_0|auto_generated|ram_block1a0~portbdataout\ <= \micro|u_ram|memoria_rtl_0|auto_generated|ram_block1a0_PORTBDATAOUT_bus\(0);
\micro|u_ram|memoria_rtl_0|auto_generated|ram_block1a1\ <= \micro|u_ram|memoria_rtl_0|auto_generated|ram_block1a0_PORTBDATAOUT_bus\(1);
\micro|u_ram|memoria_rtl_0|auto_generated|ram_block1a2\ <= \micro|u_ram|memoria_rtl_0|auto_generated|ram_block1a0_PORTBDATAOUT_bus\(2);
\micro|u_ram|memoria_rtl_0|auto_generated|ram_block1a3\ <= \micro|u_ram|memoria_rtl_0|auto_generated|ram_block1a0_PORTBDATAOUT_bus\(3);
\micro|u_ram|memoria_rtl_0|auto_generated|ram_block1a4\ <= \micro|u_ram|memoria_rtl_0|auto_generated|ram_block1a0_PORTBDATAOUT_bus\(4);
\micro|u_ram|memoria_rtl_0|auto_generated|ram_block1a5\ <= \micro|u_ram|memoria_rtl_0|auto_generated|ram_block1a0_PORTBDATAOUT_bus\(5);
\micro|u_ram|memoria_rtl_0|auto_generated|ram_block1a6\ <= \micro|u_ram|memoria_rtl_0|auto_generated|ram_block1a0_PORTBDATAOUT_bus\(6);
\micro|u_ram|memoria_rtl_0|auto_generated|ram_block1a7\ <= \micro|u_ram|memoria_rtl_0|auto_generated|ram_block1a0_PORTBDATAOUT_bus\(7);

\clk~inputclkctrl_INCLK_bus\ <= (vcc & vcc & vcc & \clk~input_o\);
ALT_INV_inicio(7) <= NOT inicio(7);

-- Location: IOOBUF_X37_Y0_N23
\salida_luz~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \salida_luz~0_combout\,
	devoe => ww_devoe,
	o => \salida_luz~output_o\);

-- Location: IOOBUF_X37_Y0_N16
\salida_ventilacion~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \salida_ventilacion~0_combout\,
	devoe => ww_devoe,
	o => \salida_ventilacion~output_o\);

-- Location: IOIBUF_X41_Y15_N1
\clk~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_clk,
	o => \clk~input_o\);

-- Location: CLKCTRL_G9
\clk~inputclkctrl\ : cycloneiii_clkctrl
-- pragma translate_off
GENERIC MAP (
	clock_type => "global clock",
	ena_register_mode => "none")
-- pragma translate_on
PORT MAP (
	inclk => \clk~inputclkctrl_INCLK_bus\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	outclk => \clk~inputclkctrl_outclk\);

-- Location: LCCOMB_X31_Y22_N12
\micro|u_pc|Add0~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|u_pc|Add0~0_combout\ = \micro|u_pc|direccion\(0) $ (VCC)
-- \micro|u_pc|Add0~1\ = CARRY(\micro|u_pc|direccion\(0))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001111001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \micro|u_pc|direccion\(0),
	datad => VCC,
	combout => \micro|u_pc|Add0~0_combout\,
	cout => \micro|u_pc|Add0~1\);

-- Location: LCCOMB_X32_Y25_N26
\inicio[0]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \inicio[0]~feeder_combout\ = VCC

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	combout => \inicio[0]~feeder_combout\);

-- Location: FF_X32_Y25_N27
\inicio[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \inicio[0]~feeder_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => inicio(0));

-- Location: FF_X32_Y25_N17
\inicio[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	asdata => inicio(0),
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => inicio(1));

-- Location: LCCOMB_X32_Y25_N6
\inicio[2]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \inicio[2]~feeder_combout\ = inicio(1)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => inicio(1),
	combout => \inicio[2]~feeder_combout\);

-- Location: FF_X32_Y25_N7
\inicio[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \inicio[2]~feeder_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => inicio(2));

-- Location: LCCOMB_X32_Y25_N12
\inicio[3]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \inicio[3]~feeder_combout\ = inicio(2)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => inicio(2),
	combout => \inicio[3]~feeder_combout\);

-- Location: FF_X32_Y25_N13
\inicio[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \inicio[3]~feeder_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => inicio(3));

-- Location: LCCOMB_X32_Y25_N2
\inicio[4]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \inicio[4]~feeder_combout\ = inicio(3)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => inicio(3),
	combout => \inicio[4]~feeder_combout\);

-- Location: FF_X32_Y25_N3
\inicio[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \inicio[4]~feeder_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => inicio(4));

-- Location: LCCOMB_X32_Y25_N0
\inicio[5]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \inicio[5]~feeder_combout\ = inicio(4)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => inicio(4),
	combout => \inicio[5]~feeder_combout\);

-- Location: FF_X32_Y25_N1
\inicio[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \inicio[5]~feeder_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => inicio(5));

-- Location: LCCOMB_X27_Y25_N18
\inicio[6]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \inicio[6]~feeder_combout\ = inicio(5)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => inicio(5),
	combout => \inicio[6]~feeder_combout\);

-- Location: FF_X27_Y25_N19
\inicio[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \inicio[6]~feeder_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => inicio(6));

-- Location: FF_X27_Y25_N25
\inicio[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	asdata => inicio(6),
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => inicio(7));

-- Location: LCCOMB_X27_Y25_N26
\micro|u_control|estado_actual~20\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|u_control|estado_actual~20_combout\ = (\micro|u_control|estado_actual.FETCH_IR~q\ & inicio(7))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \micro|u_control|estado_actual.FETCH_IR~q\,
	datad => inicio(7),
	combout => \micro|u_control|estado_actual~20_combout\);

-- Location: FF_X27_Y25_N27
\micro|u_control|estado_actual.DECODE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \micro|u_control|estado_actual~20_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \micro|u_control|estado_actual.DECODE~q\);

-- Location: LCCOMB_X31_Y22_N14
\micro|u_pc|Add0~3\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|u_pc|Add0~3_combout\ = (\micro|u_pc|direccion\(1) & (!\micro|u_pc|Add0~1\)) # (!\micro|u_pc|direccion\(1) & ((\micro|u_pc|Add0~1\) # (GND)))
-- \micro|u_pc|Add0~4\ = CARRY((!\micro|u_pc|Add0~1\) # (!\micro|u_pc|direccion\(1)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \micro|u_pc|direccion\(1),
	datad => VCC,
	cin => \micro|u_pc|Add0~1\,
	combout => \micro|u_pc|Add0~3_combout\,
	cout => \micro|u_pc|Add0~4\);

-- Location: LCCOMB_X31_Y22_N16
\micro|u_pc|Add0~6\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|u_pc|Add0~6_combout\ = (\micro|u_pc|direccion\(2) & (\micro|u_pc|Add0~4\ $ (GND))) # (!\micro|u_pc|direccion\(2) & (!\micro|u_pc|Add0~4\ & VCC))
-- \micro|u_pc|Add0~7\ = CARRY((\micro|u_pc|direccion\(2) & !\micro|u_pc|Add0~4\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \micro|u_pc|direccion\(2),
	datad => VCC,
	cin => \micro|u_pc|Add0~4\,
	combout => \micro|u_pc|Add0~6_combout\,
	cout => \micro|u_pc|Add0~7\);

-- Location: LCCOMB_X31_Y22_N18
\micro|u_pc|Add0~9\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|u_pc|Add0~9_combout\ = (\micro|u_pc|direccion\(3) & (!\micro|u_pc|Add0~7\)) # (!\micro|u_pc|direccion\(3) & ((\micro|u_pc|Add0~7\) # (GND)))
-- \micro|u_pc|Add0~10\ = CARRY((!\micro|u_pc|Add0~7\) # (!\micro|u_pc|direccion\(3)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \micro|u_pc|direccion\(3),
	datad => VCC,
	cin => \micro|u_pc|Add0~7\,
	combout => \micro|u_pc|Add0~9_combout\,
	cout => \micro|u_pc|Add0~10\);

-- Location: LCCOMB_X31_Y22_N20
\micro|u_pc|Add0~12\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|u_pc|Add0~12_combout\ = (\micro|u_pc|direccion\(4) & (\micro|u_pc|Add0~10\ $ (GND))) # (!\micro|u_pc|direccion\(4) & (!\micro|u_pc|Add0~10\ & VCC))
-- \micro|u_pc|Add0~13\ = CARRY((\micro|u_pc|direccion\(4) & !\micro|u_pc|Add0~10\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \micro|u_pc|direccion\(4),
	datad => VCC,
	cin => \micro|u_pc|Add0~10\,
	combout => \micro|u_pc|Add0~12_combout\,
	cout => \micro|u_pc|Add0~13\);

-- Location: LCCOMB_X31_Y22_N22
\micro|u_pc|Add0~15\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|u_pc|Add0~15_combout\ = (\micro|u_pc|direccion\(5) & (!\micro|u_pc|Add0~13\)) # (!\micro|u_pc|direccion\(5) & ((\micro|u_pc|Add0~13\) # (GND)))
-- \micro|u_pc|Add0~16\ = CARRY((!\micro|u_pc|Add0~13\) # (!\micro|u_pc|direccion\(5)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \micro|u_pc|direccion\(5),
	datad => VCC,
	cin => \micro|u_pc|Add0~13\,
	combout => \micro|u_pc|Add0~15_combout\,
	cout => \micro|u_pc|Add0~16\);

-- Location: M9K_X25_Y22_N0
\micro|u_rom|Mux15_rtl_0|auto_generated|ram_block1a0\ : cycloneiii_ram_block
-- pragma translate_off
GENERIC MAP (
	mem_init2 => X"14020500814020500814020500814020500814020500814020500814020500814020500814020500814020500814020500814020500814020500814020500814",
	mem_init1 => X"02050081402050081402050081402050081402050081402050081402050081402050081402050081402050081402050081402050081402050081402050081402050081402050081402050081402050081402050081402050081402050081402050081402050081402050081402050081402050081402050081402050081402050081402050081402050081402050081402050081402050081402050081402050081402050081402050081402050081402050081402050081402050081402050081402050081402050081402050081402050081402050081402050081402050081402050081402050081402050081402050081402050081402050081402050081",
	mem_init0 => X"402050081402050081402050081402050081402050081402050081402050081402050081402050081402050081402050081402050081402050081402050081402050081402050081402050081402050081402050081402050081402050081402050081402050081402050081402050081402050081402050081402050081402050081402050081402050081402050081402050081402050081402050081402050141040010001406058280A4001001160383100043C8501A160842F001406C581E0B4000C00038001801022F818F4063CC180002004500A063D010F1063CC10F01404C580E0C40010F2028045008160242D000382014100604021000280C0805",
	data_interleave_offset_in_bits => 1,
	data_interleave_width_in_bits => 1,
	init_file => "microcontrolador-risc-vhdl.top_level_fpga0.rtl.mif",
	init_file_layout => "port_a",
	logical_ram_name => "top_level:micro|rom_programa:u_rom|altsyncram:Mux15_rtl_0|altsyncram_t621:auto_generated|ALTSYNCRAM",
	operation_mode => "rom",
	port_a_address_clear => "none",
	port_a_address_width => 8,
	port_a_byte_enable_clock => "none",
	port_a_data_out_clear => "none",
	port_a_data_out_clock => "none",
	port_a_data_width => 18,
	port_a_first_address => 0,
	port_a_first_bit_number => 0,
	port_a_last_address => 255,
	port_a_logical_ram_depth => 256,
	port_a_logical_ram_width => 15,
	port_a_read_during_write_mode => "new_data_with_nbe_read",
	port_a_write_enable_clock => "none",
	port_b_address_width => 8,
	port_b_data_width => 18,
	ram_block_type => "M9K")
-- pragma translate_on
PORT MAP (
	portare => VCC,
	clk0 => \clk~inputclkctrl_outclk\,
	portaaddr => \micro|u_rom|Mux15_rtl_0|auto_generated|ram_block1a0_PORTAADDR_bus\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	portadataout => \micro|u_rom|Mux15_rtl_0|auto_generated|ram_block1a0_PORTADATAOUT_bus\);

-- Location: LCCOMB_X30_Y23_N20
\micro|u_ir|instruccion_guardada~6\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|u_ir|instruccion_guardada~6_combout\ = (inicio(7) & ((\micro|u_control|estado_actual.FETCH_IR~q\ & (\micro|u_rom|Mux15_rtl_0|auto_generated|ram_block1a7\)) # (!\micro|u_control|estado_actual.FETCH_IR~q\ & ((\micro|u_ir|instruccion_guardada\(7))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100010010000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \micro|u_control|estado_actual.FETCH_IR~q\,
	datab => inicio(7),
	datac => \micro|u_rom|Mux15_rtl_0|auto_generated|ram_block1a7\,
	datad => \micro|u_ir|instruccion_guardada\(7),
	combout => \micro|u_ir|instruccion_guardada~6_combout\);

-- Location: FF_X30_Y23_N17
\micro|u_ir|instruccion_guardada[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	asdata => \micro|u_ir|instruccion_guardada~6_combout\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \micro|u_ir|instruccion_guardada\(7));

-- Location: LCCOMB_X31_Y22_N24
\micro|u_pc|Add0~18\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|u_pc|Add0~18_combout\ = (\micro|u_pc|direccion\(6) & (\micro|u_pc|Add0~16\ $ (GND))) # (!\micro|u_pc|direccion\(6) & (!\micro|u_pc|Add0~16\ & VCC))
-- \micro|u_pc|Add0~19\ = CARRY((\micro|u_pc|direccion\(6) & !\micro|u_pc|Add0~16\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \micro|u_pc|direccion\(6),
	datad => VCC,
	cin => \micro|u_pc|Add0~16\,
	combout => \micro|u_pc|Add0~18_combout\,
	cout => \micro|u_pc|Add0~19\);

-- Location: LCCOMB_X31_Y22_N26
\micro|u_pc|Add0~21\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|u_pc|Add0~21_combout\ = \micro|u_pc|direccion\(7) $ (\micro|u_pc|Add0~19\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \micro|u_pc|direccion\(7),
	cin => \micro|u_pc|Add0~19\,
	combout => \micro|u_pc|Add0~21_combout\);

-- Location: LCCOMB_X31_Y22_N30
\micro|u_pc|Add0~23\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|u_pc|Add0~23_combout\ = (\micro|u_control|pc_load~0_combout\ & (\micro|u_ir|instruccion_guardada\(7))) # (!\micro|u_control|pc_load~0_combout\ & ((\micro|u_pc|Add0~21_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \micro|u_ir|instruccion_guardada\(7),
	datac => \micro|u_pc|Add0~21_combout\,
	datad => \micro|u_control|pc_load~0_combout\,
	combout => \micro|u_pc|Add0~23_combout\);

-- Location: LCCOMB_X30_Y22_N6
\micro|u_pc|direccion[3]~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|u_pc|direccion[3]~0_combout\ = (\micro|u_control|pc_load~0_combout\) # ((\micro|u_control|estado_actual.FETCH_IR~q\) # (!inicio(7)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111111101111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \micro|u_control|pc_load~0_combout\,
	datab => \micro|u_control|estado_actual.FETCH_IR~q\,
	datac => inicio(7),
	combout => \micro|u_pc|direccion[3]~0_combout\);

-- Location: FF_X31_Y22_N31
\micro|u_pc|direccion[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \micro|u_pc|Add0~23_combout\,
	sclr => ALT_INV_inicio(7),
	ena => \micro|u_pc|direccion[3]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \micro|u_pc|direccion\(7));

-- Location: LCCOMB_X30_Y23_N22
\micro|u_ir|instruccion_guardada~5\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|u_ir|instruccion_guardada~5_combout\ = (inicio(7) & ((\micro|u_control|estado_actual.FETCH_IR~q\ & ((\micro|u_rom|Mux15_rtl_0|auto_generated|ram_block1a6\))) # (!\micro|u_control|estado_actual.FETCH_IR~q\ & (\micro|u_ir|instruccion_guardada\(6)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100100001000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \micro|u_control|estado_actual.FETCH_IR~q\,
	datab => inicio(7),
	datac => \micro|u_ir|instruccion_guardada\(6),
	datad => \micro|u_rom|Mux15_rtl_0|auto_generated|ram_block1a6\,
	combout => \micro|u_ir|instruccion_guardada~5_combout\);

-- Location: FF_X30_Y23_N15
\micro|u_ir|instruccion_guardada[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	asdata => \micro|u_ir|instruccion_guardada~5_combout\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \micro|u_ir|instruccion_guardada\(6));

-- Location: LCCOMB_X31_Y22_N4
\micro|u_pc|Add0~20\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|u_pc|Add0~20_combout\ = (\micro|u_control|pc_load~0_combout\ & (\micro|u_ir|instruccion_guardada\(6))) # (!\micro|u_control|pc_load~0_combout\ & ((\micro|u_pc|Add0~18_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100111111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \micro|u_ir|instruccion_guardada\(6),
	datac => \micro|u_control|pc_load~0_combout\,
	datad => \micro|u_pc|Add0~18_combout\,
	combout => \micro|u_pc|Add0~20_combout\);

-- Location: FF_X31_Y22_N5
\micro|u_pc|direccion[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \micro|u_pc|Add0~20_combout\,
	sclr => ALT_INV_inicio(7),
	ena => \micro|u_pc|direccion[3]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \micro|u_pc|direccion\(6));

-- Location: LCCOMB_X30_Y23_N26
\micro|u_ir|instruccion_guardada~4\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|u_ir|instruccion_guardada~4_combout\ = (inicio(7) & ((\micro|u_control|estado_actual.FETCH_IR~q\ & (\micro|u_rom|Mux15_rtl_0|auto_generated|ram_block1a5\)) # (!\micro|u_control|estado_actual.FETCH_IR~q\ & ((\micro|u_ir|instruccion_guardada\(5))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100010010000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \micro|u_control|estado_actual.FETCH_IR~q\,
	datab => inicio(7),
	datac => \micro|u_rom|Mux15_rtl_0|auto_generated|ram_block1a5\,
	datad => \micro|u_ir|instruccion_guardada\(5),
	combout => \micro|u_ir|instruccion_guardada~4_combout\);

-- Location: FF_X30_Y23_N11
\micro|u_ir|instruccion_guardada[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	asdata => \micro|u_ir|instruccion_guardada~4_combout\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \micro|u_ir|instruccion_guardada\(5));

-- Location: LCCOMB_X31_Y22_N10
\micro|u_pc|Add0~17\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|u_pc|Add0~17_combout\ = (\micro|u_control|pc_load~0_combout\ & ((\micro|u_ir|instruccion_guardada\(5)))) # (!\micro|u_control|pc_load~0_combout\ & (\micro|u_pc|Add0~15_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101001010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \micro|u_control|pc_load~0_combout\,
	datac => \micro|u_pc|Add0~15_combout\,
	datad => \micro|u_ir|instruccion_guardada\(5),
	combout => \micro|u_pc|Add0~17_combout\);

-- Location: FF_X31_Y22_N11
\micro|u_pc|direccion[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \micro|u_pc|Add0~17_combout\,
	sclr => ALT_INV_inicio(7),
	ena => \micro|u_pc|direccion[3]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \micro|u_pc|direccion\(5));

-- Location: LCCOMB_X30_Y23_N6
\micro|u_ir|instruccion_guardada~3\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|u_ir|instruccion_guardada~3_combout\ = (inicio(7) & ((\micro|u_control|estado_actual.FETCH_IR~q\ & (\micro|u_rom|Mux15_rtl_0|auto_generated|ram_block1a4\)) # (!\micro|u_control|estado_actual.FETCH_IR~q\ & ((\micro|u_ir|instruccion_guardada\(4))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101000010000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \micro|u_control|estado_actual.FETCH_IR~q\,
	datab => \micro|u_rom|Mux15_rtl_0|auto_generated|ram_block1a4\,
	datac => inicio(7),
	datad => \micro|u_ir|instruccion_guardada\(4),
	combout => \micro|u_ir|instruccion_guardada~3_combout\);

-- Location: FF_X30_Y23_N5
\micro|u_ir|instruccion_guardada[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	asdata => \micro|u_ir|instruccion_guardada~3_combout\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \micro|u_ir|instruccion_guardada\(4));

-- Location: LCCOMB_X31_Y22_N0
\micro|u_pc|Add0~14\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|u_pc|Add0~14_combout\ = (\micro|u_control|pc_load~0_combout\ & (\micro|u_ir|instruccion_guardada\(4))) # (!\micro|u_control|pc_load~0_combout\ & ((\micro|u_pc|Add0~12_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010111110100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \micro|u_ir|instruccion_guardada\(4),
	datac => \micro|u_control|pc_load~0_combout\,
	datad => \micro|u_pc|Add0~12_combout\,
	combout => \micro|u_pc|Add0~14_combout\);

-- Location: FF_X31_Y22_N1
\micro|u_pc|direccion[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \micro|u_pc|Add0~14_combout\,
	sclr => ALT_INV_inicio(7),
	ena => \micro|u_pc|direccion[3]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \micro|u_pc|direccion\(4));

-- Location: LCCOMB_X22_Y23_N24
\micro|u_ir|instruccion_guardada~8\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|u_ir|instruccion_guardada~8_combout\ = (inicio(7) & ((\micro|u_control|estado_actual.FETCH_IR~q\ & (\micro|u_rom|Mux15_rtl_0|auto_generated|ram_block1a3\)) # (!\micro|u_control|estado_actual.FETCH_IR~q\ & ((\micro|u_ir|instruccion_guardada\(3))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010000011000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \micro|u_rom|Mux15_rtl_0|auto_generated|ram_block1a3\,
	datab => \micro|u_ir|instruccion_guardada\(3),
	datac => inicio(7),
	datad => \micro|u_control|estado_actual.FETCH_IR~q\,
	combout => \micro|u_ir|instruccion_guardada~8_combout\);

-- Location: FF_X22_Y23_N9
\micro|u_ir|instruccion_guardada[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	asdata => \micro|u_ir|instruccion_guardada~8_combout\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \micro|u_ir|instruccion_guardada\(3));

-- Location: LCCOMB_X31_Y22_N6
\micro|u_pc|Add0~11\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|u_pc|Add0~11_combout\ = (\micro|u_control|pc_load~0_combout\ & (\micro|u_ir|instruccion_guardada\(3))) # (!\micro|u_control|pc_load~0_combout\ & ((\micro|u_pc|Add0~9_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010111110100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \micro|u_ir|instruccion_guardada\(3),
	datac => \micro|u_control|pc_load~0_combout\,
	datad => \micro|u_pc|Add0~9_combout\,
	combout => \micro|u_pc|Add0~11_combout\);

-- Location: FF_X31_Y22_N7
\micro|u_pc|direccion[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \micro|u_pc|Add0~11_combout\,
	sclr => ALT_INV_inicio(7),
	ena => \micro|u_pc|direccion[3]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \micro|u_pc|direccion\(3));

-- Location: LCCOMB_X22_Y23_N16
\micro|u_ir|instruccion_guardada~7\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|u_ir|instruccion_guardada~7_combout\ = (inicio(7) & ((\micro|u_control|estado_actual.FETCH_IR~q\ & ((\micro|u_rom|Mux15_rtl_0|auto_generated|ram_block1a2\))) # (!\micro|u_control|estado_actual.FETCH_IR~q\ & (\micro|u_ir|instruccion_guardada\(2)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100000010100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \micro|u_ir|instruccion_guardada\(2),
	datab => \micro|u_rom|Mux15_rtl_0|auto_generated|ram_block1a2\,
	datac => inicio(7),
	datad => \micro|u_control|estado_actual.FETCH_IR~q\,
	combout => \micro|u_ir|instruccion_guardada~7_combout\);

-- Location: FF_X22_Y23_N23
\micro|u_ir|instruccion_guardada[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	asdata => \micro|u_ir|instruccion_guardada~7_combout\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \micro|u_ir|instruccion_guardada\(2));

-- Location: LCCOMB_X31_Y22_N28
\micro|u_pc|Add0~8\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|u_pc|Add0~8_combout\ = (\micro|u_control|pc_load~0_combout\ & (\micro|u_ir|instruccion_guardada\(2))) # (!\micro|u_control|pc_load~0_combout\ & ((\micro|u_pc|Add0~6_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010111110100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \micro|u_ir|instruccion_guardada\(2),
	datac => \micro|u_control|pc_load~0_combout\,
	datad => \micro|u_pc|Add0~6_combout\,
	combout => \micro|u_pc|Add0~8_combout\);

-- Location: FF_X31_Y22_N29
\micro|u_pc|direccion[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \micro|u_pc|Add0~8_combout\,
	sclr => ALT_INV_inicio(7),
	ena => \micro|u_pc|direccion[3]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \micro|u_pc|direccion\(2));

-- Location: LCCOMB_X23_Y19_N8
\micro|u_ir|instruccion_guardada~10\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|u_ir|instruccion_guardada~10_combout\ = (inicio(7) & ((\micro|u_control|estado_actual.FETCH_IR~q\ & ((\micro|u_rom|Mux15_rtl_0|auto_generated|ram_block1a1\))) # (!\micro|u_control|estado_actual.FETCH_IR~q\ & 
-- (\micro|u_ir|instruccion_guardada\(1)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110001000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \micro|u_ir|instruccion_guardada\(1),
	datab => \micro|u_control|estado_actual.FETCH_IR~q\,
	datac => \micro|u_rom|Mux15_rtl_0|auto_generated|ram_block1a1\,
	datad => inicio(7),
	combout => \micro|u_ir|instruccion_guardada~10_combout\);

-- Location: FF_X23_Y19_N27
\micro|u_ir|instruccion_guardada[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	asdata => \micro|u_ir|instruccion_guardada~10_combout\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \micro|u_ir|instruccion_guardada\(1));

-- Location: LCCOMB_X31_Y22_N2
\micro|u_pc|Add0~5\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|u_pc|Add0~5_combout\ = (\micro|u_control|pc_load~0_combout\ & ((\micro|u_ir|instruccion_guardada\(1)))) # (!\micro|u_control|pc_load~0_combout\ & (\micro|u_pc|Add0~3_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101001010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \micro|u_control|pc_load~0_combout\,
	datac => \micro|u_pc|Add0~3_combout\,
	datad => \micro|u_ir|instruccion_guardada\(1),
	combout => \micro|u_pc|Add0~5_combout\);

-- Location: FF_X31_Y22_N3
\micro|u_pc|direccion[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \micro|u_pc|Add0~5_combout\,
	sclr => ALT_INV_inicio(7),
	ena => \micro|u_pc|direccion[3]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \micro|u_pc|direccion\(1));

-- Location: LCCOMB_X26_Y22_N10
\micro|u_ir|instruccion_guardada~14\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|u_ir|instruccion_guardada~14_combout\ = (\micro|u_rom|Mux15_rtl_0|auto_generated|ram_block1a13\ & inicio(7))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100000011000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \micro|u_rom|Mux15_rtl_0|auto_generated|ram_block1a13\,
	datac => inicio(7),
	combout => \micro|u_ir|instruccion_guardada~14_combout\);

-- Location: LCCOMB_X27_Y25_N16
\micro|u_ir|instruccion_guardada~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|u_ir|instruccion_guardada~1_combout\ = (\micro|u_control|estado_actual.FETCH_IR~q\) # (!inicio(7))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \micro|u_control|estado_actual.FETCH_IR~q\,
	datad => inicio(7),
	combout => \micro|u_ir|instruccion_guardada~1_combout\);

-- Location: FF_X26_Y22_N11
\micro|u_ir|instruccion_guardada[14]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \micro|u_ir|instruccion_guardada~14_combout\,
	ena => \micro|u_ir|instruccion_guardada~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \micro|u_ir|instruccion_guardada\(14));

-- Location: LCCOMB_X23_Y24_N22
\micro|u_control|estado_actual~14\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|u_control|estado_actual~14_combout\ = (inicio(7) & (\micro|u_ir|instruccion_guardada\(13) & (\micro|u_control|estado_actual.DECODE~q\ & !\micro|u_ir|instruccion_guardada\(14))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000010000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => inicio(7),
	datab => \micro|u_ir|instruccion_guardada\(13),
	datac => \micro|u_control|estado_actual.DECODE~q\,
	datad => \micro|u_ir|instruccion_guardada\(14),
	combout => \micro|u_control|estado_actual~14_combout\);

-- Location: LCCOMB_X26_Y22_N4
\micro|u_ir|instruccion_guardada~11\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|u_ir|instruccion_guardada~11_combout\ = (\micro|u_rom|Mux15_rtl_0|auto_generated|ram_block1a11\ & inicio(7))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100000011000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \micro|u_rom|Mux15_rtl_0|auto_generated|ram_block1a11\,
	datac => inicio(7),
	combout => \micro|u_ir|instruccion_guardada~11_combout\);

-- Location: FF_X26_Y22_N5
\micro|u_ir|instruccion_guardada[12]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \micro|u_ir|instruccion_guardada~11_combout\,
	ena => \micro|u_ir|instruccion_guardada~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \micro|u_ir|instruccion_guardada\(12));

-- Location: LCCOMB_X26_Y22_N30
\micro|u_ir|instruccion_guardada~12\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|u_ir|instruccion_guardada~12_combout\ = (inicio(7) & \micro|u_rom|Mux15_rtl_0|auto_generated|ram_block1a14\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010000010100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => inicio(7),
	datac => \micro|u_rom|Mux15_rtl_0|auto_generated|ram_block1a14\,
	combout => \micro|u_ir|instruccion_guardada~12_combout\);

-- Location: FF_X26_Y22_N31
\micro|u_ir|instruccion_guardada[15]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \micro|u_ir|instruccion_guardada~12_combout\,
	ena => \micro|u_ir|instruccion_guardada~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \micro|u_ir|instruccion_guardada\(15));

-- Location: LCCOMB_X23_Y24_N24
\micro|u_control|estado_actual~24\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|u_control|estado_actual~24_combout\ = (\micro|u_control|estado_actual~14_combout\ & (\micro|u_ir|instruccion_guardada\(12) & \micro|u_ir|instruccion_guardada\(15)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \micro|u_control|estado_actual~14_combout\,
	datac => \micro|u_ir|instruccion_guardada\(12),
	datad => \micro|u_ir|instruccion_guardada\(15),
	combout => \micro|u_control|estado_actual~24_combout\);

-- Location: FF_X23_Y24_N25
\micro|u_control|estado_actual.EXEC_JZ\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \micro|u_control|estado_actual~24_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \micro|u_control|estado_actual.EXEC_JZ~q\);

-- Location: LCCOMB_X23_Y24_N12
\micro|u_control|estado_actual~23\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|u_control|estado_actual~23_combout\ = (\micro|u_control|estado_actual~14_combout\ & (!\micro|u_ir|instruccion_guardada\(12) & \micro|u_ir|instruccion_guardada\(15)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000101000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \micro|u_control|estado_actual~14_combout\,
	datac => \micro|u_ir|instruccion_guardada\(12),
	datad => \micro|u_ir|instruccion_guardada\(15),
	combout => \micro|u_control|estado_actual~23_combout\);

-- Location: FF_X23_Y24_N13
\micro|u_control|estado_actual.EXEC_JMP\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \micro|u_control|estado_actual~23_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \micro|u_control|estado_actual.EXEC_JMP~q\);

-- Location: LCCOMB_X23_Y24_N0
\micro|u_control|estado_actual~21\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|u_control|estado_actual~21_combout\ = (\micro|u_control|estado_actual~14_combout\ & (!\micro|u_ir|instruccion_guardada\(15) & !\micro|u_ir|instruccion_guardada\(12)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000001000000010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \micro|u_control|estado_actual~14_combout\,
	datab => \micro|u_ir|instruccion_guardada\(15),
	datac => \micro|u_ir|instruccion_guardada\(12),
	combout => \micro|u_control|estado_actual~21_combout\);

-- Location: FF_X23_Y24_N1
\micro|u_control|estado_actual.LOAD_DIR\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \micro|u_control|estado_actual~21_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \micro|u_control|estado_actual.LOAD_DIR~q\);

-- Location: LCCOMB_X27_Y25_N12
\micro|u_control|estado_actual~16\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|u_control|estado_actual~16_combout\ = (\micro|u_control|estado_actual.LOAD_DIR~q\ & inicio(7))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \micro|u_control|estado_actual.LOAD_DIR~q\,
	datad => inicio(7),
	combout => \micro|u_control|estado_actual~16_combout\);

-- Location: FF_X27_Y25_N13
\micro|u_control|estado_actual.LOAD_REG\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \micro|u_control|estado_actual~16_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \micro|u_control|estado_actual.LOAD_REG~q\);

-- Location: LCCOMB_X27_Y25_N24
\micro|u_control|sel_dato_banco[1]~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|u_control|sel_dato_banco[1]~0_combout\ = (inicio(7) & \micro|u_control|estado_actual.LOAD_REG~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => inicio(7),
	datad => \micro|u_control|estado_actual.LOAD_REG~q\,
	combout => \micro|u_control|sel_dato_banco[1]~0_combout\);

-- Location: FF_X22_Y23_N31
\micro|u_ram|memoria_rtl_0_bypass[17]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \micro|u_banco|registros~44_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \micro|u_ram|memoria_rtl_0_bypass\(17));

-- Location: LCCOMB_X23_Y24_N16
\micro|u_control|estado_actual~15\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|u_control|estado_actual~15_combout\ = (\micro|u_control|estado_actual~14_combout\ & (!\micro|u_ir|instruccion_guardada\(15) & \micro|u_ir|instruccion_guardada\(12)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010000000100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \micro|u_control|estado_actual~14_combout\,
	datab => \micro|u_ir|instruccion_guardada\(15),
	datac => \micro|u_ir|instruccion_guardada\(12),
	combout => \micro|u_control|estado_actual~15_combout\);

-- Location: FF_X23_Y24_N17
\micro|u_control|estado_actual.EXEC_STORE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \micro|u_control|estado_actual~15_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \micro|u_control|estado_actual.EXEC_STORE~q\);

-- Location: LCCOMB_X30_Y23_N14
\micro|u_interfaz|Mux0~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|u_interfaz|Mux0~0_combout\ = (\micro|u_ir|instruccion_guardada\(5) & (\micro|u_ir|instruccion_guardada\(7) & (\micro|u_ir|instruccion_guardada\(6) & \micro|u_ir|instruccion_guardada\(4))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \micro|u_ir|instruccion_guardada\(5),
	datab => \micro|u_ir|instruccion_guardada\(7),
	datac => \micro|u_ir|instruccion_guardada\(6),
	datad => \micro|u_ir|instruccion_guardada\(4),
	combout => \micro|u_interfaz|Mux0~0_combout\);

-- Location: LCCOMB_X22_Y23_N2
\micro|u_ram|memoria~24\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|u_ram|memoria~24_combout\ = (\micro|u_control|estado_actual.EXEC_STORE~q\ & (!\micro|u_interfaz|Mux0~0_combout\ & inicio(7)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010000000100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \micro|u_control|estado_actual.EXEC_STORE~q\,
	datab => \micro|u_interfaz|Mux0~0_combout\,
	datac => inicio(7),
	combout => \micro|u_ram|memoria~24_combout\);

-- Location: FF_X30_Y23_N23
\micro|u_ram|memoria_rtl_0_bypass[14]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \micro|u_ir|instruccion_guardada~5_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \micro|u_ram|memoria_rtl_0_bypass\(14));

-- Location: FF_X30_Y23_N21
\micro|u_ram|memoria_rtl_0_bypass[16]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \micro|u_ir|instruccion_guardada~6_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \micro|u_ram|memoria_rtl_0_bypass\(16));

-- Location: FF_X30_Y23_N13
\micro|u_ram|memoria_rtl_0_bypass[13]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	asdata => \micro|u_ir|instruccion_guardada\(6),
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \micro|u_ram|memoria_rtl_0_bypass\(13));

-- Location: LCCOMB_X30_Y23_N24
\micro|u_ram|memoria_rtl_0_bypass[15]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|u_ram|memoria_rtl_0_bypass[15]~feeder_combout\ = \micro|u_ir|instruccion_guardada\(7)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \micro|u_ir|instruccion_guardada\(7),
	combout => \micro|u_ram|memoria_rtl_0_bypass[15]~feeder_combout\);

-- Location: FF_X30_Y23_N25
\micro|u_ram|memoria_rtl_0_bypass[15]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \micro|u_ram|memoria_rtl_0_bypass[15]~feeder_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \micro|u_ram|memoria_rtl_0_bypass\(15));

-- Location: LCCOMB_X30_Y23_N12
\micro|u_ram|memoria~21\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|u_ram|memoria~21_combout\ = (\micro|u_ram|memoria_rtl_0_bypass\(14) & (\micro|u_ram|memoria_rtl_0_bypass\(13) & (\micro|u_ram|memoria_rtl_0_bypass\(16) $ (!\micro|u_ram|memoria_rtl_0_bypass\(15))))) # (!\micro|u_ram|memoria_rtl_0_bypass\(14) & 
-- (!\micro|u_ram|memoria_rtl_0_bypass\(13) & (\micro|u_ram|memoria_rtl_0_bypass\(16) $ (!\micro|u_ram|memoria_rtl_0_bypass\(15)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000010000100001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \micro|u_ram|memoria_rtl_0_bypass\(14),
	datab => \micro|u_ram|memoria_rtl_0_bypass\(16),
	datac => \micro|u_ram|memoria_rtl_0_bypass\(13),
	datad => \micro|u_ram|memoria_rtl_0_bypass\(15),
	combout => \micro|u_ram|memoria~21_combout\);

-- Location: FF_X22_Y23_N3
\micro|u_ram|memoria_rtl_0_bypass[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \micro|u_ram|memoria~24_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \micro|u_ram|memoria_rtl_0_bypass\(0));

-- Location: FF_X22_Y23_N11
\micro|u_ram|memoria_rtl_0_bypass[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	asdata => \micro|u_ir|instruccion_guardada\(2),
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \micro|u_ram|memoria_rtl_0_bypass\(5));

-- Location: FF_X22_Y23_N17
\micro|u_ram|memoria_rtl_0_bypass[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \micro|u_ir|instruccion_guardada~7_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \micro|u_ram|memoria_rtl_0_bypass\(6));

-- Location: LCCOMB_X22_Y23_N10
\micro|u_ram|memoria~18\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|u_ram|memoria~18_combout\ = \micro|u_ram|memoria_rtl_0_bypass\(5) $ (\micro|u_ram|memoria_rtl_0_bypass\(6))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \micro|u_ram|memoria_rtl_0_bypass\(5),
	datad => \micro|u_ram|memoria_rtl_0_bypass\(6),
	combout => \micro|u_ram|memoria~18_combout\);

-- Location: FF_X22_Y23_N25
\micro|u_ram|memoria_rtl_0_bypass[8]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \micro|u_ir|instruccion_guardada~8_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \micro|u_ram|memoria_rtl_0_bypass\(8));

-- Location: FF_X22_Y23_N13
\micro|u_ram|memoria_rtl_0_bypass[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	asdata => \micro|u_ir|instruccion_guardada\(3),
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \micro|u_ram|memoria_rtl_0_bypass\(7));

-- Location: FF_X23_Y19_N9
\micro|u_ram|memoria_rtl_0_bypass[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \micro|u_ir|instruccion_guardada~10_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \micro|u_ram|memoria_rtl_0_bypass\(4));

-- Location: FF_X23_Y19_N23
\micro|u_ram|memoria_rtl_0_bypass[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \micro|u_ir|instruccion_guardada~9_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \micro|u_ram|memoria_rtl_0_bypass\(2));

-- Location: FF_X23_Y19_N5
\micro|u_ram|memoria_rtl_0_bypass[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	asdata => \micro|u_ir|instruccion_guardada\(0),
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \micro|u_ram|memoria_rtl_0_bypass\(1));

-- Location: FF_X23_Y19_N15
\micro|u_ram|memoria_rtl_0_bypass[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	asdata => \micro|u_ir|instruccion_guardada\(1),
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \micro|u_ram|memoria_rtl_0_bypass\(3));

-- Location: LCCOMB_X23_Y19_N4
\micro|u_ram|memoria~17\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|u_ram|memoria~17_combout\ = (\micro|u_ram|memoria_rtl_0_bypass\(4) & (\micro|u_ram|memoria_rtl_0_bypass\(3) & (\micro|u_ram|memoria_rtl_0_bypass\(2) $ (!\micro|u_ram|memoria_rtl_0_bypass\(1))))) # (!\micro|u_ram|memoria_rtl_0_bypass\(4) & 
-- (!\micro|u_ram|memoria_rtl_0_bypass\(3) & (\micro|u_ram|memoria_rtl_0_bypass\(2) $ (!\micro|u_ram|memoria_rtl_0_bypass\(1)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000001001000001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \micro|u_ram|memoria_rtl_0_bypass\(4),
	datab => \micro|u_ram|memoria_rtl_0_bypass\(2),
	datac => \micro|u_ram|memoria_rtl_0_bypass\(1),
	datad => \micro|u_ram|memoria_rtl_0_bypass\(3),
	combout => \micro|u_ram|memoria~17_combout\);

-- Location: LCCOMB_X22_Y23_N12
\micro|u_ram|memoria~19\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|u_ram|memoria~19_combout\ = (!\micro|u_ram|memoria~18_combout\ & (\micro|u_ram|memoria~17_combout\ & (\micro|u_ram|memoria_rtl_0_bypass\(8) $ (!\micro|u_ram|memoria_rtl_0_bypass\(7)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100000100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \micro|u_ram|memoria~18_combout\,
	datab => \micro|u_ram|memoria_rtl_0_bypass\(8),
	datac => \micro|u_ram|memoria_rtl_0_bypass\(7),
	datad => \micro|u_ram|memoria~17_combout\,
	combout => \micro|u_ram|memoria~19_combout\);

-- Location: FF_X30_Y23_N27
\micro|u_ram|memoria_rtl_0_bypass[12]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \micro|u_ir|instruccion_guardada~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \micro|u_ram|memoria_rtl_0_bypass\(12));

-- Location: FF_X30_Y23_N7
\micro|u_ram|memoria_rtl_0_bypass[10]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \micro|u_ir|instruccion_guardada~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \micro|u_ram|memoria_rtl_0_bypass\(10));

-- Location: FF_X30_Y23_N19
\micro|u_ram|memoria_rtl_0_bypass[9]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	asdata => \micro|u_ir|instruccion_guardada\(4),
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \micro|u_ram|memoria_rtl_0_bypass\(9));

-- Location: LCCOMB_X30_Y23_N28
\micro|u_ram|memoria_rtl_0_bypass[11]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|u_ram|memoria_rtl_0_bypass[11]~feeder_combout\ = \micro|u_ir|instruccion_guardada\(5)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \micro|u_ir|instruccion_guardada\(5),
	combout => \micro|u_ram|memoria_rtl_0_bypass[11]~feeder_combout\);

-- Location: FF_X30_Y23_N29
\micro|u_ram|memoria_rtl_0_bypass[11]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \micro|u_ram|memoria_rtl_0_bypass[11]~feeder_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \micro|u_ram|memoria_rtl_0_bypass\(11));

-- Location: LCCOMB_X30_Y23_N18
\micro|u_ram|memoria~20\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|u_ram|memoria~20_combout\ = (\micro|u_ram|memoria_rtl_0_bypass\(12) & (\micro|u_ram|memoria_rtl_0_bypass\(11) & (\micro|u_ram|memoria_rtl_0_bypass\(10) $ (!\micro|u_ram|memoria_rtl_0_bypass\(9))))) # (!\micro|u_ram|memoria_rtl_0_bypass\(12) & 
-- (!\micro|u_ram|memoria_rtl_0_bypass\(11) & (\micro|u_ram|memoria_rtl_0_bypass\(10) $ (!\micro|u_ram|memoria_rtl_0_bypass\(9)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000001001000001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \micro|u_ram|memoria_rtl_0_bypass\(12),
	datab => \micro|u_ram|memoria_rtl_0_bypass\(10),
	datac => \micro|u_ram|memoria_rtl_0_bypass\(9),
	datad => \micro|u_ram|memoria_rtl_0_bypass\(11),
	combout => \micro|u_ram|memoria~20_combout\);

-- Location: LCCOMB_X30_Y23_N2
\micro|u_ram|memoria~22\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|u_ram|memoria~22_combout\ = (\micro|u_ram|memoria~21_combout\ & (\micro|u_ram|memoria_rtl_0_bypass\(0) & (\micro|u_ram|memoria~19_combout\ & \micro|u_ram|memoria~20_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \micro|u_ram|memoria~21_combout\,
	datab => \micro|u_ram|memoria_rtl_0_bypass\(0),
	datac => \micro|u_ram|memoria~19_combout\,
	datad => \micro|u_ram|memoria~20_combout\,
	combout => \micro|u_ram|memoria~22_combout\);

-- Location: FF_X23_Y21_N27
\micro|u_ram|memoria_rtl_0_bypass[19]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \micro|u_banco|registros~60_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \micro|u_ram|memoria_rtl_0_bypass\(19));

-- Location: LCCOMB_X27_Y25_N28
\micro|u_control|estado_actual~17\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|u_control|estado_actual~17_combout\ = (\micro|u_control|estado_actual.DECODE~q\ & inicio(7))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \micro|u_control|estado_actual.DECODE~q\,
	datad => inicio(7),
	combout => \micro|u_control|estado_actual~17_combout\);

-- Location: LCCOMB_X23_Y24_N2
\micro|u_control|estado_actual~25\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|u_control|estado_actual~25_combout\ = (\micro|u_control|estado_actual~17_combout\ & ((\micro|u_ir|instruccion_guardada\(15) & (!\micro|u_ir|instruccion_guardada\(13) & !\micro|u_ir|instruccion_guardada\(14))) # 
-- (!\micro|u_ir|instruccion_guardada\(15) & ((\micro|u_ir|instruccion_guardada\(14))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011000001000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \micro|u_ir|instruccion_guardada\(13),
	datab => \micro|u_ir|instruccion_guardada\(15),
	datac => \micro|u_control|estado_actual~17_combout\,
	datad => \micro|u_ir|instruccion_guardada\(14),
	combout => \micro|u_control|estado_actual~25_combout\);

-- Location: FF_X23_Y24_N3
\micro|u_control|estado_actual.EXEC_ALU\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \micro|u_control|estado_actual~25_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \micro|u_control|estado_actual.EXEC_ALU~q\);

-- Location: LCCOMB_X26_Y22_N2
\micro|u_control|sel_dato_banco[0]~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|u_control|sel_dato_banco[0]~1_combout\ = (inicio(7) & \micro|u_control|estado_actual.EXEC_ALU~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010000010100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => inicio(7),
	datac => \micro|u_control|estado_actual.EXEC_ALU~q\,
	combout => \micro|u_control|sel_dato_banco[0]~1_combout\);

-- Location: LCCOMB_X23_Y24_N28
\micro|u_alu|Mux0~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|u_alu|Mux0~1_combout\ = (\micro|u_ir|instruccion_guardada\(13) & (!\micro|u_ir|instruccion_guardada\(15) & \micro|u_ir|instruccion_guardada\(14)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000101000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \micro|u_ir|instruccion_guardada\(13),
	datac => \micro|u_ir|instruccion_guardada\(15),
	datad => \micro|u_ir|instruccion_guardada\(14),
	combout => \micro|u_alu|Mux0~1_combout\);

-- Location: LCCOMB_X30_Y22_N2
\micro|u_rom|Mux6~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|u_rom|Mux6~0_combout\ = (!\micro|u_pc|direccion\(3) & (\micro|u_pc|direccion\(2) & (!\micro|u_pc|direccion\(0) & \micro|u_pc|direccion\(1))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000010000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \micro|u_pc|direccion\(3),
	datab => \micro|u_pc|direccion\(2),
	datac => \micro|u_pc|direccion\(0),
	datad => \micro|u_pc|direccion\(1),
	combout => \micro|u_rom|Mux6~0_combout\);

-- Location: LCCOMB_X30_Y22_N12
\micro|u_rom|Mux6~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|u_rom|Mux6~1_combout\ = (!\micro|u_pc|direccion\(6) & (!\micro|u_pc|direccion\(7) & (!\micro|u_pc|direccion\(4) & !\micro|u_pc|direccion\(5))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \micro|u_pc|direccion\(6),
	datab => \micro|u_pc|direccion\(7),
	datac => \micro|u_pc|direccion\(4),
	datad => \micro|u_pc|direccion\(5),
	combout => \micro|u_rom|Mux6~1_combout\);

-- Location: LCCOMB_X30_Y22_N16
\micro|u_rom|Mux6~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|u_rom|Mux6~2_combout\ = (\micro|u_rom|Mux6~0_combout\ & \micro|u_rom|Mux6~1_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \micro|u_rom|Mux6~0_combout\,
	datad => \micro|u_rom|Mux6~1_combout\,
	combout => \micro|u_rom|Mux6~2_combout\);

-- Location: FF_X30_Y22_N17
\micro|u_rom|instruccion[9]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \micro|u_rom|Mux6~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \micro|u_rom|instruccion\(9));

-- Location: LCCOMB_X26_Y22_N20
\micro|u_ir|instruccion_guardada~15\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|u_ir|instruccion_guardada~15_combout\ = (inicio(7) & \micro|u_rom|instruccion\(9))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => inicio(7),
	datad => \micro|u_rom|instruccion\(9),
	combout => \micro|u_ir|instruccion_guardada~15_combout\);

-- Location: FF_X26_Y22_N21
\micro|u_ir|instruccion_guardada[9]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \micro|u_ir|instruccion_guardada~15_combout\,
	ena => \micro|u_ir|instruccion_guardada~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \micro|u_ir|instruccion_guardada\(9));

-- Location: LCCOMB_X26_Y22_N26
\micro|u_ir|instruccion_guardada~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|u_ir|instruccion_guardada~2_combout\ = (\micro|u_rom|Mux15_rtl_0|auto_generated|ram_block1a9\ & inicio(7))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100000011000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \micro|u_rom|Mux15_rtl_0|auto_generated|ram_block1a9\,
	datac => inicio(7),
	combout => \micro|u_ir|instruccion_guardada~2_combout\);

-- Location: FF_X26_Y22_N27
\micro|u_ir|instruccion_guardada[10]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \micro|u_ir|instruccion_guardada~2_combout\,
	ena => \micro|u_ir|instruccion_guardada~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \micro|u_ir|instruccion_guardada\(10));

-- Location: LCCOMB_X23_Y24_N10
\micro|u_alu|Mux0~4\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|u_alu|Mux0~4_combout\ = (!\micro|u_ir|instruccion_guardada\(13) & !\micro|u_ir|instruccion_guardada\(14))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001010101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \micro|u_ir|instruccion_guardada\(13),
	datad => \micro|u_ir|instruccion_guardada\(14),
	combout => \micro|u_alu|Mux0~4_combout\);

-- Location: LCCOMB_X23_Y24_N4
\micro|u_control|estado_actual~18\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|u_control|estado_actual~18_combout\ = (\micro|u_alu|Mux0~4_combout\ & (\micro|u_ir|instruccion_guardada\(12) & (\micro|u_control|estado_actual~17_combout\ & !\micro|u_ir|instruccion_guardada\(15))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000010000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \micro|u_alu|Mux0~4_combout\,
	datab => \micro|u_ir|instruccion_guardada\(12),
	datac => \micro|u_control|estado_actual~17_combout\,
	datad => \micro|u_ir|instruccion_guardada\(15),
	combout => \micro|u_control|estado_actual~18_combout\);

-- Location: FF_X23_Y24_N5
\micro|u_control|estado_actual.EXEC_LDI\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \micro|u_control|estado_actual~18_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \micro|u_control|estado_actual.EXEC_LDI~q\);

-- Location: LCCOMB_X26_Y22_N28
\micro|u_control|banco_escribir~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|u_control|banco_escribir~0_combout\ = (inicio(7) & ((\micro|u_control|estado_actual.EXEC_ALU~q\) # ((\micro|u_control|estado_actual.EXEC_LDI~q\) # (\micro|u_control|estado_actual.LOAD_REG~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101010101000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => inicio(7),
	datab => \micro|u_control|estado_actual.EXEC_ALU~q\,
	datac => \micro|u_control|estado_actual.EXEC_LDI~q\,
	datad => \micro|u_control|estado_actual.LOAD_REG~q\,
	combout => \micro|u_control|banco_escribir~0_combout\);

-- Location: LCCOMB_X26_Y22_N0
\micro|u_ir|instruccion_guardada~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|u_ir|instruccion_guardada~0_combout\ = (inicio(7) & \micro|u_rom|Mux15_rtl_0|auto_generated|ram_block1a10\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010000010100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => inicio(7),
	datac => \micro|u_rom|Mux15_rtl_0|auto_generated|ram_block1a10\,
	combout => \micro|u_ir|instruccion_guardada~0_combout\);

-- Location: FF_X26_Y22_N1
\micro|u_ir|instruccion_guardada[11]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \micro|u_ir|instruccion_guardada~0_combout\,
	ena => \micro|u_ir|instruccion_guardada~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \micro|u_ir|instruccion_guardada\(11));

-- Location: LCCOMB_X23_Y18_N24
\micro|u_banco|registros~47\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|u_banco|registros~47_combout\ = (!\micro|u_ir|instruccion_guardada\(10) & (\micro|u_control|banco_escribir~0_combout\ & \micro|u_ir|instruccion_guardada\(11)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100010000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \micro|u_ir|instruccion_guardada\(10),
	datab => \micro|u_control|banco_escribir~0_combout\,
	datad => \micro|u_ir|instruccion_guardada\(11),
	combout => \micro|u_banco|registros~47_combout\);

-- Location: FF_X21_Y20_N29
\micro|u_banco|registros~31\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	asdata => \micro|Mux3~1_combout\,
	sload => VCC,
	ena => \micro|u_banco|registros~47_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \micro|u_banco|registros~31_q\);

-- Location: LCCOMB_X23_Y18_N18
\micro|u_banco|registros~48\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|u_banco|registros~48_combout\ = (\micro|u_ir|instruccion_guardada\(10) & (\micro|u_control|banco_escribir~0_combout\ & !\micro|u_ir|instruccion_guardada\(11)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000010001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \micro|u_ir|instruccion_guardada\(10),
	datab => \micro|u_control|banco_escribir~0_combout\,
	datad => \micro|u_ir|instruccion_guardada\(11),
	combout => \micro|u_banco|registros~48_combout\);

-- Location: FF_X23_Y18_N9
\micro|u_banco|registros~23\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	asdata => \micro|Mux3~1_combout\,
	sload => VCC,
	ena => \micro|u_banco|registros~48_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \micro|u_banco|registros~23_q\);

-- Location: LCCOMB_X23_Y18_N0
\micro|u_banco|registros~49\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|u_banco|registros~49_combout\ = (\micro|u_control|banco_escribir~0_combout\ & (!\micro|u_ir|instruccion_guardada\(10) & !\micro|u_ir|instruccion_guardada\(11)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \micro|u_control|banco_escribir~0_combout\,
	datac => \micro|u_ir|instruccion_guardada\(10),
	datad => \micro|u_ir|instruccion_guardada\(11),
	combout => \micro|u_banco|registros~49_combout\);

-- Location: FF_X23_Y18_N27
\micro|u_banco|registros~15\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	asdata => \micro|Mux3~1_combout\,
	sload => VCC,
	ena => \micro|u_banco|registros~49_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \micro|u_banco|registros~15_q\);

-- Location: LCCOMB_X26_Y22_N22
\micro|u_ir|instruccion_guardada~16\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|u_ir|instruccion_guardada~16_combout\ = (\micro|u_rom|Mux15_rtl_0|auto_generated|ram_block1a8\ & inicio(7))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010000010100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \micro|u_rom|Mux15_rtl_0|auto_generated|ram_block1a8\,
	datac => inicio(7),
	combout => \micro|u_ir|instruccion_guardada~16_combout\);

-- Location: FF_X26_Y22_N23
\micro|u_ir|instruccion_guardada[8]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \micro|u_ir|instruccion_guardada~16_combout\,
	ena => \micro|u_ir|instruccion_guardada~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \micro|u_ir|instruccion_guardada\(8));

-- Location: LCCOMB_X23_Y18_N26
\micro|u_banco|registros~65\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|u_banco|registros~65_combout\ = (\micro|u_ir|instruccion_guardada\(9) & (((\micro|u_ir|instruccion_guardada\(8))))) # (!\micro|u_ir|instruccion_guardada\(9) & ((\micro|u_ir|instruccion_guardada\(8) & (\micro|u_banco|registros~23_q\)) # 
-- (!\micro|u_ir|instruccion_guardada\(8) & ((\micro|u_banco|registros~15_q\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111001010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \micro|u_ir|instruccion_guardada\(9),
	datab => \micro|u_banco|registros~23_q\,
	datac => \micro|u_banco|registros~15_q\,
	datad => \micro|u_ir|instruccion_guardada\(8),
	combout => \micro|u_banco|registros~65_combout\);

-- Location: LCCOMB_X21_Y20_N28
\micro|u_banco|registros~66\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|u_banco|registros~66_combout\ = (\micro|u_ir|instruccion_guardada\(9) & ((\micro|u_banco|registros~65_combout\ & (\micro|u_banco|registros~39_q\)) # (!\micro|u_banco|registros~65_combout\ & ((\micro|u_banco|registros~31_q\))))) # 
-- (!\micro|u_ir|instruccion_guardada\(9) & (((\micro|u_banco|registros~65_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011101111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \micro|u_banco|registros~39_q\,
	datab => \micro|u_ir|instruccion_guardada\(9),
	datac => \micro|u_banco|registros~31_q\,
	datad => \micro|u_banco|registros~65_combout\,
	combout => \micro|u_banco|registros~66_combout\);

-- Location: LCCOMB_X23_Y24_N14
\micro|u_alu|Mux0~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|u_alu|Mux0~2_combout\ = (\micro|u_ir|instruccion_guardada\(15)) # ((\micro|u_ir|instruccion_guardada\(13) & (\micro|u_ir|instruccion_guardada\(12) & \micro|u_ir|instruccion_guardada\(14))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110110011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \micro|u_ir|instruccion_guardada\(13),
	datab => \micro|u_ir|instruccion_guardada\(15),
	datac => \micro|u_ir|instruccion_guardada\(12),
	datad => \micro|u_ir|instruccion_guardada\(14),
	combout => \micro|u_alu|Mux0~2_combout\);

-- Location: LCCOMB_X28_Y22_N2
\micro|u_alu|Add0~15\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|u_alu|Add0~15_combout\ = \micro|u_ir|instruccion_guardada\(12) $ (\micro|u_banco|registros~66_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \micro|u_ir|instruccion_guardada\(12),
	datad => \micro|u_banco|registros~66_combout\,
	combout => \micro|u_alu|Add0~15_combout\);

-- Location: FF_X26_Y22_N9
\micro|u_banco|registros~30\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	asdata => \micro|Mux4~1_combout\,
	sload => VCC,
	ena => \micro|u_banco|registros~47_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \micro|u_banco|registros~30_q\);

-- Location: FF_X23_Y18_N11
\micro|u_banco|registros~14\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	asdata => \micro|Mux4~1_combout\,
	sload => VCC,
	ena => \micro|u_banco|registros~49_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \micro|u_banco|registros~14_q\);

-- Location: LCCOMB_X23_Y18_N10
\micro|u_banco|registros~57\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|u_banco|registros~57_combout\ = (\micro|u_ir|instruccion_guardada\(9) & ((\micro|u_banco|registros~30_q\) # ((\micro|u_ir|instruccion_guardada\(8))))) # (!\micro|u_ir|instruccion_guardada\(9) & (((\micro|u_banco|registros~14_q\ & 
-- !\micro|u_ir|instruccion_guardada\(8)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101011011000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \micro|u_ir|instruccion_guardada\(9),
	datab => \micro|u_banco|registros~30_q\,
	datac => \micro|u_banco|registros~14_q\,
	datad => \micro|u_ir|instruccion_guardada\(8),
	combout => \micro|u_banco|registros~57_combout\);

-- Location: FF_X23_Y18_N17
\micro|u_banco|registros~22\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	asdata => \micro|Mux4~1_combout\,
	sload => VCC,
	ena => \micro|u_banco|registros~48_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \micro|u_banco|registros~22_q\);

-- Location: LCCOMB_X23_Y18_N16
\micro|u_banco|registros~58\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|u_banco|registros~58_combout\ = (\micro|u_banco|registros~57_combout\ & ((\micro|u_banco|registros~38_q\) # ((!\micro|u_ir|instruccion_guardada\(8))))) # (!\micro|u_banco|registros~57_combout\ & (((\micro|u_banco|registros~22_q\ & 
-- \micro|u_ir|instruccion_guardada\(8)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101100010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \micro|u_banco|registros~57_combout\,
	datab => \micro|u_banco|registros~38_q\,
	datac => \micro|u_banco|registros~22_q\,
	datad => \micro|u_ir|instruccion_guardada\(8),
	combout => \micro|u_banco|registros~58_combout\);

-- Location: LCCOMB_X28_Y22_N30
\micro|u_alu|Add0~8\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|u_alu|Add0~8_combout\ = \micro|u_banco|registros~58_combout\ $ (\micro|u_ir|instruccion_guardada\(12))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \micro|u_banco|registros~58_combout\,
	datac => \micro|u_ir|instruccion_guardada\(12),
	combout => \micro|u_alu|Add0~8_combout\);

-- Location: FF_X23_Y18_N5
\micro|u_banco|registros~21\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	asdata => \micro|Mux5~1_combout\,
	sload => VCC,
	ena => \micro|u_banco|registros~48_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \micro|u_banco|registros~21_q\);

-- Location: FF_X23_Y18_N23
\micro|u_banco|registros~13\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	asdata => \micro|Mux5~1_combout\,
	sload => VCC,
	ena => \micro|u_banco|registros~49_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \micro|u_banco|registros~13_q\);

-- Location: LCCOMB_X23_Y18_N22
\micro|u_banco|registros~61\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|u_banco|registros~61_combout\ = (\micro|u_ir|instruccion_guardada\(9) & (((\micro|u_ir|instruccion_guardada\(8))))) # (!\micro|u_ir|instruccion_guardada\(9) & ((\micro|u_ir|instruccion_guardada\(8) & (\micro|u_banco|registros~21_q\)) # 
-- (!\micro|u_ir|instruccion_guardada\(8) & ((\micro|u_banco|registros~13_q\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111001010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \micro|u_ir|instruccion_guardada\(9),
	datab => \micro|u_banco|registros~21_q\,
	datac => \micro|u_banco|registros~13_q\,
	datad => \micro|u_ir|instruccion_guardada\(8),
	combout => \micro|u_banco|registros~61_combout\);

-- Location: FF_X23_Y21_N25
\micro|u_banco|registros~29\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	asdata => \micro|Mux5~1_combout\,
	sload => VCC,
	ena => \micro|u_banco|registros~47_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \micro|u_banco|registros~29_q\);

-- Location: LCCOMB_X23_Y21_N24
\micro|u_banco|registros~62\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|u_banco|registros~62_combout\ = (\micro|u_banco|registros~61_combout\ & (((\micro|u_banco|registros~37_q\)) # (!\micro|u_ir|instruccion_guardada\(9)))) # (!\micro|u_banco|registros~61_combout\ & (\micro|u_ir|instruccion_guardada\(9) & 
-- (\micro|u_banco|registros~29_q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110101001100010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \micro|u_banco|registros~61_combout\,
	datab => \micro|u_ir|instruccion_guardada\(9),
	datac => \micro|u_banco|registros~29_q\,
	datad => \micro|u_banco|registros~37_q\,
	combout => \micro|u_banco|registros~62_combout\);

-- Location: LCCOMB_X28_Y22_N24
\micro|u_alu|Add0~9\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|u_alu|Add0~9_combout\ = \micro|u_ir|instruccion_guardada\(12) $ (\micro|u_banco|registros~62_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \micro|u_ir|instruccion_guardada\(12),
	datac => \micro|u_banco|registros~62_combout\,
	combout => \micro|u_alu|Add0~9_combout\);

-- Location: FF_X26_Y22_N15
\micro|u_banco|registros~28\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	asdata => \micro|Mux6~1_combout\,
	sload => VCC,
	ena => \micro|u_banco|registros~47_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \micro|u_banco|registros~28_q\);

-- Location: FF_X23_Y18_N31
\micro|u_banco|registros~12\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	asdata => \micro|Mux6~1_combout\,
	sload => VCC,
	ena => \micro|u_banco|registros~49_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \micro|u_banco|registros~12_q\);

-- Location: LCCOMB_X23_Y18_N30
\micro|u_banco|registros~53\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|u_banco|registros~53_combout\ = (\micro|u_ir|instruccion_guardada\(9) & ((\micro|u_banco|registros~28_q\) # ((\micro|u_ir|instruccion_guardada\(8))))) # (!\micro|u_ir|instruccion_guardada\(9) & (((\micro|u_banco|registros~12_q\ & 
-- !\micro|u_ir|instruccion_guardada\(8)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101011011000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \micro|u_ir|instruccion_guardada\(9),
	datab => \micro|u_banco|registros~28_q\,
	datac => \micro|u_banco|registros~12_q\,
	datad => \micro|u_ir|instruccion_guardada\(8),
	combout => \micro|u_banco|registros~53_combout\);

-- Location: FF_X23_Y18_N29
\micro|u_banco|registros~20\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	asdata => \micro|Mux6~1_combout\,
	sload => VCC,
	ena => \micro|u_banco|registros~48_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \micro|u_banco|registros~20_q\);

-- Location: LCCOMB_X23_Y18_N28
\micro|u_banco|registros~54\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|u_banco|registros~54_combout\ = (\micro|u_banco|registros~53_combout\ & ((\micro|u_banco|registros~36_q\) # ((!\micro|u_ir|instruccion_guardada\(8))))) # (!\micro|u_banco|registros~53_combout\ & (((\micro|u_banco|registros~20_q\ & 
-- \micro|u_ir|instruccion_guardada\(8)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101100010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \micro|u_banco|registros~53_combout\,
	datab => \micro|u_banco|registros~36_q\,
	datac => \micro|u_banco|registros~20_q\,
	datad => \micro|u_ir|instruccion_guardada\(8),
	combout => \micro|u_banco|registros~54_combout\);

-- Location: LCCOMB_X28_Y22_N26
\micro|u_alu|Add0~5\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|u_alu|Add0~5_combout\ = \micro|u_ir|instruccion_guardada\(12) $ (\micro|u_banco|registros~54_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \micro|u_ir|instruccion_guardada\(12),
	datac => \micro|u_banco|registros~54_combout\,
	combout => \micro|u_alu|Add0~5_combout\);

-- Location: FF_X21_Y20_N1
\micro|u_banco|registros~27\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	asdata => \micro|Mux7~2_combout\,
	sload => VCC,
	ena => \micro|u_banco|registros~47_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \micro|u_banco|registros~27_q\);

-- Location: FF_X23_Y18_N25
\micro|u_banco|registros~19\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	asdata => \micro|Mux7~2_combout\,
	sload => VCC,
	ena => \micro|u_banco|registros~48_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \micro|u_banco|registros~19_q\);

-- Location: FF_X23_Y18_N19
\micro|u_banco|registros~11\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	asdata => \micro|Mux7~2_combout\,
	sload => VCC,
	ena => \micro|u_banco|registros~49_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \micro|u_banco|registros~11_q\);

-- Location: LCCOMB_X23_Y18_N6
\micro|u_banco|registros~45\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|u_banco|registros~45_combout\ = (\micro|u_ir|instruccion_guardada\(8) & ((\micro|u_banco|registros~19_q\) # ((\micro|u_ir|instruccion_guardada\(9))))) # (!\micro|u_ir|instruccion_guardada\(8) & (((!\micro|u_ir|instruccion_guardada\(9) & 
-- \micro|u_banco|registros~11_q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010110110101000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \micro|u_ir|instruccion_guardada\(8),
	datab => \micro|u_banco|registros~19_q\,
	datac => \micro|u_ir|instruccion_guardada\(9),
	datad => \micro|u_banco|registros~11_q\,
	combout => \micro|u_banco|registros~45_combout\);

-- Location: LCCOMB_X21_Y20_N0
\micro|u_banco|registros~46\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|u_banco|registros~46_combout\ = (\micro|u_ir|instruccion_guardada\(9) & ((\micro|u_banco|registros~45_combout\ & (\micro|u_banco|registros~35_q\)) # (!\micro|u_banco|registros~45_combout\ & ((\micro|u_banco|registros~27_q\))))) # 
-- (!\micro|u_ir|instruccion_guardada\(9) & (((\micro|u_banco|registros~45_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011101111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \micro|u_banco|registros~35_q\,
	datab => \micro|u_ir|instruccion_guardada\(9),
	datac => \micro|u_banco|registros~27_q\,
	datad => \micro|u_banco|registros~45_combout\,
	combout => \micro|u_banco|registros~46_combout\);

-- Location: LCCOMB_X28_Y22_N0
\micro|u_alu|Add0~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|u_alu|Add0~0_combout\ = \micro|u_ir|instruccion_guardada\(12) $ (\micro|u_banco|registros~46_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010110101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \micro|u_ir|instruccion_guardada\(12),
	datad => \micro|u_banco|registros~46_combout\,
	combout => \micro|u_alu|Add0~0_combout\);

-- Location: LCCOMB_X28_Y22_N4
\micro|u_alu|Add0~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|u_alu|Add0~2_cout\ = CARRY(\micro|u_ir|instruccion_guardada\(12))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \micro|u_ir|instruccion_guardada\(12),
	datad => VCC,
	cout => \micro|u_alu|Add0~2_cout\);

-- Location: LCCOMB_X28_Y22_N6
\micro|u_alu|Add0~3\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|u_alu|Add0~3_combout\ = (\micro|u_banco|registros~44_combout\ & ((\micro|u_alu|Add0~0_combout\ & (\micro|u_alu|Add0~2_cout\ & VCC)) # (!\micro|u_alu|Add0~0_combout\ & (!\micro|u_alu|Add0~2_cout\)))) # (!\micro|u_banco|registros~44_combout\ & 
-- ((\micro|u_alu|Add0~0_combout\ & (!\micro|u_alu|Add0~2_cout\)) # (!\micro|u_alu|Add0~0_combout\ & ((\micro|u_alu|Add0~2_cout\) # (GND)))))
-- \micro|u_alu|Add0~4\ = CARRY((\micro|u_banco|registros~44_combout\ & (!\micro|u_alu|Add0~0_combout\ & !\micro|u_alu|Add0~2_cout\)) # (!\micro|u_banco|registros~44_combout\ & ((!\micro|u_alu|Add0~2_cout\) # (!\micro|u_alu|Add0~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \micro|u_banco|registros~44_combout\,
	datab => \micro|u_alu|Add0~0_combout\,
	datad => VCC,
	cin => \micro|u_alu|Add0~2_cout\,
	combout => \micro|u_alu|Add0~3_combout\,
	cout => \micro|u_alu|Add0~4\);

-- Location: LCCOMB_X28_Y22_N8
\micro|u_alu|Add0~6\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|u_alu|Add0~6_combout\ = ((\micro|u_alu|Add0~5_combout\ $ (\micro|u_banco|registros~52_combout\ $ (!\micro|u_alu|Add0~4\)))) # (GND)
-- \micro|u_alu|Add0~7\ = CARRY((\micro|u_alu|Add0~5_combout\ & ((\micro|u_banco|registros~52_combout\) # (!\micro|u_alu|Add0~4\))) # (!\micro|u_alu|Add0~5_combout\ & (\micro|u_banco|registros~52_combout\ & !\micro|u_alu|Add0~4\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \micro|u_alu|Add0~5_combout\,
	datab => \micro|u_banco|registros~52_combout\,
	datad => VCC,
	cin => \micro|u_alu|Add0~4\,
	combout => \micro|u_alu|Add0~6_combout\,
	cout => \micro|u_alu|Add0~7\);

-- Location: LCCOMB_X28_Y22_N10
\micro|u_alu|Add0~10\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|u_alu|Add0~10_combout\ = (\micro|u_alu|Add0~9_combout\ & ((\micro|u_banco|registros~60_combout\ & (\micro|u_alu|Add0~7\ & VCC)) # (!\micro|u_banco|registros~60_combout\ & (!\micro|u_alu|Add0~7\)))) # (!\micro|u_alu|Add0~9_combout\ & 
-- ((\micro|u_banco|registros~60_combout\ & (!\micro|u_alu|Add0~7\)) # (!\micro|u_banco|registros~60_combout\ & ((\micro|u_alu|Add0~7\) # (GND)))))
-- \micro|u_alu|Add0~11\ = CARRY((\micro|u_alu|Add0~9_combout\ & (!\micro|u_banco|registros~60_combout\ & !\micro|u_alu|Add0~7\)) # (!\micro|u_alu|Add0~9_combout\ & ((!\micro|u_alu|Add0~7\) # (!\micro|u_banco|registros~60_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \micro|u_alu|Add0~9_combout\,
	datab => \micro|u_banco|registros~60_combout\,
	datad => VCC,
	cin => \micro|u_alu|Add0~7\,
	combout => \micro|u_alu|Add0~10_combout\,
	cout => \micro|u_alu|Add0~11\);

-- Location: LCCOMB_X28_Y22_N12
\micro|u_alu|Add0~12\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|u_alu|Add0~12_combout\ = ((\micro|u_banco|registros~56_combout\ $ (\micro|u_alu|Add0~8_combout\ $ (!\micro|u_alu|Add0~11\)))) # (GND)
-- \micro|u_alu|Add0~13\ = CARRY((\micro|u_banco|registros~56_combout\ & ((\micro|u_alu|Add0~8_combout\) # (!\micro|u_alu|Add0~11\))) # (!\micro|u_banco|registros~56_combout\ & (\micro|u_alu|Add0~8_combout\ & !\micro|u_alu|Add0~11\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \micro|u_banco|registros~56_combout\,
	datab => \micro|u_alu|Add0~8_combout\,
	datad => VCC,
	cin => \micro|u_alu|Add0~11\,
	combout => \micro|u_alu|Add0~12_combout\,
	cout => \micro|u_alu|Add0~13\);

-- Location: LCCOMB_X28_Y22_N14
\micro|u_alu|Add0~16\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|u_alu|Add0~16_combout\ = (\micro|u_banco|registros~64_combout\ & ((\micro|u_alu|Add0~15_combout\ & (\micro|u_alu|Add0~13\ & VCC)) # (!\micro|u_alu|Add0~15_combout\ & (!\micro|u_alu|Add0~13\)))) # (!\micro|u_banco|registros~64_combout\ & 
-- ((\micro|u_alu|Add0~15_combout\ & (!\micro|u_alu|Add0~13\)) # (!\micro|u_alu|Add0~15_combout\ & ((\micro|u_alu|Add0~13\) # (GND)))))
-- \micro|u_alu|Add0~17\ = CARRY((\micro|u_banco|registros~64_combout\ & (!\micro|u_alu|Add0~15_combout\ & !\micro|u_alu|Add0~13\)) # (!\micro|u_banco|registros~64_combout\ & ((!\micro|u_alu|Add0~13\) # (!\micro|u_alu|Add0~15_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \micro|u_banco|registros~64_combout\,
	datab => \micro|u_alu|Add0~15_combout\,
	datad => VCC,
	cin => \micro|u_alu|Add0~13\,
	combout => \micro|u_alu|Add0~16_combout\,
	cout => \micro|u_alu|Add0~17\);

-- Location: LCCOMB_X23_Y24_N8
\micro|u_alu|Mux0~3\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|u_alu|Mux0~3_combout\ = (\micro|u_ir|instruccion_guardada\(13) & (!\micro|u_ir|instruccion_guardada\(15) & !\micro|u_ir|instruccion_guardada\(14))) # (!\micro|u_ir|instruccion_guardada\(13) & ((!\micro|u_ir|instruccion_guardada\(14)) # 
-- (!\micro|u_ir|instruccion_guardada\(15))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000010101011111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \micro|u_ir|instruccion_guardada\(13),
	datac => \micro|u_ir|instruccion_guardada\(15),
	datad => \micro|u_ir|instruccion_guardada\(14),
	combout => \micro|u_alu|Mux0~3_combout\);

-- Location: LCCOMB_X23_Y21_N12
\micro|u_alu|Mux3~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|u_alu|Mux3~0_combout\ = (\micro|u_alu|Mux0~3_combout\ & (((\micro|u_alu|Mux0~2_combout\) # (!\micro|u_alu|Add0~16_combout\)) # (!\micro|u_ir|instruccion_guardada\(14))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111011100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \micro|u_ir|instruccion_guardada\(14),
	datab => \micro|u_alu|Add0~16_combout\,
	datac => \micro|u_alu|Mux0~2_combout\,
	datad => \micro|u_alu|Mux0~3_combout\,
	combout => \micro|u_alu|Mux3~0_combout\);

-- Location: LCCOMB_X23_Y21_N22
\micro|u_alu|Mux3~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|u_alu|Mux3~1_combout\ = (\micro|u_banco|registros~66_combout\ & (!\micro|u_alu|Mux0~1_combout\ & ((\micro|u_alu|Mux0~2_combout\) # (\micro|u_alu|Mux3~0_combout\)))) # (!\micro|u_banco|registros~66_combout\ & (\micro|u_alu|Mux0~1_combout\ $ 
-- (\micro|u_alu|Mux0~2_combout\ $ (\micro|u_alu|Mux3~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110010101010010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \micro|u_alu|Mux0~1_combout\,
	datab => \micro|u_banco|registros~66_combout\,
	datac => \micro|u_alu|Mux0~2_combout\,
	datad => \micro|u_alu|Mux3~0_combout\,
	combout => \micro|u_alu|Mux3~1_combout\);

-- Location: LCCOMB_X23_Y21_N0
\micro|u_alu|Mux3~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|u_alu|Mux3~2_combout\ = (\micro|u_alu|Mux0~1_combout\ & (\micro|u_banco|registros~66_combout\ $ (\micro|u_alu|Mux0~2_combout\ $ (\micro|u_alu|Mux3~0_combout\)))) # (!\micro|u_alu|Mux0~1_combout\ & (((\micro|u_alu|Mux0~2_combout\ & 
-- \micro|u_alu|Mux3~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101001000101000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \micro|u_alu|Mux0~1_combout\,
	datab => \micro|u_banco|registros~66_combout\,
	datac => \micro|u_alu|Mux0~2_combout\,
	datad => \micro|u_alu|Mux3~0_combout\,
	combout => \micro|u_alu|Mux3~2_combout\);

-- Location: LCCOMB_X23_Y24_N26
\micro|u_alu|Mux0~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|u_alu|Mux0~0_combout\ = (!\micro|u_ir|instruccion_guardada\(13) & (\micro|u_ir|instruccion_guardada\(15) & (\micro|u_ir|instruccion_guardada\(12) & !\micro|u_ir|instruccion_guardada\(14))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \micro|u_ir|instruccion_guardada\(13),
	datab => \micro|u_ir|instruccion_guardada\(15),
	datac => \micro|u_ir|instruccion_guardada\(12),
	datad => \micro|u_ir|instruccion_guardada\(14),
	combout => \micro|u_alu|Mux0~0_combout\);

-- Location: LCCOMB_X23_Y21_N2
\micro|u_alu|Mux3~3\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|u_alu|Mux3~3_combout\ = (\micro|u_alu|Mux0~0_combout\ & (((!\micro|u_banco|registros~64_combout\)))) # (!\micro|u_alu|Mux0~0_combout\ & (\micro|u_alu|Mux3~1_combout\ $ (((\micro|u_banco|registros~64_combout\) # (!\micro|u_alu|Mux3~2_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111101011001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \micro|u_alu|Mux3~1_combout\,
	datab => \micro|u_alu|Mux3~2_combout\,
	datac => \micro|u_banco|registros~64_combout\,
	datad => \micro|u_alu|Mux0~0_combout\,
	combout => \micro|u_alu|Mux3~3_combout\);

-- Location: FF_X22_Y23_N1
\micro|u_ram|memoria_rtl_0_bypass[21]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \micro|u_banco|registros~64_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \micro|u_ram|memoria_rtl_0_bypass\(21));

-- Location: LCCOMB_X23_Y18_N2
\micro|u_banco|registros~50\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|u_banco|registros~50_combout\ = (\micro|u_control|banco_escribir~0_combout\ & (\micro|u_ir|instruccion_guardada\(10) & \micro|u_ir|instruccion_guardada\(11)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \micro|u_control|banco_escribir~0_combout\,
	datac => \micro|u_ir|instruccion_guardada\(10),
	datad => \micro|u_ir|instruccion_guardada\(11),
	combout => \micro|u_banco|registros~50_combout\);

-- Location: FF_X21_Y20_N17
\micro|u_banco|registros~40\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \micro|Mux2~1_combout\,
	ena => \micro|u_banco|registros~50_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \micro|u_banco|registros~40_q\);

-- Location: FF_X30_Y24_N21
\micro|u_banco|registros~24\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	asdata => \micro|Mux2~1_combout\,
	sload => VCC,
	ena => \micro|u_banco|registros~48_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \micro|u_banco|registros~24_q\);

-- Location: FF_X26_Y24_N25
\micro|u_banco|registros~16\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	asdata => \micro|Mux2~1_combout\,
	sload => VCC,
	ena => \micro|u_banco|registros~49_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \micro|u_banco|registros~16_q\);

-- Location: LCCOMB_X26_Y24_N24
\micro|u_banco|registros~69\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|u_banco|registros~69_combout\ = (\micro|u_ir|instruccion_guardada\(9) & ((\micro|u_banco|registros~32_q\) # ((\micro|u_ir|instruccion_guardada\(8))))) # (!\micro|u_ir|instruccion_guardada\(9) & (((\micro|u_banco|registros~16_q\ & 
-- !\micro|u_ir|instruccion_guardada\(8)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101011011000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \micro|u_ir|instruccion_guardada\(9),
	datab => \micro|u_banco|registros~32_q\,
	datac => \micro|u_banco|registros~16_q\,
	datad => \micro|u_ir|instruccion_guardada\(8),
	combout => \micro|u_banco|registros~69_combout\);

-- Location: LCCOMB_X30_Y24_N20
\micro|u_banco|registros~70\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|u_banco|registros~70_combout\ = (\micro|u_ir|instruccion_guardada\(8) & ((\micro|u_banco|registros~69_combout\ & (\micro|u_banco|registros~40_q\)) # (!\micro|u_banco|registros~69_combout\ & ((\micro|u_banco|registros~24_q\))))) # 
-- (!\micro|u_ir|instruccion_guardada\(8) & (((\micro|u_banco|registros~69_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101110110100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \micro|u_ir|instruccion_guardada\(8),
	datab => \micro|u_banco|registros~40_q\,
	datac => \micro|u_banco|registros~24_q\,
	datad => \micro|u_banco|registros~69_combout\,
	combout => \micro|u_banco|registros~70_combout\);

-- Location: LCCOMB_X28_Y22_N28
\micro|u_alu|Add0~18\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|u_alu|Add0~18_combout\ = \micro|u_ir|instruccion_guardada\(12) $ (\micro|u_banco|registros~70_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010110101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \micro|u_ir|instruccion_guardada\(12),
	datad => \micro|u_banco|registros~70_combout\,
	combout => \micro|u_alu|Add0~18_combout\);

-- Location: LCCOMB_X28_Y22_N16
\micro|u_alu|Add0~19\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|u_alu|Add0~19_combout\ = ((\micro|u_banco|registros~68_combout\ $ (\micro|u_alu|Add0~18_combout\ $ (!\micro|u_alu|Add0~17\)))) # (GND)
-- \micro|u_alu|Add0~20\ = CARRY((\micro|u_banco|registros~68_combout\ & ((\micro|u_alu|Add0~18_combout\) # (!\micro|u_alu|Add0~17\))) # (!\micro|u_banco|registros~68_combout\ & (\micro|u_alu|Add0~18_combout\ & !\micro|u_alu|Add0~17\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \micro|u_banco|registros~68_combout\,
	datab => \micro|u_alu|Add0~18_combout\,
	datad => VCC,
	cin => \micro|u_alu|Add0~17\,
	combout => \micro|u_alu|Add0~19_combout\,
	cout => \micro|u_alu|Add0~20\);

-- Location: LCCOMB_X23_Y21_N4
\micro|u_alu|Mux2~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|u_alu|Mux2~0_combout\ = (\micro|u_alu|Mux0~3_combout\ & (((\micro|u_alu|Mux0~2_combout\) # (!\micro|u_alu|Add0~19_combout\)) # (!\micro|u_ir|instruccion_guardada\(14))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \micro|u_ir|instruccion_guardada\(14),
	datab => \micro|u_alu|Mux0~2_combout\,
	datac => \micro|u_alu|Add0~19_combout\,
	datad => \micro|u_alu|Mux0~3_combout\,
	combout => \micro|u_alu|Mux2~0_combout\);

-- Location: LCCOMB_X23_Y21_N6
\micro|u_alu|Mux2~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|u_alu|Mux2~1_combout\ = (\micro|u_banco|registros~70_combout\ & (!\micro|u_alu|Mux0~1_combout\ & ((\micro|u_alu|Mux0~2_combout\) # (\micro|u_alu|Mux2~0_combout\)))) # (!\micro|u_banco|registros~70_combout\ & (\micro|u_alu|Mux0~1_combout\ $ 
-- (\micro|u_alu|Mux0~2_combout\ $ (\micro|u_alu|Mux2~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010010010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \micro|u_alu|Mux0~1_combout\,
	datab => \micro|u_alu|Mux0~2_combout\,
	datac => \micro|u_alu|Mux2~0_combout\,
	datad => \micro|u_banco|registros~70_combout\,
	combout => \micro|u_alu|Mux2~1_combout\);

-- Location: LCCOMB_X23_Y21_N8
\micro|u_alu|Mux2~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|u_alu|Mux2~2_combout\ = (\micro|u_alu|Mux0~1_combout\ & (\micro|u_alu|Mux0~2_combout\ $ (\micro|u_alu|Mux2~0_combout\ $ (\micro|u_banco|registros~70_combout\)))) # (!\micro|u_alu|Mux0~1_combout\ & (\micro|u_alu|Mux0~2_combout\ & 
-- (\micro|u_alu|Mux2~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001001101000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \micro|u_alu|Mux0~1_combout\,
	datab => \micro|u_alu|Mux0~2_combout\,
	datac => \micro|u_alu|Mux2~0_combout\,
	datad => \micro|u_banco|registros~70_combout\,
	combout => \micro|u_alu|Mux2~2_combout\);

-- Location: LCCOMB_X23_Y21_N18
\micro|u_alu|Mux2~3\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|u_alu|Mux2~3_combout\ = (\micro|u_alu|Mux0~0_combout\ & (((!\micro|u_banco|registros~68_combout\)))) # (!\micro|u_alu|Mux0~0_combout\ & (\micro|u_alu|Mux2~1_combout\ $ (((\micro|u_banco|registros~68_combout\) # (!\micro|u_alu|Mux2~2_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001000111101101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \micro|u_alu|Mux2~1_combout\,
	datab => \micro|u_alu|Mux0~0_combout\,
	datac => \micro|u_alu|Mux2~2_combout\,
	datad => \micro|u_banco|registros~68_combout\,
	combout => \micro|u_alu|Mux2~3_combout\);

-- Location: FF_X23_Y21_N21
\micro|u_ram|memoria_rtl_0_bypass[23]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \micro|u_banco|registros~74_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \micro|u_ram|memoria_rtl_0_bypass\(23));

-- Location: FF_X26_Y24_N19
\micro|u_banco|registros~18\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	asdata => \micro|Mux0~1_combout\,
	sload => VCC,
	ena => \micro|u_banco|registros~49_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \micro|u_banco|registros~18_q\);

-- Location: LCCOMB_X26_Y24_N18
\micro|u_banco|registros~75\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|u_banco|registros~75_combout\ = (\micro|u_ir|instruccion_guardada\(8) & (((\micro|u_ir|instruccion_guardada\(9))))) # (!\micro|u_ir|instruccion_guardada\(8) & ((\micro|u_ir|instruccion_guardada\(9) & (\micro|u_banco|registros~34_q\)) # 
-- (!\micro|u_ir|instruccion_guardada\(9) & ((\micro|u_banco|registros~18_q\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111001010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \micro|u_ir|instruccion_guardada\(8),
	datab => \micro|u_banco|registros~34_q\,
	datac => \micro|u_banco|registros~18_q\,
	datad => \micro|u_ir|instruccion_guardada\(9),
	combout => \micro|u_banco|registros~75_combout\);

-- Location: FF_X30_Y24_N25
\micro|u_banco|registros~26\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	asdata => \micro|Mux0~1_combout\,
	sload => VCC,
	ena => \micro|u_banco|registros~48_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \micro|u_banco|registros~26_q\);

-- Location: FF_X26_Y24_N29
\micro|u_banco|registros~42\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \micro|Mux0~1_combout\,
	ena => \micro|u_banco|registros~50_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \micro|u_banco|registros~42_q\);

-- Location: LCCOMB_X30_Y24_N24
\micro|u_banco|registros~76\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|u_banco|registros~76_combout\ = (\micro|u_ir|instruccion_guardada\(8) & ((\micro|u_banco|registros~75_combout\ & ((\micro|u_banco|registros~42_q\))) # (!\micro|u_banco|registros~75_combout\ & (\micro|u_banco|registros~26_q\)))) # 
-- (!\micro|u_ir|instruccion_guardada\(8) & (\micro|u_banco|registros~75_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110110001100100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \micro|u_ir|instruccion_guardada\(8),
	datab => \micro|u_banco|registros~75_combout\,
	datac => \micro|u_banco|registros~26_q\,
	datad => \micro|u_banco|registros~42_q\,
	combout => \micro|u_banco|registros~76_combout\);

-- Location: LCCOMB_X30_Y24_N22
\micro|u_alu|Mux0~5\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|u_alu|Mux0~5_combout\ = (\micro|u_alu|Mux0~2_combout\ & (\micro|u_banco|registros~78_combout\ $ ((\micro|u_banco|registros~76_combout\)))) # (!\micro|u_alu|Mux0~2_combout\ & (((\micro|u_ir|instruccion_guardada\(14)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110111101100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \micro|u_banco|registros~78_combout\,
	datab => \micro|u_banco|registros~76_combout\,
	datac => \micro|u_alu|Mux0~2_combout\,
	datad => \micro|u_ir|instruccion_guardada\(14),
	combout => \micro|u_alu|Mux0~5_combout\);

-- Location: LCCOMB_X30_Y24_N28
\micro|u_alu|Add0~24\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|u_alu|Add0~24_combout\ = \micro|u_ir|instruccion_guardada\(12) $ (\micro|u_banco|registros~76_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \micro|u_ir|instruccion_guardada\(12),
	datad => \micro|u_banco|registros~76_combout\,
	combout => \micro|u_alu|Add0~24_combout\);

-- Location: FF_X23_Y18_N15
\micro|u_banco|registros~17\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	asdata => \micro|Mux1~1_combout\,
	sload => VCC,
	ena => \micro|u_banco|registros~49_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \micro|u_banco|registros~17_q\);

-- Location: FF_X23_Y18_N13
\micro|u_banco|registros~25\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	asdata => \micro|Mux1~1_combout\,
	sload => VCC,
	ena => \micro|u_banco|registros~48_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \micro|u_banco|registros~25_q\);

-- Location: LCCOMB_X23_Y18_N14
\micro|u_banco|registros~71\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|u_banco|registros~71_combout\ = (\micro|u_ir|instruccion_guardada\(9) & (\micro|u_ir|instruccion_guardada\(8))) # (!\micro|u_ir|instruccion_guardada\(9) & ((\micro|u_ir|instruccion_guardada\(8) & ((\micro|u_banco|registros~25_q\))) # 
-- (!\micro|u_ir|instruccion_guardada\(8) & (\micro|u_banco|registros~17_q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101110010011000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \micro|u_ir|instruccion_guardada\(9),
	datab => \micro|u_ir|instruccion_guardada\(8),
	datac => \micro|u_banco|registros~17_q\,
	datad => \micro|u_banco|registros~25_q\,
	combout => \micro|u_banco|registros~71_combout\);

-- Location: FF_X21_Y20_N19
\micro|u_banco|registros~33\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	asdata => \micro|Mux1~1_combout\,
	sload => VCC,
	ena => \micro|u_banco|registros~47_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \micro|u_banco|registros~33_q\);

-- Location: LCCOMB_X21_Y20_N18
\micro|u_banco|registros~72\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|u_banco|registros~72_combout\ = (\micro|u_banco|registros~71_combout\ & (((\micro|u_banco|registros~41_q\)) # (!\micro|u_ir|instruccion_guardada\(9)))) # (!\micro|u_banco|registros~71_combout\ & (\micro|u_ir|instruccion_guardada\(9) & 
-- (\micro|u_banco|registros~33_q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110101001100010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \micro|u_banco|registros~71_combout\,
	datab => \micro|u_ir|instruccion_guardada\(9),
	datac => \micro|u_banco|registros~33_q\,
	datad => \micro|u_banco|registros~41_q\,
	combout => \micro|u_banco|registros~72_combout\);

-- Location: LCCOMB_X28_Y22_N22
\micro|u_alu|Add0~21\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|u_alu|Add0~21_combout\ = \micro|u_ir|instruccion_guardada\(12) $ (\micro|u_banco|registros~72_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010110101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \micro|u_ir|instruccion_guardada\(12),
	datad => \micro|u_banco|registros~72_combout\,
	combout => \micro|u_alu|Add0~21_combout\);

-- Location: LCCOMB_X28_Y22_N18
\micro|u_alu|Add0~22\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|u_alu|Add0~22_combout\ = (\micro|u_alu|Add0~21_combout\ & ((\micro|u_banco|registros~74_combout\ & (\micro|u_alu|Add0~20\ & VCC)) # (!\micro|u_banco|registros~74_combout\ & (!\micro|u_alu|Add0~20\)))) # (!\micro|u_alu|Add0~21_combout\ & 
-- ((\micro|u_banco|registros~74_combout\ & (!\micro|u_alu|Add0~20\)) # (!\micro|u_banco|registros~74_combout\ & ((\micro|u_alu|Add0~20\) # (GND)))))
-- \micro|u_alu|Add0~23\ = CARRY((\micro|u_alu|Add0~21_combout\ & (!\micro|u_banco|registros~74_combout\ & !\micro|u_alu|Add0~20\)) # (!\micro|u_alu|Add0~21_combout\ & ((!\micro|u_alu|Add0~20\) # (!\micro|u_banco|registros~74_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \micro|u_alu|Add0~21_combout\,
	datab => \micro|u_banco|registros~74_combout\,
	datad => VCC,
	cin => \micro|u_alu|Add0~20\,
	combout => \micro|u_alu|Add0~22_combout\,
	cout => \micro|u_alu|Add0~23\);

-- Location: LCCOMB_X28_Y22_N20
\micro|u_alu|Add0~25\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|u_alu|Add0~25_combout\ = \micro|u_banco|registros~78_combout\ $ (\micro|u_alu|Add0~23\ $ (!\micro|u_alu|Add0~24_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110011000011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \micro|u_banco|registros~78_combout\,
	datad => \micro|u_alu|Add0~24_combout\,
	cin => \micro|u_alu|Add0~23\,
	combout => \micro|u_alu|Add0~25_combout\);

-- Location: LCCOMB_X30_Y24_N0
\micro|u_alu|Mux0~6\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|u_alu|Mux0~6_combout\ = (\micro|u_alu|Mux0~3_combout\ & (\micro|u_alu|Mux0~5_combout\ & ((\micro|u_alu|Mux0~2_combout\) # (\micro|u_alu|Add0~25_combout\)))) # (!\micro|u_alu|Mux0~3_combout\ & (!\micro|u_alu|Mux0~2_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011000110010001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \micro|u_alu|Mux0~3_combout\,
	datab => \micro|u_alu|Mux0~2_combout\,
	datac => \micro|u_alu|Mux0~5_combout\,
	datad => \micro|u_alu|Add0~25_combout\,
	combout => \micro|u_alu|Mux0~6_combout\);

-- Location: LCCOMB_X30_Y24_N10
\micro|u_alu|Mux0~7\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|u_alu|Mux0~7_combout\ = (\micro|u_alu|Mux0~6_combout\ & (((\micro|u_banco|registros~78_combout\ & \micro|u_banco|registros~76_combout\)) # (!\micro|u_alu|Mux0~1_combout\))) # (!\micro|u_alu|Mux0~6_combout\ & (\micro|u_alu|Mux0~1_combout\ & 
-- ((\micro|u_banco|registros~78_combout\) # (\micro|u_banco|registros~76_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000111011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \micro|u_banco|registros~78_combout\,
	datab => \micro|u_banco|registros~76_combout\,
	datac => \micro|u_alu|Mux0~6_combout\,
	datad => \micro|u_alu|Mux0~1_combout\,
	combout => \micro|u_alu|Mux0~7_combout\);

-- Location: LCCOMB_X30_Y24_N12
\micro|u_alu|Mux0~8\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|u_alu|Mux0~8_combout\ = (\micro|u_alu|Mux0~0_combout\ & (!\micro|u_banco|registros~78_combout\)) # (!\micro|u_alu|Mux0~0_combout\ & ((\micro|u_alu|Mux0~7_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111011101000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \micro|u_banco|registros~78_combout\,
	datab => \micro|u_alu|Mux0~0_combout\,
	datad => \micro|u_alu|Mux0~7_combout\,
	combout => \micro|u_alu|Mux0~8_combout\);

-- Location: M9K_X25_Y20_N0
\micro|u_ram|memoria_rtl_0|auto_generated|ram_block1a0\ : cycloneiii_ram_block
-- pragma translate_off
GENERIC MAP (
	data_interleave_offset_in_bits => 1,
	data_interleave_width_in_bits => 1,
	logical_ram_name => "top_level:micro|ram_datos:u_ram|altsyncram:memoria_rtl_0|altsyncram_jrg1:auto_generated|ALTSYNCRAM",
	mixed_port_feed_through_mode => "old",
	operation_mode => "dual_port",
	port_a_address_clear => "none",
	port_a_address_width => 8,
	port_a_byte_enable_clock => "none",
	port_a_data_out_clear => "none",
	port_a_data_out_clock => "none",
	port_a_data_width => 36,
	port_a_first_address => 0,
	port_a_first_bit_number => 0,
	port_a_last_address => 255,
	port_a_logical_ram_depth => 240,
	port_a_logical_ram_width => 8,
	port_a_read_during_write_mode => "new_data_with_nbe_read",
	port_b_address_clear => "none",
	port_b_address_clock => "clock0",
	port_b_address_width => 8,
	port_b_data_out_clear => "none",
	port_b_data_out_clock => "none",
	port_b_data_width => 36,
	port_b_first_address => 0,
	port_b_first_bit_number => 0,
	port_b_last_address => 255,
	port_b_logical_ram_depth => 240,
	port_b_logical_ram_width => 8,
	port_b_read_during_write_mode => "new_data_with_nbe_read",
	port_b_read_enable_clock => "clock0",
	ram_block_type => "M9K")
-- pragma translate_on
PORT MAP (
	portawe => \micro|u_ram|memoria~24_combout\,
	portbre => VCC,
	clk0 => \clk~inputclkctrl_outclk\,
	portadatain => \micro|u_ram|memoria_rtl_0|auto_generated|ram_block1a0_PORTADATAIN_bus\,
	portaaddr => \micro|u_ram|memoria_rtl_0|auto_generated|ram_block1a0_PORTAADDR_bus\,
	portbaddr => \micro|u_ram|memoria_rtl_0|auto_generated|ram_block1a0_PORTBADDR_bus\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	portbdataout => \micro|u_ram|memoria_rtl_0|auto_generated|ram_block1a0_PORTBDATAOUT_bus\);

-- Location: FF_X30_Y24_N27
\micro|u_ram|memoria_rtl_0_bypass[24]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \micro|u_banco|registros~78_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \micro|u_ram|memoria_rtl_0_bypass\(24));

-- Location: LCCOMB_X30_Y23_N8
\micro|u_ram|memoria~31\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|u_ram|memoria~31_combout\ = (\micro|u_ram|memoria~22_combout\ & ((\micro|u_ram|memoria_rtl_0_bypass\(24)))) # (!\micro|u_ram|memoria~22_combout\ & (\micro|u_ram|memoria_rtl_0|auto_generated|ram_block1a7\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111000100010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \micro|u_ram|memoria_rtl_0|auto_generated|ram_block1a7\,
	datab => \micro|u_ram|memoria~22_combout\,
	datad => \micro|u_ram|memoria_rtl_0_bypass\(24),
	combout => \micro|u_ram|memoria~31_combout\);

-- Location: LCCOMB_X22_Y23_N4
\micro|u_ram|dato_salida[0]~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|u_ram|dato_salida[0]~0_combout\ = (inicio(7) & (\micro|u_control|estado_actual.LOAD_DIR~q\ & (!\micro|u_interfaz|Mux0~0_combout\ & !\micro|u_control|estado_actual.EXEC_STORE~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => inicio(7),
	datab => \micro|u_control|estado_actual.LOAD_DIR~q\,
	datac => \micro|u_interfaz|Mux0~0_combout\,
	datad => \micro|u_control|estado_actual.EXEC_STORE~q\,
	combout => \micro|u_ram|dato_salida[0]~0_combout\);

-- Location: FF_X30_Y23_N9
\micro|u_ram|dato_salida[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \micro|u_ram|memoria~31_combout\,
	ena => \micro|u_ram|dato_salida[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \micro|u_ram|dato_salida\(7));

-- Location: LCCOMB_X30_Y23_N16
\micro|Mux0~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|Mux0~0_combout\ = (\micro|u_control|sel_dato_banco[1]~0_combout\ & (\micro|u_ram|dato_salida\(7) & ((!\micro|u_interfaz|Mux0~0_combout\)))) # (!\micro|u_control|sel_dato_banco[1]~0_combout\ & (((\micro|u_ir|instruccion_guardada\(7)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101000011011000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \micro|u_control|sel_dato_banco[1]~0_combout\,
	datab => \micro|u_ram|dato_salida\(7),
	datac => \micro|u_ir|instruccion_guardada\(7),
	datad => \micro|u_interfaz|Mux0~0_combout\,
	combout => \micro|Mux0~0_combout\);

-- Location: LCCOMB_X26_Y24_N28
\micro|Mux0~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|Mux0~1_combout\ = (\micro|u_control|sel_dato_banco[0]~1_combout\ & (!\micro|u_control|sel_dato_banco[1]~0_combout\ & (\micro|u_alu|Mux0~8_combout\))) # (!\micro|u_control|sel_dato_banco[0]~1_combout\ & (((\micro|Mux0~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111010100100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \micro|u_control|sel_dato_banco[0]~1_combout\,
	datab => \micro|u_control|sel_dato_banco[1]~0_combout\,
	datac => \micro|u_alu|Mux0~8_combout\,
	datad => \micro|Mux0~0_combout\,
	combout => \micro|Mux0~1_combout\);

-- Location: FF_X26_Y22_N13
\micro|u_banco|registros~34\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	asdata => \micro|Mux0~1_combout\,
	sload => VCC,
	ena => \micro|u_banco|registros~47_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \micro|u_banco|registros~34_q\);

-- Location: LCCOMB_X26_Y22_N12
\micro|u_banco|registros~77\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|u_banco|registros~77_combout\ = (\micro|u_ir|instruccion_guardada\(10) & (\micro|u_ir|instruccion_guardada\(11))) # (!\micro|u_ir|instruccion_guardada\(10) & ((\micro|u_ir|instruccion_guardada\(11) & (\micro|u_banco|registros~34_q\)) # 
-- (!\micro|u_ir|instruccion_guardada\(11) & ((\micro|u_banco|registros~18_q\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101100111001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \micro|u_ir|instruccion_guardada\(10),
	datab => \micro|u_ir|instruccion_guardada\(11),
	datac => \micro|u_banco|registros~34_q\,
	datad => \micro|u_banco|registros~18_q\,
	combout => \micro|u_banco|registros~77_combout\);

-- Location: LCCOMB_X30_Y24_N26
\micro|u_banco|registros~78\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|u_banco|registros~78_combout\ = (\micro|u_banco|registros~77_combout\ & ((\micro|u_banco|registros~42_q\) # ((!\micro|u_ir|instruccion_guardada\(10))))) # (!\micro|u_banco|registros~77_combout\ & (((\micro|u_banco|registros~26_q\ & 
-- \micro|u_ir|instruccion_guardada\(10)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101100010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \micro|u_banco|registros~77_combout\,
	datab => \micro|u_banco|registros~42_q\,
	datac => \micro|u_banco|registros~26_q\,
	datad => \micro|u_ir|instruccion_guardada\(10),
	combout => \micro|u_banco|registros~78_combout\);

-- Location: LCCOMB_X22_Y23_N14
\micro|u_ram|memoria~30\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|u_ram|memoria~30_combout\ = (\micro|u_ram|memoria~22_combout\ & (\micro|u_ram|memoria_rtl_0_bypass\(23))) # (!\micro|u_ram|memoria~22_combout\ & ((\micro|u_ram|memoria_rtl_0|auto_generated|ram_block1a6\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010110010101100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \micro|u_ram|memoria_rtl_0_bypass\(23),
	datab => \micro|u_ram|memoria_rtl_0|auto_generated|ram_block1a6\,
	datac => \micro|u_ram|memoria~22_combout\,
	combout => \micro|u_ram|memoria~30_combout\);

-- Location: FF_X22_Y23_N15
\micro|u_ram|dato_salida[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \micro|u_ram|memoria~30_combout\,
	ena => \micro|u_ram|dato_salida[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \micro|u_ram|dato_salida\(6));

-- Location: LCCOMB_X21_Y20_N4
\micro|Mux1~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|Mux1~0_combout\ = (\micro|u_control|sel_dato_banco[1]~0_combout\ & (!\micro|u_interfaz|Mux0~0_combout\ & (\micro|u_ram|dato_salida\(6)))) # (!\micro|u_control|sel_dato_banco[1]~0_combout\ & (((\micro|u_ir|instruccion_guardada\(6)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111010100100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \micro|u_control|sel_dato_banco[1]~0_combout\,
	datab => \micro|u_interfaz|Mux0~0_combout\,
	datac => \micro|u_ram|dato_salida\(6),
	datad => \micro|u_ir|instruccion_guardada\(6),
	combout => \micro|Mux1~0_combout\);

-- Location: LCCOMB_X23_Y21_N30
\micro|u_alu|Mux1~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|u_alu|Mux1~0_combout\ = (\micro|u_alu|Mux0~2_combout\ & ((\micro|u_banco|registros~74_combout\ $ (\micro|u_banco|registros~72_combout\)))) # (!\micro|u_alu|Mux0~2_combout\ & (\micro|u_ir|instruccion_guardada\(14)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011101011001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \micro|u_ir|instruccion_guardada\(14),
	datab => \micro|u_banco|registros~74_combout\,
	datac => \micro|u_alu|Mux0~2_combout\,
	datad => \micro|u_banco|registros~72_combout\,
	combout => \micro|u_alu|Mux1~0_combout\);

-- Location: LCCOMB_X23_Y21_N16
\micro|u_alu|Mux1~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|u_alu|Mux1~1_combout\ = (\micro|u_alu|Mux0~3_combout\ & (\micro|u_alu|Mux1~0_combout\ & ((\micro|u_alu|Add0~22_combout\) # (\micro|u_alu|Mux0~2_combout\)))) # (!\micro|u_alu|Mux0~3_combout\ & (((!\micro|u_alu|Mux0~2_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110000000110011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \micro|u_alu|Add0~22_combout\,
	datab => \micro|u_alu|Mux0~2_combout\,
	datac => \micro|u_alu|Mux1~0_combout\,
	datad => \micro|u_alu|Mux0~3_combout\,
	combout => \micro|u_alu|Mux1~1_combout\);

-- Location: LCCOMB_X23_Y21_N10
\micro|u_alu|Mux1~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|u_alu|Mux1~2_combout\ = (\micro|u_alu|Mux1~1_combout\ & (((\micro|u_banco|registros~74_combout\ & \micro|u_banco|registros~72_combout\)) # (!\micro|u_alu|Mux0~1_combout\))) # (!\micro|u_alu|Mux1~1_combout\ & (\micro|u_alu|Mux0~1_combout\ & 
-- ((\micro|u_banco|registros~74_combout\) # (\micro|u_banco|registros~72_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011110000101100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \micro|u_banco|registros~74_combout\,
	datab => \micro|u_alu|Mux1~1_combout\,
	datac => \micro|u_alu|Mux0~1_combout\,
	datad => \micro|u_banco|registros~72_combout\,
	combout => \micro|u_alu|Mux1~2_combout\);

-- Location: LCCOMB_X23_Y21_N28
\micro|u_alu|Mux1~3\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|u_alu|Mux1~3_combout\ = (\micro|u_alu|Mux0~0_combout\ & ((!\micro|u_banco|registros~74_combout\))) # (!\micro|u_alu|Mux0~0_combout\ & (\micro|u_alu|Mux1~2_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001110101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \micro|u_alu|Mux1~2_combout\,
	datab => \micro|u_banco|registros~74_combout\,
	datad => \micro|u_alu|Mux0~0_combout\,
	combout => \micro|u_alu|Mux1~3_combout\);

-- Location: LCCOMB_X21_Y20_N20
\micro|Mux1~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|Mux1~1_combout\ = (\micro|u_control|sel_dato_banco[0]~1_combout\ & (!\micro|u_control|sel_dato_banco[1]~0_combout\ & ((\micro|u_alu|Mux1~3_combout\)))) # (!\micro|u_control|sel_dato_banco[0]~1_combout\ & (((\micro|Mux1~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101000011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \micro|u_control|sel_dato_banco[1]~0_combout\,
	datab => \micro|Mux1~0_combout\,
	datac => \micro|u_alu|Mux1~3_combout\,
	datad => \micro|u_control|sel_dato_banco[0]~1_combout\,
	combout => \micro|Mux1~1_combout\);

-- Location: FF_X21_Y20_N21
\micro|u_banco|registros~41\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \micro|Mux1~1_combout\,
	ena => \micro|u_banco|registros~50_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \micro|u_banco|registros~41_q\);

-- Location: LCCOMB_X23_Y18_N12
\micro|u_banco|registros~73\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|u_banco|registros~73_combout\ = (\micro|u_ir|instruccion_guardada\(10) & (((\micro|u_banco|registros~25_q\) # (\micro|u_ir|instruccion_guardada\(11))))) # (!\micro|u_ir|instruccion_guardada\(10) & (\micro|u_banco|registros~17_q\ & 
-- ((!\micro|u_ir|instruccion_guardada\(11)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101011100100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \micro|u_ir|instruccion_guardada\(10),
	datab => \micro|u_banco|registros~17_q\,
	datac => \micro|u_banco|registros~25_q\,
	datad => \micro|u_ir|instruccion_guardada\(11),
	combout => \micro|u_banco|registros~73_combout\);

-- Location: LCCOMB_X23_Y21_N20
\micro|u_banco|registros~74\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|u_banco|registros~74_combout\ = (\micro|u_banco|registros~73_combout\ & ((\micro|u_banco|registros~41_q\) # ((!\micro|u_ir|instruccion_guardada\(11))))) # (!\micro|u_banco|registros~73_combout\ & (((\micro|u_banco|registros~33_q\ & 
-- \micro|u_ir|instruccion_guardada\(11)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011100011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \micro|u_banco|registros~41_q\,
	datab => \micro|u_banco|registros~73_combout\,
	datac => \micro|u_banco|registros~33_q\,
	datad => \micro|u_ir|instruccion_guardada\(11),
	combout => \micro|u_banco|registros~74_combout\);

-- Location: FF_X30_Y24_N31
\micro|u_ram|memoria_rtl_0_bypass[22]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \micro|u_banco|registros~68_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \micro|u_ram|memoria_rtl_0_bypass\(22));

-- Location: LCCOMB_X30_Y23_N0
\micro|u_ram|memoria~29\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|u_ram|memoria~29_combout\ = (\micro|u_ram|memoria~22_combout\ & ((\micro|u_ram|memoria_rtl_0_bypass\(22)))) # (!\micro|u_ram|memoria~22_combout\ & (\micro|u_ram|memoria_rtl_0|auto_generated|ram_block1a5\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \micro|u_ram|memoria_rtl_0|auto_generated|ram_block1a5\,
	datac => \micro|u_ram|memoria_rtl_0_bypass\(22),
	datad => \micro|u_ram|memoria~22_combout\,
	combout => \micro|u_ram|memoria~29_combout\);

-- Location: FF_X30_Y23_N1
\micro|u_ram|dato_salida[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \micro|u_ram|memoria~29_combout\,
	ena => \micro|u_ram|dato_salida[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \micro|u_ram|dato_salida\(5));

-- Location: LCCOMB_X30_Y23_N10
\micro|Mux2~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|Mux2~0_combout\ = (\micro|u_control|sel_dato_banco[1]~0_combout\ & (\micro|u_ram|dato_salida\(5) & ((!\micro|u_interfaz|Mux0~0_combout\)))) # (!\micro|u_control|sel_dato_banco[1]~0_combout\ & (((\micro|u_ir|instruccion_guardada\(5)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101000011011000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \micro|u_control|sel_dato_banco[1]~0_combout\,
	datab => \micro|u_ram|dato_salida\(5),
	datac => \micro|u_ir|instruccion_guardada\(5),
	datad => \micro|u_interfaz|Mux0~0_combout\,
	combout => \micro|Mux2~0_combout\);

-- Location: LCCOMB_X21_Y20_N16
\micro|Mux2~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|Mux2~1_combout\ = (\micro|u_control|sel_dato_banco[0]~1_combout\ & (\micro|u_alu|Mux2~3_combout\ & ((!\micro|u_control|sel_dato_banco[1]~0_combout\)))) # (!\micro|u_control|sel_dato_banco[0]~1_combout\ & (((\micro|Mux2~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011000010111000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \micro|u_alu|Mux2~3_combout\,
	datab => \micro|u_control|sel_dato_banco[0]~1_combout\,
	datac => \micro|Mux2~0_combout\,
	datad => \micro|u_control|sel_dato_banco[1]~0_combout\,
	combout => \micro|Mux2~1_combout\);

-- Location: FF_X26_Y22_N19
\micro|u_banco|registros~32\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	asdata => \micro|Mux2~1_combout\,
	sload => VCC,
	ena => \micro|u_banco|registros~47_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \micro|u_banco|registros~32_q\);

-- Location: LCCOMB_X26_Y22_N18
\micro|u_banco|registros~67\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|u_banco|registros~67_combout\ = (\micro|u_ir|instruccion_guardada\(10) & (\micro|u_ir|instruccion_guardada\(11))) # (!\micro|u_ir|instruccion_guardada\(10) & ((\micro|u_ir|instruccion_guardada\(11) & (\micro|u_banco|registros~32_q\)) # 
-- (!\micro|u_ir|instruccion_guardada\(11) & ((\micro|u_banco|registros~16_q\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101100111001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \micro|u_ir|instruccion_guardada\(10),
	datab => \micro|u_ir|instruccion_guardada\(11),
	datac => \micro|u_banco|registros~32_q\,
	datad => \micro|u_banco|registros~16_q\,
	combout => \micro|u_banco|registros~67_combout\);

-- Location: LCCOMB_X30_Y24_N30
\micro|u_banco|registros~68\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|u_banco|registros~68_combout\ = (\micro|u_banco|registros~67_combout\ & (((\micro|u_banco|registros~40_q\) # (!\micro|u_ir|instruccion_guardada\(10))))) # (!\micro|u_banco|registros~67_combout\ & (\micro|u_banco|registros~24_q\ & 
-- (\micro|u_ir|instruccion_guardada\(10))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110101001001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \micro|u_banco|registros~67_combout\,
	datab => \micro|u_banco|registros~24_q\,
	datac => \micro|u_ir|instruccion_guardada\(10),
	datad => \micro|u_banco|registros~40_q\,
	combout => \micro|u_banco|registros~68_combout\);

-- Location: LCCOMB_X22_Y23_N6
\micro|u_ram|memoria~28\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|u_ram|memoria~28_combout\ = (\micro|u_ram|memoria~22_combout\ & (\micro|u_ram|memoria_rtl_0_bypass\(21))) # (!\micro|u_ram|memoria~22_combout\ & ((\micro|u_ram|memoria_rtl_0|auto_generated|ram_block1a4\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100111111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \micro|u_ram|memoria_rtl_0_bypass\(21),
	datac => \micro|u_ram|memoria~22_combout\,
	datad => \micro|u_ram|memoria_rtl_0|auto_generated|ram_block1a4\,
	combout => \micro|u_ram|memoria~28_combout\);

-- Location: FF_X22_Y23_N7
\micro|u_ram|dato_salida[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \micro|u_ram|memoria~28_combout\,
	ena => \micro|u_ram|dato_salida[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \micro|u_ram|dato_salida\(4));

-- Location: LCCOMB_X30_Y23_N4
\micro|Mux3~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|Mux3~0_combout\ = (\micro|u_control|sel_dato_banco[1]~0_combout\ & (\micro|u_ram|dato_salida\(4) & ((!\micro|u_interfaz|Mux0~0_combout\)))) # (!\micro|u_control|sel_dato_banco[1]~0_combout\ & (((\micro|u_ir|instruccion_guardada\(4)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101000011011000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \micro|u_control|sel_dato_banco[1]~0_combout\,
	datab => \micro|u_ram|dato_salida\(4),
	datac => \micro|u_ir|instruccion_guardada\(4),
	datad => \micro|u_interfaz|Mux0~0_combout\,
	combout => \micro|Mux3~0_combout\);

-- Location: LCCOMB_X21_Y20_N14
\micro|Mux3~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|Mux3~1_combout\ = (\micro|u_control|sel_dato_banco[0]~1_combout\ & (!\micro|u_control|sel_dato_banco[1]~0_combout\ & (\micro|u_alu|Mux3~3_combout\))) # (!\micro|u_control|sel_dato_banco[0]~1_combout\ & (((\micro|Mux3~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111001101000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \micro|u_control|sel_dato_banco[1]~0_combout\,
	datab => \micro|u_control|sel_dato_banco[0]~1_combout\,
	datac => \micro|u_alu|Mux3~3_combout\,
	datad => \micro|Mux3~0_combout\,
	combout => \micro|Mux3~1_combout\);

-- Location: FF_X21_Y20_N15
\micro|u_banco|registros~39\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \micro|Mux3~1_combout\,
	ena => \micro|u_banco|registros~50_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \micro|u_banco|registros~39_q\);

-- Location: LCCOMB_X23_Y18_N8
\micro|u_banco|registros~63\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|u_banco|registros~63_combout\ = (\micro|u_ir|instruccion_guardada\(10) & (((\micro|u_banco|registros~23_q\) # (\micro|u_ir|instruccion_guardada\(11))))) # (!\micro|u_ir|instruccion_guardada\(10) & (\micro|u_banco|registros~15_q\ & 
-- ((!\micro|u_ir|instruccion_guardada\(11)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110011100010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \micro|u_banco|registros~15_q\,
	datab => \micro|u_ir|instruccion_guardada\(10),
	datac => \micro|u_banco|registros~23_q\,
	datad => \micro|u_ir|instruccion_guardada\(11),
	combout => \micro|u_banco|registros~63_combout\);

-- Location: LCCOMB_X22_Y23_N0
\micro|u_banco|registros~64\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|u_banco|registros~64_combout\ = (\micro|u_banco|registros~63_combout\ & ((\micro|u_banco|registros~39_q\) # ((!\micro|u_ir|instruccion_guardada\(11))))) # (!\micro|u_banco|registros~63_combout\ & (((\micro|u_banco|registros~31_q\ & 
-- \micro|u_ir|instruccion_guardada\(11)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011100011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \micro|u_banco|registros~39_q\,
	datab => \micro|u_banco|registros~63_combout\,
	datac => \micro|u_banco|registros~31_q\,
	datad => \micro|u_ir|instruccion_guardada\(11),
	combout => \micro|u_banco|registros~64_combout\);

-- Location: FF_X30_Y24_N19
\micro|u_ram|memoria_rtl_0_bypass[20]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \micro|u_banco|registros~56_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \micro|u_ram|memoria_rtl_0_bypass\(20));

-- Location: LCCOMB_X22_Y23_N26
\micro|u_ram|memoria~26\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|u_ram|memoria~26_combout\ = (\micro|u_ram|memoria~22_combout\ & ((\micro|u_ram|memoria_rtl_0_bypass\(20)))) # (!\micro|u_ram|memoria~22_combout\ & (\micro|u_ram|memoria_rtl_0|auto_generated|ram_block1a3\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101000001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \micro|u_ram|memoria_rtl_0|auto_generated|ram_block1a3\,
	datac => \micro|u_ram|memoria~22_combout\,
	datad => \micro|u_ram|memoria_rtl_0_bypass\(20),
	combout => \micro|u_ram|memoria~26_combout\);

-- Location: FF_X22_Y23_N27
\micro|u_ram|dato_salida[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \micro|u_ram|memoria~26_combout\,
	ena => \micro|u_ram|dato_salida[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \micro|u_ram|dato_salida\(3));

-- Location: LCCOMB_X21_Y20_N8
\micro|Mux4~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|Mux4~0_combout\ = (\micro|u_control|sel_dato_banco[1]~0_combout\ & (\micro|u_ram|dato_salida\(3) & (!\micro|u_interfaz|Mux0~0_combout\))) # (!\micro|u_control|sel_dato_banco[1]~0_combout\ & (((\micro|u_ir|instruccion_guardada\(3)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101110100001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \micro|u_control|sel_dato_banco[1]~0_combout\,
	datab => \micro|u_ram|dato_salida\(3),
	datac => \micro|u_interfaz|Mux0~0_combout\,
	datad => \micro|u_ir|instruccion_guardada\(3),
	combout => \micro|Mux4~0_combout\);

-- Location: LCCOMB_X21_Y24_N16
\micro|u_alu|resultado_alu~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|u_alu|resultado_alu~0_combout\ = \micro|u_banco|registros~58_combout\ $ (\micro|u_banco|registros~56_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001111001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \micro|u_banco|registros~58_combout\,
	datad => \micro|u_banco|registros~56_combout\,
	combout => \micro|u_alu|resultado_alu~0_combout\);

-- Location: LCCOMB_X21_Y24_N10
\micro|u_alu|Add0~14\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|u_alu|Add0~14_combout\ = (\micro|u_ir|instruccion_guardada\(14) & \micro|u_alu|Add0~12_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \micro|u_ir|instruccion_guardada\(14),
	datad => \micro|u_alu|Add0~12_combout\,
	combout => \micro|u_alu|Add0~14_combout\);

-- Location: LCCOMB_X21_Y24_N4
\micro|u_alu|Mux4~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|u_alu|Mux4~0_combout\ = (\micro|u_alu|Mux0~2_combout\ & (\micro|u_alu|resultado_alu~0_combout\ & ((\micro|u_alu|Mux0~3_combout\)))) # (!\micro|u_alu|Mux0~2_combout\ & (((\micro|u_alu|Add0~14_combout\) # (!\micro|u_alu|Mux0~3_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101100001010101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \micro|u_alu|Mux0~2_combout\,
	datab => \micro|u_alu|resultado_alu~0_combout\,
	datac => \micro|u_alu|Add0~14_combout\,
	datad => \micro|u_alu|Mux0~3_combout\,
	combout => \micro|u_alu|Mux4~0_combout\);

-- Location: LCCOMB_X21_Y24_N22
\micro|u_alu|Mux4~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|u_alu|Mux4~1_combout\ = (\micro|u_alu|Mux0~1_combout\ & ((\micro|u_banco|registros~58_combout\ & ((\micro|u_banco|registros~56_combout\) # (!\micro|u_alu|Mux4~0_combout\))) # (!\micro|u_banco|registros~58_combout\ & (!\micro|u_alu|Mux4~0_combout\ & 
-- \micro|u_banco|registros~56_combout\)))) # (!\micro|u_alu|Mux0~1_combout\ & (((\micro|u_alu|Mux4~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101101001011000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \micro|u_alu|Mux0~1_combout\,
	datab => \micro|u_banco|registros~58_combout\,
	datac => \micro|u_alu|Mux4~0_combout\,
	datad => \micro|u_banco|registros~56_combout\,
	combout => \micro|u_alu|Mux4~1_combout\);

-- Location: LCCOMB_X21_Y24_N20
\micro|u_alu|Mux4~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|u_alu|Mux4~2_combout\ = (\micro|u_alu|Mux0~0_combout\ & ((!\micro|u_banco|registros~56_combout\))) # (!\micro|u_alu|Mux0~0_combout\ & (\micro|u_alu|Mux4~1_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011000011111100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \micro|u_alu|Mux0~0_combout\,
	datac => \micro|u_alu|Mux4~1_combout\,
	datad => \micro|u_banco|registros~56_combout\,
	combout => \micro|u_alu|Mux4~2_combout\);

-- Location: LCCOMB_X21_Y20_N24
\micro|Mux4~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|Mux4~1_combout\ = (\micro|u_control|sel_dato_banco[0]~1_combout\ & (!\micro|u_control|sel_dato_banco[1]~0_combout\ & ((\micro|u_alu|Mux4~2_combout\)))) # (!\micro|u_control|sel_dato_banco[0]~1_combout\ & (((\micro|Mux4~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101000011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \micro|u_control|sel_dato_banco[1]~0_combout\,
	datab => \micro|Mux4~0_combout\,
	datac => \micro|u_alu|Mux4~2_combout\,
	datad => \micro|u_control|sel_dato_banco[0]~1_combout\,
	combout => \micro|Mux4~1_combout\);

-- Location: FF_X21_Y20_N25
\micro|u_banco|registros~38\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \micro|Mux4~1_combout\,
	ena => \micro|u_banco|registros~50_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \micro|u_banco|registros~38_q\);

-- Location: LCCOMB_X26_Y22_N8
\micro|u_banco|registros~55\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|u_banco|registros~55_combout\ = (\micro|u_ir|instruccion_guardada\(10) & (\micro|u_ir|instruccion_guardada\(11))) # (!\micro|u_ir|instruccion_guardada\(10) & ((\micro|u_ir|instruccion_guardada\(11) & (\micro|u_banco|registros~30_q\)) # 
-- (!\micro|u_ir|instruccion_guardada\(11) & ((\micro|u_banco|registros~14_q\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101100111001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \micro|u_ir|instruccion_guardada\(10),
	datab => \micro|u_ir|instruccion_guardada\(11),
	datac => \micro|u_banco|registros~30_q\,
	datad => \micro|u_banco|registros~14_q\,
	combout => \micro|u_banco|registros~55_combout\);

-- Location: LCCOMB_X30_Y24_N18
\micro|u_banco|registros~56\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|u_banco|registros~56_combout\ = (\micro|u_banco|registros~55_combout\ & ((\micro|u_banco|registros~38_q\) # ((!\micro|u_ir|instruccion_guardada\(10))))) # (!\micro|u_banco|registros~55_combout\ & (((\micro|u_banco|registros~22_q\ & 
-- \micro|u_ir|instruccion_guardada\(10)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010110011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \micro|u_banco|registros~38_q\,
	datab => \micro|u_banco|registros~22_q\,
	datac => \micro|u_banco|registros~55_combout\,
	datad => \micro|u_ir|instruccion_guardada\(10),
	combout => \micro|u_banco|registros~56_combout\);

-- Location: LCCOMB_X30_Y23_N30
\micro|u_ram|memoria~27\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|u_ram|memoria~27_combout\ = (\micro|u_ram|memoria~22_combout\ & (\micro|u_ram|memoria_rtl_0_bypass\(19))) # (!\micro|u_ram|memoria~22_combout\ & ((\micro|u_ram|memoria_rtl_0|auto_generated|ram_block1a2\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \micro|u_ram|memoria_rtl_0_bypass\(19),
	datac => \micro|u_ram|memoria_rtl_0|auto_generated|ram_block1a2\,
	datad => \micro|u_ram|memoria~22_combout\,
	combout => \micro|u_ram|memoria~27_combout\);

-- Location: FF_X30_Y23_N31
\micro|u_ram|dato_salida[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \micro|u_ram|memoria~27_combout\,
	ena => \micro|u_ram|dato_salida[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \micro|u_ram|dato_salida\(2));

-- Location: LCCOMB_X21_Y20_N2
\micro|Mux5~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|Mux5~0_combout\ = (\micro|u_control|sel_dato_banco[1]~0_combout\ & (((!\micro|u_interfaz|Mux0~0_combout\ & \micro|u_ram|dato_salida\(2))))) # (!\micro|u_control|sel_dato_banco[1]~0_combout\ & (\micro|u_ir|instruccion_guardada\(2)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100111001000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \micro|u_control|sel_dato_banco[1]~0_combout\,
	datab => \micro|u_ir|instruccion_guardada\(2),
	datac => \micro|u_interfaz|Mux0~0_combout\,
	datad => \micro|u_ram|dato_salida\(2),
	combout => \micro|Mux5~0_combout\);

-- Location: LCCOMB_X21_Y24_N8
\micro|u_alu|Mux5~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|u_alu|Mux5~0_combout\ = (\micro|u_alu|Mux0~3_combout\ & ((\micro|u_alu|Mux0~2_combout\) # ((!\micro|u_ir|instruccion_guardada\(14)) # (!\micro|u_alu|Add0~10_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \micro|u_alu|Mux0~2_combout\,
	datab => \micro|u_alu|Add0~10_combout\,
	datac => \micro|u_ir|instruccion_guardada\(14),
	datad => \micro|u_alu|Mux0~3_combout\,
	combout => \micro|u_alu|Mux5~0_combout\);

-- Location: LCCOMB_X21_Y24_N12
\micro|u_alu|Mux5~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|u_alu|Mux5~2_combout\ = (\micro|u_alu|Mux0~1_combout\ & (\micro|u_alu|Mux0~2_combout\ $ (\micro|u_banco|registros~62_combout\ $ (\micro|u_alu|Mux5~0_combout\)))) # (!\micro|u_alu|Mux0~1_combout\ & (\micro|u_alu|Mux0~2_combout\ & 
-- ((\micro|u_alu|Mux5~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011010100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \micro|u_alu|Mux0~2_combout\,
	datab => \micro|u_banco|registros~62_combout\,
	datac => \micro|u_alu|Mux5~0_combout\,
	datad => \micro|u_alu|Mux0~1_combout\,
	combout => \micro|u_alu|Mux5~2_combout\);

-- Location: LCCOMB_X21_Y24_N2
\micro|u_alu|Mux5~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|u_alu|Mux5~1_combout\ = (\micro|u_banco|registros~62_combout\ & (!\micro|u_alu|Mux0~1_combout\ & ((\micro|u_alu|Mux0~2_combout\) # (\micro|u_alu|Mux5~0_combout\)))) # (!\micro|u_banco|registros~62_combout\ & (\micro|u_alu|Mux0~2_combout\ $ 
-- (\micro|u_alu|Mux5~0_combout\ $ (\micro|u_alu|Mux0~1_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010000111011010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \micro|u_alu|Mux0~2_combout\,
	datab => \micro|u_banco|registros~62_combout\,
	datac => \micro|u_alu|Mux5~0_combout\,
	datad => \micro|u_alu|Mux0~1_combout\,
	combout => \micro|u_alu|Mux5~1_combout\);

-- Location: LCCOMB_X21_Y24_N14
\micro|u_alu|Mux5~3\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|u_alu|Mux5~3_combout\ = (\micro|u_alu|Mux0~0_combout\ & (((!\micro|u_banco|registros~60_combout\)))) # (!\micro|u_alu|Mux0~0_combout\ & (\micro|u_alu|Mux5~1_combout\ $ (((\micro|u_banco|registros~60_combout\) # (!\micro|u_alu|Mux5~2_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100111001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \micro|u_alu|Mux5~2_combout\,
	datab => \micro|u_alu|Mux5~1_combout\,
	datac => \micro|u_banco|registros~60_combout\,
	datad => \micro|u_alu|Mux0~0_combout\,
	combout => \micro|u_alu|Mux5~3_combout\);

-- Location: LCCOMB_X21_Y20_N10
\micro|Mux5~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|Mux5~1_combout\ = (\micro|u_control|sel_dato_banco[0]~1_combout\ & (!\micro|u_control|sel_dato_banco[1]~0_combout\ & ((\micro|u_alu|Mux5~3_combout\)))) # (!\micro|u_control|sel_dato_banco[0]~1_combout\ & (((\micro|Mux5~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101000011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \micro|u_control|sel_dato_banco[1]~0_combout\,
	datab => \micro|Mux5~0_combout\,
	datac => \micro|u_alu|Mux5~3_combout\,
	datad => \micro|u_control|sel_dato_banco[0]~1_combout\,
	combout => \micro|Mux5~1_combout\);

-- Location: FF_X21_Y20_N11
\micro|u_banco|registros~37\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \micro|Mux5~1_combout\,
	ena => \micro|u_banco|registros~50_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \micro|u_banco|registros~37_q\);

-- Location: LCCOMB_X23_Y18_N4
\micro|u_banco|registros~59\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|u_banco|registros~59_combout\ = (\micro|u_ir|instruccion_guardada\(10) & (((\micro|u_banco|registros~21_q\) # (\micro|u_ir|instruccion_guardada\(11))))) # (!\micro|u_ir|instruccion_guardada\(10) & (\micro|u_banco|registros~13_q\ & 
-- ((!\micro|u_ir|instruccion_guardada\(11)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110011100010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \micro|u_banco|registros~13_q\,
	datab => \micro|u_ir|instruccion_guardada\(10),
	datac => \micro|u_banco|registros~21_q\,
	datad => \micro|u_ir|instruccion_guardada\(11),
	combout => \micro|u_banco|registros~59_combout\);

-- Location: LCCOMB_X23_Y21_N26
\micro|u_banco|registros~60\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|u_banco|registros~60_combout\ = (\micro|u_banco|registros~59_combout\ & ((\micro|u_banco|registros~37_q\) # ((!\micro|u_ir|instruccion_guardada\(11))))) # (!\micro|u_banco|registros~59_combout\ & (((\micro|u_banco|registros~29_q\ & 
-- \micro|u_ir|instruccion_guardada\(11)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010110011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \micro|u_banco|registros~37_q\,
	datab => \micro|u_banco|registros~29_q\,
	datac => \micro|u_banco|registros~59_combout\,
	datad => \micro|u_ir|instruccion_guardada\(11),
	combout => \micro|u_banco|registros~60_combout\);

-- Location: FF_X30_Y24_N17
\micro|u_ram|memoria_rtl_0_bypass[18]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \micro|u_banco|registros~52_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \micro|u_ram|memoria_rtl_0_bypass\(18));

-- Location: LCCOMB_X22_Y23_N18
\micro|u_ram|memoria~25\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|u_ram|memoria~25_combout\ = (\micro|u_ram|memoria~22_combout\ & ((\micro|u_ram|memoria_rtl_0_bypass\(18)))) # (!\micro|u_ram|memoria~22_combout\ & (\micro|u_ram|memoria_rtl_0|auto_generated|ram_block1a1\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110000110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \micro|u_ram|memoria~22_combout\,
	datac => \micro|u_ram|memoria_rtl_0|auto_generated|ram_block1a1\,
	datad => \micro|u_ram|memoria_rtl_0_bypass\(18),
	combout => \micro|u_ram|memoria~25_combout\);

-- Location: FF_X22_Y23_N19
\micro|u_ram|dato_salida[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \micro|u_ram|memoria~25_combout\,
	ena => \micro|u_ram|dato_salida[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \micro|u_ram|dato_salida\(1));

-- Location: LCCOMB_X21_Y20_N30
\micro|Mux6~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|Mux6~0_combout\ = (\micro|u_control|sel_dato_banco[1]~0_combout\ & (\micro|u_ram|dato_salida\(1) & ((!\micro|u_interfaz|Mux0~0_combout\)))) # (!\micro|u_control|sel_dato_banco[1]~0_combout\ & (((\micro|u_ir|instruccion_guardada\(1)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000101011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \micro|u_ram|dato_salida\(1),
	datab => \micro|u_ir|instruccion_guardada\(1),
	datac => \micro|u_interfaz|Mux0~0_combout\,
	datad => \micro|u_control|sel_dato_banco[1]~0_combout\,
	combout => \micro|Mux6~0_combout\);

-- Location: LCCOMB_X30_Y24_N2
\micro|u_alu|Mux6~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|u_alu|Mux6~0_combout\ = (\micro|u_alu|Mux0~3_combout\ & (((\micro|u_alu|Mux0~2_combout\) # (!\micro|u_ir|instruccion_guardada\(14))) # (!\micro|u_alu|Add0~6_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010001010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \micro|u_alu|Mux0~3_combout\,
	datab => \micro|u_alu|Add0~6_combout\,
	datac => \micro|u_alu|Mux0~2_combout\,
	datad => \micro|u_ir|instruccion_guardada\(14),
	combout => \micro|u_alu|Mux6~0_combout\);

-- Location: LCCOMB_X30_Y24_N14
\micro|u_alu|Mux6~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|u_alu|Mux6~2_combout\ = (\micro|u_alu|Mux0~1_combout\ & (\micro|u_alu|Mux0~2_combout\ $ (\micro|u_banco|registros~54_combout\ $ (\micro|u_alu|Mux6~0_combout\)))) # (!\micro|u_alu|Mux0~1_combout\ & (\micro|u_alu|Mux0~2_combout\ & 
-- ((\micro|u_alu|Mux6~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100011000101000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \micro|u_alu|Mux0~1_combout\,
	datab => \micro|u_alu|Mux0~2_combout\,
	datac => \micro|u_banco|registros~54_combout\,
	datad => \micro|u_alu|Mux6~0_combout\,
	combout => \micro|u_alu|Mux6~2_combout\);

-- Location: LCCOMB_X30_Y24_N4
\micro|u_alu|Mux6~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|u_alu|Mux6~1_combout\ = (\micro|u_banco|registros~54_combout\ & (!\micro|u_alu|Mux0~1_combout\ & ((\micro|u_alu|Mux0~2_combout\) # (\micro|u_alu|Mux6~0_combout\)))) # (!\micro|u_banco|registros~54_combout\ & (\micro|u_alu|Mux0~1_combout\ $ 
-- (\micro|u_alu|Mux0~2_combout\ $ (\micro|u_alu|Mux6~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101100101000110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \micro|u_alu|Mux0~1_combout\,
	datab => \micro|u_alu|Mux0~2_combout\,
	datac => \micro|u_banco|registros~54_combout\,
	datad => \micro|u_alu|Mux6~0_combout\,
	combout => \micro|u_alu|Mux6~1_combout\);

-- Location: LCCOMB_X30_Y24_N8
\micro|u_alu|Mux6~3\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|u_alu|Mux6~3_combout\ = (\micro|u_alu|Mux0~0_combout\ & (!\micro|u_banco|registros~52_combout\)) # (!\micro|u_alu|Mux0~0_combout\ & (\micro|u_alu|Mux6~1_combout\ $ (((\micro|u_banco|registros~52_combout\) # (!\micro|u_alu|Mux6~2_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010101001011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \micro|u_banco|registros~52_combout\,
	datab => \micro|u_alu|Mux6~2_combout\,
	datac => \micro|u_alu|Mux6~1_combout\,
	datad => \micro|u_alu|Mux0~0_combout\,
	combout => \micro|u_alu|Mux6~3_combout\);

-- Location: LCCOMB_X21_Y20_N22
\micro|Mux6~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|Mux6~1_combout\ = (\micro|u_control|sel_dato_banco[0]~1_combout\ & (((\micro|u_alu|Mux6~3_combout\ & !\micro|u_control|sel_dato_banco[1]~0_combout\)))) # (!\micro|u_control|sel_dato_banco[0]~1_combout\ & (\micro|Mux6~0_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010001011100010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \micro|Mux6~0_combout\,
	datab => \micro|u_control|sel_dato_banco[0]~1_combout\,
	datac => \micro|u_alu|Mux6~3_combout\,
	datad => \micro|u_control|sel_dato_banco[1]~0_combout\,
	combout => \micro|Mux6~1_combout\);

-- Location: FF_X21_Y20_N23
\micro|u_banco|registros~36\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \micro|Mux6~1_combout\,
	ena => \micro|u_banco|registros~50_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \micro|u_banco|registros~36_q\);

-- Location: LCCOMB_X26_Y22_N14
\micro|u_banco|registros~51\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|u_banco|registros~51_combout\ = (\micro|u_ir|instruccion_guardada\(10) & (\micro|u_ir|instruccion_guardada\(11))) # (!\micro|u_ir|instruccion_guardada\(10) & ((\micro|u_ir|instruccion_guardada\(11) & (\micro|u_banco|registros~28_q\)) # 
-- (!\micro|u_ir|instruccion_guardada\(11) & ((\micro|u_banco|registros~12_q\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101100111001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \micro|u_ir|instruccion_guardada\(10),
	datab => \micro|u_ir|instruccion_guardada\(11),
	datac => \micro|u_banco|registros~28_q\,
	datad => \micro|u_banco|registros~12_q\,
	combout => \micro|u_banco|registros~51_combout\);

-- Location: LCCOMB_X30_Y24_N16
\micro|u_banco|registros~52\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|u_banco|registros~52_combout\ = (\micro|u_banco|registros~51_combout\ & ((\micro|u_banco|registros~36_q\) # ((!\micro|u_ir|instruccion_guardada\(10))))) # (!\micro|u_banco|registros~51_combout\ & (((\micro|u_banco|registros~20_q\ & 
-- \micro|u_ir|instruccion_guardada\(10)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010110011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \micro|u_banco|registros~36_q\,
	datab => \micro|u_banco|registros~20_q\,
	datac => \micro|u_banco|registros~51_combout\,
	datad => \micro|u_ir|instruccion_guardada\(10),
	combout => \micro|u_banco|registros~52_combout\);

-- Location: LCCOMB_X22_Y23_N28
\micro|u_ram|memoria~23\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|u_ram|memoria~23_combout\ = (\micro|u_ram|memoria~22_combout\ & (\micro|u_ram|memoria_rtl_0_bypass\(17))) # (!\micro|u_ram|memoria~22_combout\ & ((\micro|u_ram|memoria_rtl_0|auto_generated|ram_block1a0~portbdataout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010110010101100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \micro|u_ram|memoria_rtl_0_bypass\(17),
	datab => \micro|u_ram|memoria_rtl_0|auto_generated|ram_block1a0~portbdataout\,
	datac => \micro|u_ram|memoria~22_combout\,
	combout => \micro|u_ram|memoria~23_combout\);

-- Location: FF_X22_Y23_N29
\micro|u_ram|dato_salida[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \micro|u_ram|memoria~23_combout\,
	ena => \micro|u_ram|dato_salida[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \micro|u_ram|dato_salida\(0));

-- Location: IOIBUF_X28_Y0_N15
\sw_luz~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_sw_luz,
	o => \sw_luz~input_o\);

-- Location: LCCOMB_X23_Y19_N10
\micro|u_interfaz|sw_etapa_1~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|u_interfaz|sw_etapa_1~1_combout\ = (\sw_luz~input_o\ & inicio(7))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \sw_luz~input_o\,
	datad => inicio(7),
	combout => \micro|u_interfaz|sw_etapa_1~1_combout\);

-- Location: FF_X23_Y19_N11
\micro|u_interfaz|sw_etapa_1[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \micro|u_interfaz|sw_etapa_1~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \micro|u_interfaz|sw_etapa_1\(0));

-- Location: LCCOMB_X23_Y19_N12
\micro|u_interfaz|sw_etapa_2~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|u_interfaz|sw_etapa_2~1_combout\ = (\micro|u_interfaz|sw_etapa_1\(0) & inicio(7))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \micro|u_interfaz|sw_etapa_1\(0),
	datad => inicio(7),
	combout => \micro|u_interfaz|sw_etapa_2~1_combout\);

-- Location: FF_X23_Y19_N13
\micro|u_interfaz|sw_etapa_2[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \micro|u_interfaz|sw_etapa_2~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \micro|u_interfaz|sw_etapa_2\(0));

-- Location: IOIBUF_X28_Y0_N22
\sw_ventilacion~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_sw_ventilacion,
	o => \sw_ventilacion~input_o\);

-- Location: LCCOMB_X23_Y19_N28
\micro|u_interfaz|sw_etapa_1~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|u_interfaz|sw_etapa_1~2_combout\ = (\sw_ventilacion~input_o\ & inicio(7))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \sw_ventilacion~input_o\,
	datad => inicio(7),
	combout => \micro|u_interfaz|sw_etapa_1~2_combout\);

-- Location: FF_X23_Y19_N29
\micro|u_interfaz|sw_etapa_1[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \micro|u_interfaz|sw_etapa_1~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \micro|u_interfaz|sw_etapa_1\(1));

-- Location: LCCOMB_X23_Y19_N30
\micro|u_interfaz|sw_etapa_2~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|u_interfaz|sw_etapa_2~2_combout\ = (\micro|u_interfaz|sw_etapa_1\(1) & inicio(7))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \micro|u_interfaz|sw_etapa_1\(1),
	datad => inicio(7),
	combout => \micro|u_interfaz|sw_etapa_2~2_combout\);

-- Location: FF_X23_Y19_N31
\micro|u_interfaz|sw_etapa_2[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \micro|u_interfaz|sw_etapa_2~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \micro|u_interfaz|sw_etapa_2\(1));

-- Location: LCCOMB_X23_Y19_N16
\micro|u_interfaz|lectura_puerto~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|u_interfaz|lectura_puerto~0_combout\ = (\micro|u_ir|instruccion_guardada\(1) & (!\micro|u_ir|instruccion_guardada\(0))) # (!\micro|u_ir|instruccion_guardada\(1) & (\micro|u_ir|instruccion_guardada\(0) & \micro|u_interfaz|sw_etapa_2\(1)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101000001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \micro|u_ir|instruccion_guardada\(1),
	datac => \micro|u_ir|instruccion_guardada\(0),
	datad => \micro|u_interfaz|sw_etapa_2\(1),
	combout => \micro|u_interfaz|lectura_puerto~0_combout\);

-- Location: IOIBUF_X26_Y0_N15
\sw_modo~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_sw_modo,
	o => \sw_modo~input_o\);

-- Location: LCCOMB_X23_Y19_N0
\micro|u_interfaz|sw_etapa_1~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|u_interfaz|sw_etapa_1~0_combout\ = (\sw_modo~input_o\ & inicio(7))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \sw_modo~input_o\,
	datad => inicio(7),
	combout => \micro|u_interfaz|sw_etapa_1~0_combout\);

-- Location: FF_X23_Y19_N1
\micro|u_interfaz|sw_etapa_1[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \micro|u_interfaz|sw_etapa_1~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \micro|u_interfaz|sw_etapa_1\(2));

-- Location: LCCOMB_X23_Y19_N18
\micro|u_interfaz|sw_etapa_2~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|u_interfaz|sw_etapa_2~0_combout\ = (\micro|u_interfaz|sw_etapa_1\(2) & inicio(7))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \micro|u_interfaz|sw_etapa_1\(2),
	datad => inicio(7),
	combout => \micro|u_interfaz|sw_etapa_2~0_combout\);

-- Location: FF_X23_Y19_N19
\micro|u_interfaz|sw_etapa_2[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \micro|u_interfaz|sw_etapa_2~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \micro|u_interfaz|sw_etapa_2\(2));

-- Location: LCCOMB_X23_Y19_N24
\micro|u_interfaz|lectura_puerto~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|u_interfaz|lectura_puerto~1_combout\ = (\micro|u_interfaz|lectura_puerto~0_combout\ & (((\micro|u_ir|instruccion_guardada\(0)) # (\micro|u_interfaz|sw_etapa_2\(2))))) # (!\micro|u_interfaz|lectura_puerto~0_combout\ & 
-- (\micro|u_interfaz|sw_etapa_2\(0) & (!\micro|u_ir|instruccion_guardada\(0))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100111011000010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \micro|u_interfaz|sw_etapa_2\(0),
	datab => \micro|u_interfaz|lectura_puerto~0_combout\,
	datac => \micro|u_ir|instruccion_guardada\(0),
	datad => \micro|u_interfaz|sw_etapa_2\(2),
	combout => \micro|u_interfaz|lectura_puerto~1_combout\);

-- Location: LCCOMB_X22_Y23_N8
\micro|u_interfaz|Mux0~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|u_interfaz|Mux0~1_combout\ = (!\micro|u_ir|instruccion_guardada\(2) & (\micro|u_interfaz|Mux0~0_combout\ & !\micro|u_ir|instruccion_guardada\(3)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000010000000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \micro|u_ir|instruccion_guardada\(2),
	datab => \micro|u_interfaz|Mux0~0_combout\,
	datac => \micro|u_ir|instruccion_guardada\(3),
	combout => \micro|u_interfaz|Mux0~1_combout\);

-- Location: LCCOMB_X23_Y19_N2
\micro|u_interfaz|lectura_puerto~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|u_interfaz|lectura_puerto~2_combout\ = (\micro|u_control|estado_actual.LOAD_DIR~q\ & (\micro|u_interfaz|lectura_puerto\(0) $ (((\micro|u_interfaz|lectura_puerto~1_combout\ & \micro|u_interfaz|Mux0~1_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010101010000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \micro|u_control|estado_actual.LOAD_DIR~q\,
	datab => \micro|u_interfaz|lectura_puerto~1_combout\,
	datac => \micro|u_interfaz|Mux0~1_combout\,
	datad => \micro|u_interfaz|lectura_puerto\(0),
	combout => \micro|u_interfaz|lectura_puerto~2_combout\);

-- Location: LCCOMB_X23_Y19_N20
\micro|u_interfaz|lectura_puerto~3\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|u_interfaz|lectura_puerto~3_combout\ = (inicio(7) & (\micro|u_interfaz|lectura_puerto\(0) $ (((!\micro|u_control|estado_actual.EXEC_STORE~q\ & \micro|u_interfaz|lectura_puerto~2_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011010000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \micro|u_control|estado_actual.EXEC_STORE~q\,
	datab => \micro|u_interfaz|lectura_puerto~2_combout\,
	datac => \micro|u_interfaz|lectura_puerto\(0),
	datad => inicio(7),
	combout => \micro|u_interfaz|lectura_puerto~3_combout\);

-- Location: FF_X23_Y19_N21
\micro|u_interfaz|lectura_puerto[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \micro|u_interfaz|lectura_puerto~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \micro|u_interfaz|lectura_puerto\(0));

-- Location: LCCOMB_X21_Y20_N12
\micro|Mux7~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|Mux7~1_combout\ = (\micro|u_control|sel_dato_banco[1]~0_combout\ & ((\micro|u_interfaz|Mux0~0_combout\ & ((\micro|u_interfaz|lectura_puerto\(0)))) # (!\micro|u_interfaz|Mux0~0_combout\ & (\micro|u_ram|dato_salida\(0)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010100000001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \micro|u_control|sel_dato_banco[1]~0_combout\,
	datab => \micro|u_ram|dato_salida\(0),
	datac => \micro|u_interfaz|Mux0~0_combout\,
	datad => \micro|u_interfaz|lectura_puerto\(0),
	combout => \micro|Mux7~1_combout\);

-- Location: LCCOMB_X26_Y22_N16
\micro|Mux7~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|Mux7~0_combout\ = (\micro|u_ir|instruccion_guardada\(0) & ((!\micro|u_control|estado_actual.LOAD_REG~q\) # (!inicio(7))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => inicio(7),
	datac => \micro|u_ir|instruccion_guardada\(0),
	datad => \micro|u_control|estado_actual.LOAD_REG~q\,
	combout => \micro|Mux7~0_combout\);

-- Location: LCCOMB_X21_Y20_N26
\micro|Mux7~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|Mux7~2_combout\ = (\micro|u_control|sel_dato_banco[0]~1_combout\ & (((\micro|u_alu|Mux7~3_combout\)))) # (!\micro|u_control|sel_dato_banco[0]~1_combout\ & ((\micro|Mux7~1_combout\) # ((\micro|Mux7~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110011111010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \micro|Mux7~1_combout\,
	datab => \micro|u_alu|Mux7~3_combout\,
	datac => \micro|Mux7~0_combout\,
	datad => \micro|u_control|sel_dato_banco[0]~1_combout\,
	combout => \micro|Mux7~2_combout\);

-- Location: FF_X21_Y20_N27
\micro|u_banco|registros~35\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \micro|Mux7~2_combout\,
	ena => \micro|u_banco|registros~50_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \micro|u_banco|registros~35_q\);

-- Location: LCCOMB_X23_Y18_N20
\micro|u_banco|registros~43\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|u_banco|registros~43_combout\ = (\micro|u_ir|instruccion_guardada\(11) & (((\micro|u_ir|instruccion_guardada\(10))))) # (!\micro|u_ir|instruccion_guardada\(11) & ((\micro|u_ir|instruccion_guardada\(10) & (\micro|u_banco|registros~19_q\)) # 
-- (!\micro|u_ir|instruccion_guardada\(10) & ((\micro|u_banco|registros~11_q\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110010111100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \micro|u_ir|instruccion_guardada\(11),
	datab => \micro|u_banco|registros~19_q\,
	datac => \micro|u_ir|instruccion_guardada\(10),
	datad => \micro|u_banco|registros~11_q\,
	combout => \micro|u_banco|registros~43_combout\);

-- Location: LCCOMB_X22_Y23_N30
\micro|u_banco|registros~44\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|u_banco|registros~44_combout\ = (\micro|u_banco|registros~43_combout\ & ((\micro|u_banco|registros~35_q\) # ((!\micro|u_ir|instruccion_guardada\(11))))) # (!\micro|u_banco|registros~43_combout\ & (((\micro|u_banco|registros~27_q\ & 
-- \micro|u_ir|instruccion_guardada\(11)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010110011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \micro|u_banco|registros~35_q\,
	datab => \micro|u_banco|registros~27_q\,
	datac => \micro|u_banco|registros~43_combout\,
	datad => \micro|u_ir|instruccion_guardada\(11),
	combout => \micro|u_banco|registros~44_combout\);

-- Location: LCCOMB_X21_Y24_N24
\micro|u_alu|Mux7~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|u_alu|Mux7~0_combout\ = (\micro|u_alu|Mux0~3_combout\ & ((\micro|u_alu|Mux0~2_combout\) # ((!\micro|u_ir|instruccion_guardada\(14)) # (!\micro|u_alu|Add0~3_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \micro|u_alu|Mux0~2_combout\,
	datab => \micro|u_alu|Add0~3_combout\,
	datac => \micro|u_ir|instruccion_guardada\(14),
	datad => \micro|u_alu|Mux0~3_combout\,
	combout => \micro|u_alu|Mux7~0_combout\);

-- Location: LCCOMB_X21_Y24_N28
\micro|u_alu|Mux7~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|u_alu|Mux7~2_combout\ = (\micro|u_alu|Mux0~1_combout\ & (\micro|u_alu|Mux0~2_combout\ $ (\micro|u_alu|Mux7~0_combout\ $ (\micro|u_banco|registros~46_combout\)))) # (!\micro|u_alu|Mux0~1_combout\ & (\micro|u_alu|Mux0~2_combout\ & 
-- (\micro|u_alu|Mux7~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011010001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \micro|u_alu|Mux0~2_combout\,
	datab => \micro|u_alu|Mux7~0_combout\,
	datac => \micro|u_banco|registros~46_combout\,
	datad => \micro|u_alu|Mux0~1_combout\,
	combout => \micro|u_alu|Mux7~2_combout\);

-- Location: LCCOMB_X21_Y24_N26
\micro|u_alu|Mux7~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|u_alu|Mux7~1_combout\ = (\micro|u_banco|registros~46_combout\ & (!\micro|u_alu|Mux0~1_combout\ & ((\micro|u_alu|Mux0~2_combout\) # (\micro|u_alu|Mux7~0_combout\)))) # (!\micro|u_banco|registros~46_combout\ & (\micro|u_alu|Mux0~2_combout\ $ 
-- (\micro|u_alu|Mux7~0_combout\ $ (\micro|u_alu|Mux0~1_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000100111100110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \micro|u_alu|Mux0~2_combout\,
	datab => \micro|u_alu|Mux7~0_combout\,
	datac => \micro|u_banco|registros~46_combout\,
	datad => \micro|u_alu|Mux0~1_combout\,
	combout => \micro|u_alu|Mux7~1_combout\);

-- Location: LCCOMB_X21_Y24_N6
\micro|u_alu|Mux7~3\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|u_alu|Mux7~3_combout\ = (\micro|u_alu|Mux0~0_combout\ & (!\micro|u_banco|registros~44_combout\)) # (!\micro|u_alu|Mux0~0_combout\ & (\micro|u_alu|Mux7~1_combout\ $ (((\micro|u_banco|registros~44_combout\) # (!\micro|u_alu|Mux7~2_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010101001011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \micro|u_banco|registros~44_combout\,
	datab => \micro|u_alu|Mux7~2_combout\,
	datac => \micro|u_alu|Mux7~1_combout\,
	datad => \micro|u_alu|Mux0~0_combout\,
	combout => \micro|u_alu|Mux7~3_combout\);

-- Location: LCCOMB_X21_Y24_N0
\micro|bandera_z~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|bandera_z~0_combout\ = (!\micro|u_alu|Mux5~3_combout\ & ((\micro|u_alu|Mux0~0_combout\ & ((\micro|u_banco|registros~56_combout\))) # (!\micro|u_alu|Mux0~0_combout\ & (!\micro|u_alu|Mux4~1_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000110100000001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \micro|u_alu|Mux4~1_combout\,
	datab => \micro|u_alu|Mux0~0_combout\,
	datac => \micro|u_alu|Mux5~3_combout\,
	datad => \micro|u_banco|registros~56_combout\,
	combout => \micro|bandera_z~0_combout\);

-- Location: LCCOMB_X23_Y21_N14
\micro|bandera_z~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|bandera_z~1_combout\ = (!\micro|u_alu|Mux0~8_combout\ & (!\micro|u_alu|Mux3~3_combout\ & (!\micro|u_alu|Mux2~3_combout\ & !\micro|u_alu|Mux1~3_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \micro|u_alu|Mux0~8_combout\,
	datab => \micro|u_alu|Mux3~3_combout\,
	datac => \micro|u_alu|Mux2~3_combout\,
	datad => \micro|u_alu|Mux1~3_combout\,
	combout => \micro|bandera_z~1_combout\);

-- Location: LCCOMB_X21_Y24_N18
\micro|bandera_z~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|bandera_z~2_combout\ = (!\micro|u_alu|Mux7~3_combout\ & (\micro|bandera_z~0_combout\ & (!\micro|u_alu|Mux6~3_combout\ & \micro|bandera_z~1_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000010000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \micro|u_alu|Mux7~3_combout\,
	datab => \micro|bandera_z~0_combout\,
	datac => \micro|u_alu|Mux6~3_combout\,
	datad => \micro|bandera_z~1_combout\,
	combout => \micro|bandera_z~2_combout\);

-- Location: LCCOMB_X23_Y24_N6
\micro|bandera_z~3\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|bandera_z~3_combout\ = (inicio(7) & ((\micro|u_control|estado_actual.EXEC_ALU~q\ & (\micro|bandera_z~2_combout\)) # (!\micro|u_control|estado_actual.EXEC_ALU~q\ & ((\micro|bandera_z~q\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000100010100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => inicio(7),
	datab => \micro|bandera_z~2_combout\,
	datac => \micro|bandera_z~q\,
	datad => \micro|u_control|estado_actual.EXEC_ALU~q\,
	combout => \micro|bandera_z~3_combout\);

-- Location: FF_X23_Y24_N7
\micro|bandera_z\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \micro|bandera_z~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \micro|bandera_z~q\);

-- Location: LCCOMB_X23_Y24_N18
\micro|u_control|pc_load~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|u_control|pc_load~0_combout\ = (inicio(7) & ((\micro|u_control|estado_actual.EXEC_JMP~q\) # ((\micro|u_control|estado_actual.EXEC_JZ~q\ & \micro|bandera_z~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010100010100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => inicio(7),
	datab => \micro|u_control|estado_actual.EXEC_JZ~q\,
	datac => \micro|u_control|estado_actual.EXEC_JMP~q\,
	datad => \micro|bandera_z~q\,
	combout => \micro|u_control|pc_load~0_combout\);

-- Location: LCCOMB_X31_Y22_N8
\micro|u_pc|Add0~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|u_pc|Add0~2_combout\ = (\micro|u_control|pc_load~0_combout\ & ((\micro|u_ir|instruccion_guardada\(0)))) # (!\micro|u_control|pc_load~0_combout\ & (\micro|u_pc|Add0~0_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110000001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \micro|u_pc|Add0~0_combout\,
	datac => \micro|u_control|pc_load~0_combout\,
	datad => \micro|u_ir|instruccion_guardada\(0),
	combout => \micro|u_pc|Add0~2_combout\);

-- Location: FF_X31_Y22_N9
\micro|u_pc|direccion[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \micro|u_pc|Add0~2_combout\,
	sclr => ALT_INV_inicio(7),
	ena => \micro|u_pc|direccion[3]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \micro|u_pc|direccion\(0));

-- Location: LCCOMB_X26_Y22_N24
\micro|u_ir|instruccion_guardada~13\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|u_ir|instruccion_guardada~13_combout\ = (\micro|u_rom|Mux15_rtl_0|auto_generated|ram_block1a12\ & inicio(7))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010000010100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \micro|u_rom|Mux15_rtl_0|auto_generated|ram_block1a12\,
	datac => inicio(7),
	combout => \micro|u_ir|instruccion_guardada~13_combout\);

-- Location: FF_X26_Y22_N25
\micro|u_ir|instruccion_guardada[13]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \micro|u_ir|instruccion_guardada~13_combout\,
	ena => \micro|u_ir|instruccion_guardada~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \micro|u_ir|instruccion_guardada\(13));

-- Location: LCCOMB_X23_Y24_N20
\micro|u_control|Mux0~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|u_control|Mux0~0_combout\ = (\micro|u_ir|instruccion_guardada\(15) & (((!\micro|u_ir|instruccion_guardada\(14))))) # (!\micro|u_ir|instruccion_guardada\(15) & ((\micro|u_ir|instruccion_guardada\(13)) # ((\micro|u_ir|instruccion_guardada\(12)) # 
-- (\micro|u_ir|instruccion_guardada\(14)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001111111110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \micro|u_ir|instruccion_guardada\(13),
	datab => \micro|u_ir|instruccion_guardada\(15),
	datac => \micro|u_ir|instruccion_guardada\(12),
	datad => \micro|u_ir|instruccion_guardada\(14),
	combout => \micro|u_control|Mux0~0_combout\);

-- Location: LCCOMB_X27_Y25_N0
\micro|u_control|WideOr1~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|u_control|WideOr1~0_combout\ = (!\micro|u_control|estado_actual.DECODE~q\ & (!\micro|u_control|estado_actual.LOAD_DIR~q\ & (\micro|u_control|estado_actual.FETCH_DIR~q\ & !\micro|u_control|estado_actual.FETCH_IR~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \micro|u_control|estado_actual.DECODE~q\,
	datab => \micro|u_control|estado_actual.LOAD_DIR~q\,
	datac => \micro|u_control|estado_actual.FETCH_DIR~q\,
	datad => \micro|u_control|estado_actual.FETCH_IR~q\,
	combout => \micro|u_control|WideOr1~0_combout\);

-- Location: LCCOMB_X27_Y25_N30
\micro|u_control|estado_actual~22\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|u_control|estado_actual~22_combout\ = (!\micro|u_control|WideOr1~0_combout\ & (inicio(7) & ((\micro|u_control|Mux0~0_combout\) # (!\micro|u_control|estado_actual.DECODE~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010001100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \micro|u_control|Mux0~0_combout\,
	datab => \micro|u_control|WideOr1~0_combout\,
	datac => \micro|u_control|estado_actual.DECODE~q\,
	datad => inicio(7),
	combout => \micro|u_control|estado_actual~22_combout\);

-- Location: FF_X27_Y25_N31
\micro|u_control|estado_actual.FETCH_DIR\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \micro|u_control|estado_actual~22_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \micro|u_control|estado_actual.FETCH_DIR~q\);

-- Location: LCCOMB_X27_Y25_N6
\micro|u_control|estado_actual~19\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|u_control|estado_actual~19_combout\ = (!\micro|u_control|estado_actual.FETCH_DIR~q\ & inicio(7))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \micro|u_control|estado_actual.FETCH_DIR~q\,
	datad => inicio(7),
	combout => \micro|u_control|estado_actual~19_combout\);

-- Location: FF_X27_Y25_N7
\micro|u_control|estado_actual.FETCH_IR\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \micro|u_control|estado_actual~19_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \micro|u_control|estado_actual.FETCH_IR~q\);

-- Location: LCCOMB_X23_Y19_N22
\micro|u_ir|instruccion_guardada~9\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|u_ir|instruccion_guardada~9_combout\ = (inicio(7) & ((\micro|u_control|estado_actual.FETCH_IR~q\ & ((\micro|u_rom|Mux15_rtl_0|auto_generated|ram_block1a0~portadataout\))) # (!\micro|u_control|estado_actual.FETCH_IR~q\ & 
-- (\micro|u_ir|instruccion_guardada\(0)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110001000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \micro|u_ir|instruccion_guardada\(0),
	datab => \micro|u_control|estado_actual.FETCH_IR~q\,
	datac => \micro|u_rom|Mux15_rtl_0|auto_generated|ram_block1a0~portadataout\,
	datad => inicio(7),
	combout => \micro|u_ir|instruccion_guardada~9_combout\);

-- Location: FF_X23_Y19_N17
\micro|u_ir|instruccion_guardada[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	asdata => \micro|u_ir|instruccion_guardada~9_combout\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \micro|u_ir|instruccion_guardada\(0));

-- Location: LCCOMB_X23_Y19_N26
\micro|u_interfaz|salida_luz~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|u_interfaz|salida_luz~0_combout\ = (\micro|u_ir|instruccion_guardada\(0) & (\micro|u_interfaz|Mux0~1_combout\ & (\micro|u_ir|instruccion_guardada\(1) & \micro|u_control|estado_actual.EXEC_STORE~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \micro|u_ir|instruccion_guardada\(0),
	datab => \micro|u_interfaz|Mux0~1_combout\,
	datac => \micro|u_ir|instruccion_guardada\(1),
	datad => \micro|u_control|estado_actual.EXEC_STORE~q\,
	combout => \micro|u_interfaz|salida_luz~0_combout\);

-- Location: LCCOMB_X27_Y25_N10
\micro|u_interfaz|salida_luz~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|u_interfaz|salida_luz~1_combout\ = (inicio(7) & ((\micro|u_interfaz|salida_luz~0_combout\ & (\micro|u_banco|registros~44_combout\)) # (!\micro|u_interfaz|salida_luz~0_combout\ & ((\micro|u_interfaz|salida_luz~q\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101100000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \micro|u_interfaz|salida_luz~0_combout\,
	datab => \micro|u_banco|registros~44_combout\,
	datac => \micro|u_interfaz|salida_luz~q\,
	datad => inicio(7),
	combout => \micro|u_interfaz|salida_luz~1_combout\);

-- Location: FF_X27_Y25_N11
\micro|u_interfaz|salida_luz\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \micro|u_interfaz|salida_luz~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \micro|u_interfaz|salida_luz~q\);

-- Location: LCCOMB_X27_Y25_N20
\salida_luz~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \salida_luz~0_combout\ = (\micro|u_interfaz|salida_luz~q\ & inicio(7))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \micro|u_interfaz|salida_luz~q\,
	datad => inicio(7),
	combout => \salida_luz~0_combout\);

-- Location: LCCOMB_X22_Y23_N22
\micro|u_interfaz|salida_ventilacion~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|u_interfaz|salida_ventilacion~0_combout\ = (!\micro|u_ir|instruccion_guardada\(0) & (!\micro|u_ir|instruccion_guardada\(1) & (\micro|u_ir|instruccion_guardada\(2) & \micro|u_control|estado_actual.EXEC_STORE~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \micro|u_ir|instruccion_guardada\(0),
	datab => \micro|u_ir|instruccion_guardada\(1),
	datac => \micro|u_ir|instruccion_guardada\(2),
	datad => \micro|u_control|estado_actual.EXEC_STORE~q\,
	combout => \micro|u_interfaz|salida_ventilacion~0_combout\);

-- Location: LCCOMB_X22_Y23_N20
\micro|u_interfaz|salida_ventilacion~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|u_interfaz|salida_ventilacion~1_combout\ = (\micro|u_interfaz|salida_ventilacion~0_combout\ & (\micro|u_interfaz|Mux0~0_combout\ & !\micro|u_ir|instruccion_guardada\(3)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000100000001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \micro|u_interfaz|salida_ventilacion~0_combout\,
	datab => \micro|u_interfaz|Mux0~0_combout\,
	datac => \micro|u_ir|instruccion_guardada\(3),
	combout => \micro|u_interfaz|salida_ventilacion~1_combout\);

-- Location: LCCOMB_X27_Y25_N14
\micro|u_interfaz|salida_ventilacion~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \micro|u_interfaz|salida_ventilacion~2_combout\ = (inicio(7) & ((\micro|u_interfaz|salida_ventilacion~1_combout\ & (\micro|u_banco|registros~44_combout\)) # (!\micro|u_interfaz|salida_ventilacion~1_combout\ & ((\micro|u_interfaz|salida_ventilacion~q\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101100000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \micro|u_interfaz|salida_ventilacion~1_combout\,
	datab => \micro|u_banco|registros~44_combout\,
	datac => \micro|u_interfaz|salida_ventilacion~q\,
	datad => inicio(7),
	combout => \micro|u_interfaz|salida_ventilacion~2_combout\);

-- Location: FF_X27_Y25_N15
\micro|u_interfaz|salida_ventilacion\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \micro|u_interfaz|salida_ventilacion~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \micro|u_interfaz|salida_ventilacion~q\);

-- Location: LCCOMB_X27_Y25_N8
\salida_ventilacion~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \salida_ventilacion~0_combout\ = (\micro|u_interfaz|salida_ventilacion~q\ & inicio(7))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \micro|u_interfaz|salida_ventilacion~q\,
	datad => inicio(7),
	combout => \salida_ventilacion~0_combout\);

ww_salida_luz <= \salida_luz~output_o\;

ww_salida_ventilacion <= \salida_ventilacion~output_o\;
END structure;


