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

-- DATE "12/07/2026 17:10:39"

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

ENTITY 	top_level IS
    PORT (
	clk : IN std_logic;
	reset : IN std_logic;
	sw_luz : IN std_logic;
	sw_ventilacion : IN std_logic;
	sw_modo : IN std_logic;
	salida_luz : OUT std_logic;
	salida_ventilacion : OUT std_logic
	);
END top_level;

-- Design Ports Information
-- salida_luz	=>  Location: PIN_B13,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- salida_ventilacion	=>  Location: PIN_F13,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- reset	=>  Location: PIN_C13,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- clk	=>  Location: PIN_G2,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- sw_modo	=>  Location: PIN_K18,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- sw_luz	=>  Location: PIN_A14,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- sw_ventilacion	=>  Location: PIN_E12,	 I/O Standard: 2.5 V,	 Current Strength: Default


ARCHITECTURE structure OF top_level IS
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
SIGNAL ww_reset : std_logic;
SIGNAL ww_sw_luz : std_logic;
SIGNAL ww_sw_ventilacion : std_logic;
SIGNAL ww_sw_modo : std_logic;
SIGNAL ww_salida_luz : std_logic;
SIGNAL ww_salida_ventilacion : std_logic;
SIGNAL \u_rom|Mux12_rtl_0|auto_generated|ram_block1a0_PORTAADDR_bus\ : std_logic_vector(7 DOWNTO 0);
SIGNAL \u_rom|Mux12_rtl_0|auto_generated|ram_block1a0_PORTADATAOUT_bus\ : std_logic_vector(17 DOWNTO 0);
SIGNAL \u_ram|memoria_rtl_0|auto_generated|ram_block1a0_PORTADATAIN_bus\ : std_logic_vector(35 DOWNTO 0);
SIGNAL \u_ram|memoria_rtl_0|auto_generated|ram_block1a0_PORTAADDR_bus\ : std_logic_vector(7 DOWNTO 0);
SIGNAL \u_ram|memoria_rtl_0|auto_generated|ram_block1a0_PORTBADDR_bus\ : std_logic_vector(7 DOWNTO 0);
SIGNAL \u_ram|memoria_rtl_0|auto_generated|ram_block1a0_PORTBDATAOUT_bus\ : std_logic_vector(35 DOWNTO 0);
SIGNAL \clk~inputclkctrl_INCLK_bus\ : std_logic_vector(3 DOWNTO 0);
SIGNAL \salida_luz~output_o\ : std_logic;
SIGNAL \salida_ventilacion~output_o\ : std_logic;
SIGNAL \clk~input_o\ : std_logic;
SIGNAL \clk~inputclkctrl_outclk\ : std_logic;
SIGNAL \reset~input_o\ : std_logic;
SIGNAL \u_pc|Add0~0_combout\ : std_logic;
SIGNAL \u_control|estado_actual~20_combout\ : std_logic;
SIGNAL \u_control|estado_actual.DECODE~q\ : std_logic;
SIGNAL \u_pc|Add0~1\ : std_logic;
SIGNAL \u_pc|Add0~3_combout\ : std_logic;
SIGNAL \u_pc|Add0~4\ : std_logic;
SIGNAL \u_pc|Add0~6_combout\ : std_logic;
SIGNAL \u_pc|Add0~7\ : std_logic;
SIGNAL \u_pc|Add0~10\ : std_logic;
SIGNAL \u_pc|Add0~12_combout\ : std_logic;
SIGNAL \u_pc|Add0~13\ : std_logic;
SIGNAL \u_pc|Add0~15_combout\ : std_logic;
SIGNAL \u_pc|Add0~16\ : std_logic;
SIGNAL \u_pc|Add0~18_combout\ : std_logic;
SIGNAL \u_pc|Add0~20_combout\ : std_logic;
SIGNAL \u_pc|direccion[7]~1_combout\ : std_logic;
SIGNAL \u_pc|Add0~19\ : std_logic;
SIGNAL \u_pc|Add0~21_combout\ : std_logic;
SIGNAL \u_pc|Add0~23_combout\ : std_logic;
SIGNAL \u_rom|Mux1~0_combout\ : std_logic;
SIGNAL \u_rom|Mux10~0_combout\ : std_logic;
SIGNAL \u_rom|Mux7~0_combout\ : std_logic;
SIGNAL \u_ir|instruccion_guardada~4_combout\ : std_logic;
SIGNAL \u_pc|Add0~17_combout\ : std_logic;
SIGNAL \u_rom|Mux12_rtl_0|auto_generated|ram_block1a3\ : std_logic;
SIGNAL \u_ir|instruccion_guardada~3_combout\ : std_logic;
SIGNAL \u_pc|Add0~14_combout\ : std_logic;
SIGNAL \u_rom|Mux12_rtl_0|auto_generated|ram_block1a2\ : std_logic;
SIGNAL \u_ir|instruccion_guardada~6_combout\ : std_logic;
SIGNAL \u_ir|instruccion_guardada[3]~feeder_combout\ : std_logic;
SIGNAL \u_pc|Add0~9_combout\ : std_logic;
SIGNAL \u_pc|Add0~11_combout\ : std_logic;
SIGNAL \u_rom|Mux10~1_combout\ : std_logic;
SIGNAL \u_ir|instruccion_guardada~5_combout\ : std_logic;
SIGNAL \u_pc|Add0~8_combout\ : std_logic;
SIGNAL \u_rom|Mux12_rtl_0|auto_generated|ram_block1a1\ : std_logic;
SIGNAL \u_ir|instruccion_guardada~8_combout\ : std_logic;
SIGNAL \u_ir|instruccion_guardada[1]~feeder_combout\ : std_logic;
SIGNAL \u_pc|Add0~5_combout\ : std_logic;
SIGNAL \u_rom|Mux12_rtl_0|auto_generated|ram_block1a6\ : std_logic;
SIGNAL \u_ir|instruccion_guardada~11_combout\ : std_logic;
SIGNAL \u_ir|instruccion_guardada~1_combout\ : std_logic;
SIGNAL \u_rom|Mux1~1_combout\ : std_logic;
SIGNAL \u_rom|instruccion[8]~feeder_combout\ : std_logic;
SIGNAL \u_ir|instruccion_guardada~12_combout\ : std_logic;
SIGNAL \u_control|estado_actual~14_combout\ : std_logic;
SIGNAL \u_rom|Mux12_rtl_0|auto_generated|ram_block1a7\ : std_logic;
SIGNAL \u_ir|instruccion_guardada~10_combout\ : std_logic;
SIGNAL \u_control|estado_actual~24_combout\ : std_logic;
SIGNAL \u_control|estado_actual.EXEC_JMP~q\ : std_logic;
SIGNAL \u_control|estado_actual~23_combout\ : std_logic;
SIGNAL \u_control|estado_actual.EXEC_JZ~q\ : std_logic;
SIGNAL \u_control|estado_actual~17_combout\ : std_logic;
SIGNAL \u_control|estado_actual~25_combout\ : std_logic;
SIGNAL \u_control|estado_actual.EXEC_ALU~q\ : std_logic;
SIGNAL \u_alu|Mux2~0_combout\ : std_logic;
SIGNAL \u_alu|Mux2~4_combout\ : std_logic;
SIGNAL \u_control|estado_actual~18_combout\ : std_logic;
SIGNAL \u_control|estado_actual.EXEC_LDI~q\ : std_logic;
SIGNAL \u_control|estado_actual~21_combout\ : std_logic;
SIGNAL \u_control|estado_actual.LOAD_DIR~q\ : std_logic;
SIGNAL \u_control|estado_actual~16_combout\ : std_logic;
SIGNAL \u_control|estado_actual.LOAD_REG~q\ : std_logic;
SIGNAL \u_control|banco_escribir~0_combout\ : std_logic;
SIGNAL \u_rom|Mux12_rtl_0|auto_generated|ram_block1a4\ : std_logic;
SIGNAL \u_ir|instruccion_guardada~0_combout\ : std_logic;
SIGNAL \u_rom|Mux5~0_combout\ : std_logic;
SIGNAL \u_ir|instruccion_guardada~2_combout\ : std_logic;
SIGNAL \u_banco|registros~47_combout\ : std_logic;
SIGNAL \u_banco|registros~27_q\ : std_logic;
SIGNAL \u_rom|Mux6~0_combout\ : std_logic;
SIGNAL \u_ir|instruccion_guardada~13_combout\ : std_logic;
SIGNAL \u_banco|registros~19feeder_combout\ : std_logic;
SIGNAL \u_banco|registros~48_combout\ : std_logic;
SIGNAL \u_banco|registros~19_q\ : std_logic;
SIGNAL \u_banco|registros~11feeder_combout\ : std_logic;
SIGNAL \u_banco|registros~49_combout\ : std_logic;
SIGNAL \u_banco|registros~11_q\ : std_logic;
SIGNAL \u_banco|registros~45_combout\ : std_logic;
SIGNAL \u_banco|registros~46_combout\ : std_logic;
SIGNAL \u_alu|Mux2~1_combout\ : std_logic;
SIGNAL \u_alu|Mux2~2_combout\ : std_logic;
SIGNAL \u_alu|Mux2~3_combout\ : std_logic;
SIGNAL \u_alu|Add0~0_combout\ : std_logic;
SIGNAL \u_alu|Add0~2_cout\ : std_logic;
SIGNAL \u_alu|Add0~3_combout\ : std_logic;
SIGNAL \u_alu|Mux7~0_combout\ : std_logic;
SIGNAL \u_alu|Mux7~2_combout\ : std_logic;
SIGNAL \u_alu|Mux7~1_combout\ : std_logic;
SIGNAL \u_alu|Mux7~3_combout\ : std_logic;
SIGNAL \u_control|estado_actual~15_combout\ : std_logic;
SIGNAL \u_control|estado_actual.EXEC_STORE~q\ : std_logic;
SIGNAL \u_ram|memoria~24_combout\ : std_logic;
SIGNAL \u_control|sel_dato_banco[1]~0_combout\ : std_logic;
SIGNAL \u_ram|memoria~21_combout\ : std_logic;
SIGNAL \u_ram|memoria_rtl_0_bypass[11]~feeder_combout\ : std_logic;
SIGNAL \u_ram|memoria~20_combout\ : std_logic;
SIGNAL \u_ram|memoria_rtl_0_bypass[7]~feeder_combout\ : std_logic;
SIGNAL \u_ram|memoria~17_combout\ : std_logic;
SIGNAL \u_ram|memoria~18_combout\ : std_logic;
SIGNAL \u_ram|memoria~19_combout\ : std_logic;
SIGNAL \u_ram|memoria~22_combout\ : std_logic;
SIGNAL \u_ram|memoria_rtl_0_bypass[18]~feeder_combout\ : std_logic;
SIGNAL \u_interfaz|LessThan0~0_combout\ : std_logic;
SIGNAL \u_ram|memoria_rtl_0_bypass[22]~feeder_combout\ : std_logic;
SIGNAL \u_ram|memoria_rtl_0|auto_generated|ram_block1a7\ : std_logic;
SIGNAL \u_ram|memoria~31_combout\ : std_logic;
SIGNAL \u_ram|dato_salida[0]~0_combout\ : std_logic;
SIGNAL \Mux0~3_combout\ : std_logic;
SIGNAL \u_control|sel_dato_banco[0]~1_combout\ : std_logic;
SIGNAL \u_banco|registros~50_combout\ : std_logic;
SIGNAL \u_banco|registros~42_q\ : std_logic;
SIGNAL \u_banco|registros~18_q\ : std_logic;
SIGNAL \u_banco|registros~75_combout\ : std_logic;
SIGNAL \u_banco|registros~34feeder_combout\ : std_logic;
SIGNAL \u_banco|registros~34_q\ : std_logic;
SIGNAL \u_banco|registros~76_combout\ : std_logic;
SIGNAL \u_alu|Mux0~0_combout\ : std_logic;
SIGNAL \u_alu|Add0~24_combout\ : std_logic;
SIGNAL \u_banco|registros~41_q\ : std_logic;
SIGNAL \u_banco|registros~25_q\ : std_logic;
SIGNAL \u_banco|registros~17_q\ : std_logic;
SIGNAL \u_banco|registros~71_combout\ : std_logic;
SIGNAL \u_banco|registros~72_combout\ : std_logic;
SIGNAL \u_alu|Add0~21_combout\ : std_logic;
SIGNAL \u_banco|registros~16_q\ : std_logic;
SIGNAL \u_banco|registros~24feeder_combout\ : std_logic;
SIGNAL \u_banco|registros~24_q\ : std_logic;
SIGNAL \u_banco|registros~69_combout\ : std_logic;
SIGNAL \u_banco|registros~32_q\ : std_logic;
SIGNAL \u_banco|registros~70_combout\ : std_logic;
SIGNAL \u_alu|Add0~18_combout\ : std_logic;
SIGNAL \u_banco|registros~39_q\ : std_logic;
SIGNAL \u_banco|registros~23feeder_combout\ : std_logic;
SIGNAL \u_banco|registros~23_q\ : std_logic;
SIGNAL \u_banco|registros~15_q\ : std_logic;
SIGNAL \u_banco|registros~65_combout\ : std_logic;
SIGNAL \u_banco|registros~66_combout\ : std_logic;
SIGNAL \u_alu|Add0~15_combout\ : std_logic;
SIGNAL \u_banco|registros~14_q\ : std_logic;
SIGNAL \u_banco|registros~57_combout\ : std_logic;
SIGNAL \u_banco|registros~30_q\ : std_logic;
SIGNAL \u_banco|registros~38_q\ : std_logic;
SIGNAL \u_banco|registros~58_combout\ : std_logic;
SIGNAL \u_alu|Add0~8_combout\ : std_logic;
SIGNAL \u_banco|registros~37_q\ : std_logic;
SIGNAL \u_banco|registros~13_q\ : std_logic;
SIGNAL \u_banco|registros~21feeder_combout\ : std_logic;
SIGNAL \u_banco|registros~21_q\ : std_logic;
SIGNAL \u_banco|registros~61_combout\ : std_logic;
SIGNAL \u_banco|registros~62_combout\ : std_logic;
SIGNAL \u_alu|Add0~9_combout\ : std_logic;
SIGNAL \u_banco|registros~28_q\ : std_logic;
SIGNAL \u_banco|registros~36_q\ : std_logic;
SIGNAL \u_banco|registros~12feeder_combout\ : std_logic;
SIGNAL \u_banco|registros~12_q\ : std_logic;
SIGNAL \u_banco|registros~53_combout\ : std_logic;
SIGNAL \u_banco|registros~54_combout\ : std_logic;
SIGNAL \u_alu|Add0~5_combout\ : std_logic;
SIGNAL \u_alu|Add0~4\ : std_logic;
SIGNAL \u_alu|Add0~7\ : std_logic;
SIGNAL \u_alu|Add0~11\ : std_logic;
SIGNAL \u_alu|Add0~13\ : std_logic;
SIGNAL \u_alu|Add0~17\ : std_logic;
SIGNAL \u_alu|Add0~20\ : std_logic;
SIGNAL \u_alu|Add0~23\ : std_logic;
SIGNAL \u_alu|Add0~25_combout\ : std_logic;
SIGNAL \u_alu|Mux0~1_combout\ : std_logic;
SIGNAL \u_alu|Mux0~2_combout\ : std_logic;
SIGNAL \u_alu|Mux0~3_combout\ : std_logic;
SIGNAL \Mux0~2_combout\ : std_logic;
SIGNAL \u_banco|registros~26feeder_combout\ : std_logic;
SIGNAL \u_banco|registros~26_q\ : std_logic;
SIGNAL \u_banco|registros~77_combout\ : std_logic;
SIGNAL \u_banco|registros~78_combout\ : std_logic;
SIGNAL \u_ram|memoria_rtl_0|auto_generated|ram_block1a6\ : std_logic;
SIGNAL \u_ram|memoria~30_combout\ : std_logic;
SIGNAL \Mux1~3_combout\ : std_logic;
SIGNAL \u_alu|Mux1~0_combout\ : std_logic;
SIGNAL \u_alu|Add0~22_combout\ : std_logic;
SIGNAL \u_alu|Mux1~1_combout\ : std_logic;
SIGNAL \u_alu|Mux1~2_combout\ : std_logic;
SIGNAL \u_alu|Mux1~3_combout\ : std_logic;
SIGNAL \Mux1~2_combout\ : std_logic;
SIGNAL \u_banco|registros~33_q\ : std_logic;
SIGNAL \u_banco|registros~73_combout\ : std_logic;
SIGNAL \u_banco|registros~74_combout\ : std_logic;
SIGNAL \u_ram|memoria_rtl_0|auto_generated|ram_block1a5\ : std_logic;
SIGNAL \u_ram|memoria~29_combout\ : std_logic;
SIGNAL \Mux2~3_combout\ : std_logic;
SIGNAL \u_alu|Add0~19_combout\ : std_logic;
SIGNAL \u_alu|Mux2~5_combout\ : std_logic;
SIGNAL \u_alu|Mux2~7_combout\ : std_logic;
SIGNAL \u_alu|Mux2~6_combout\ : std_logic;
SIGNAL \u_alu|Mux2~8_combout\ : std_logic;
SIGNAL \Mux2~2_combout\ : std_logic;
SIGNAL \u_banco|registros~40_q\ : std_logic;
SIGNAL \u_banco|registros~67_combout\ : std_logic;
SIGNAL \u_banco|registros~68_combout\ : std_logic;
SIGNAL \u_ram|memoria_rtl_0|auto_generated|ram_block1a4\ : std_logic;
SIGNAL \u_ram|memoria~28_combout\ : std_logic;
SIGNAL \Mux3~3_combout\ : std_logic;
SIGNAL \u_alu|Add0~16_combout\ : std_logic;
SIGNAL \u_alu|Mux3~0_combout\ : std_logic;
SIGNAL \u_alu|Mux3~2_combout\ : std_logic;
SIGNAL \u_alu|Mux3~1_combout\ : std_logic;
SIGNAL \u_alu|Mux3~3_combout\ : std_logic;
SIGNAL \Mux3~2_combout\ : std_logic;
SIGNAL \u_banco|registros~31_q\ : std_logic;
SIGNAL \u_banco|registros~63_combout\ : std_logic;
SIGNAL \u_banco|registros~64_combout\ : std_logic;
SIGNAL \u_ram|memoria_rtl_0|auto_generated|ram_block1a2\ : std_logic;
SIGNAL \u_ram|memoria~27_combout\ : std_logic;
SIGNAL \Mux5~0_combout\ : std_logic;
SIGNAL \u_alu|Add0~10_combout\ : std_logic;
SIGNAL \u_alu|Mux5~0_combout\ : std_logic;
SIGNAL \u_alu|Mux5~1_combout\ : std_logic;
SIGNAL \u_alu|Mux5~2_combout\ : std_logic;
SIGNAL \u_alu|Mux5~3_combout\ : std_logic;
SIGNAL \Mux5~1_combout\ : std_logic;
SIGNAL \u_banco|registros~29_q\ : std_logic;
SIGNAL \u_banco|registros~59_combout\ : std_logic;
SIGNAL \u_banco|registros~60_combout\ : std_logic;
SIGNAL \u_ram|memoria_rtl_0|auto_generated|ram_block1a1\ : std_logic;
SIGNAL \u_ram|memoria~25_combout\ : std_logic;
SIGNAL \Mux6~0_combout\ : std_logic;
SIGNAL \u_alu|Add0~6_combout\ : std_logic;
SIGNAL \u_alu|Mux6~0_combout\ : std_logic;
SIGNAL \u_alu|Mux6~2_combout\ : std_logic;
SIGNAL \u_alu|Mux6~1_combout\ : std_logic;
SIGNAL \u_alu|Mux6~3_combout\ : std_logic;
SIGNAL \Mux6~1_combout\ : std_logic;
SIGNAL \u_banco|registros~20feeder_combout\ : std_logic;
SIGNAL \u_banco|registros~20_q\ : std_logic;
SIGNAL \u_banco|registros~51_combout\ : std_logic;
SIGNAL \u_banco|registros~52_combout\ : std_logic;
SIGNAL \u_ram|memoria_rtl_0|auto_generated|ram_block1a3\ : std_logic;
SIGNAL \u_ram|memoria_rtl_0_bypass[20]~feeder_combout\ : std_logic;
SIGNAL \u_ram|memoria~26_combout\ : std_logic;
SIGNAL \Mux4~0_combout\ : std_logic;
SIGNAL \u_alu|Mux4~2_combout\ : std_logic;
SIGNAL \Mux4~1_combout\ : std_logic;
SIGNAL \u_banco|registros~22feeder_combout\ : std_logic;
SIGNAL \u_banco|registros~22_q\ : std_logic;
SIGNAL \u_banco|registros~55_combout\ : std_logic;
SIGNAL \u_banco|registros~56_combout\ : std_logic;
SIGNAL \u_alu|resultado_alu~0_combout\ : std_logic;
SIGNAL \u_alu|Add0~12_combout\ : std_logic;
SIGNAL \u_alu|Add0~14_combout\ : std_logic;
SIGNAL \u_alu|Mux4~0_combout\ : std_logic;
SIGNAL \u_alu|Mux4~1_combout\ : std_logic;
SIGNAL \bandera_z~2_combout\ : std_logic;
SIGNAL \bandera_z~3_combout\ : std_logic;
SIGNAL \bandera_z~4_combout\ : std_logic;
SIGNAL \bandera_z~5_combout\ : std_logic;
SIGNAL \bandera_z~q\ : std_logic;
SIGNAL \u_pc|direccion[7]~0_combout\ : std_logic;
SIGNAL \u_pc|Add0~2_combout\ : std_logic;
SIGNAL \u_rom|Mux12_rtl_0|auto_generated|ram_block1a5\ : std_logic;
SIGNAL \u_ir|instruccion_guardada~9_combout\ : std_logic;
SIGNAL \u_control|Mux0~0_combout\ : std_logic;
SIGNAL \u_control|WideOr1~0_combout\ : std_logic;
SIGNAL \u_control|estado_actual~22_combout\ : std_logic;
SIGNAL \u_control|estado_actual.FETCH_DIR~q\ : std_logic;
SIGNAL \u_control|estado_actual~19_combout\ : std_logic;
SIGNAL \u_control|estado_actual.FETCH_IR~q\ : std_logic;
SIGNAL \u_rom|Mux12_rtl_0|auto_generated|ram_block1a0~portadataout\ : std_logic;
SIGNAL \u_ir|instruccion_guardada~7_combout\ : std_logic;
SIGNAL \u_ir|instruccion_guardada[0]~feeder_combout\ : std_logic;
SIGNAL \u_ram|memoria_rtl_0_bypass[17]~feeder_combout\ : std_logic;
SIGNAL \u_ram|memoria_rtl_0|auto_generated|ram_block1a0~portbdataout\ : std_logic;
SIGNAL \u_ram|memoria~23_combout\ : std_logic;
SIGNAL \u_interfaz|lectura_puerto~0_combout\ : std_logic;
SIGNAL \sw_luz~input_o\ : std_logic;
SIGNAL \u_interfaz|sw_etapa_1~1_combout\ : std_logic;
SIGNAL \u_interfaz|sw_etapa_2~1_combout\ : std_logic;
SIGNAL \sw_ventilacion~input_o\ : std_logic;
SIGNAL \u_interfaz|sw_etapa_1~2_combout\ : std_logic;
SIGNAL \u_interfaz|sw_etapa_2~2_combout\ : std_logic;
SIGNAL \u_interfaz|lectura_puerto~1_combout\ : std_logic;
SIGNAL \sw_modo~input_o\ : std_logic;
SIGNAL \u_interfaz|sw_etapa_1~0_combout\ : std_logic;
SIGNAL \u_interfaz|sw_etapa_2~0_combout\ : std_logic;
SIGNAL \u_interfaz|Mux0~0_combout\ : std_logic;
SIGNAL \u_interfaz|lectura_puerto~2_combout\ : std_logic;
SIGNAL \u_interfaz|lectura_puerto~3_combout\ : std_logic;
SIGNAL \Mux7~2_combout\ : std_logic;
SIGNAL \Mux7~3_combout\ : std_logic;
SIGNAL \Mux7~4_combout\ : std_logic;
SIGNAL \u_banco|registros~35_q\ : std_logic;
SIGNAL \u_banco|registros~43_combout\ : std_logic;
SIGNAL \u_banco|registros~44_combout\ : std_logic;
SIGNAL \u_interfaz|salida_luz~0_combout\ : std_logic;
SIGNAL \u_interfaz|salida_luz~1_combout\ : std_logic;
SIGNAL \u_interfaz|salida_luz~q\ : std_logic;
SIGNAL \u_interfaz|salida_ventilacion~0_combout\ : std_logic;
SIGNAL \u_interfaz|salida_ventilacion~1_combout\ : std_logic;
SIGNAL \u_interfaz|salida_ventilacion~2_combout\ : std_logic;
SIGNAL \u_interfaz|salida_ventilacion~q\ : std_logic;
SIGNAL \u_ir|instruccion_guardada\ : std_logic_vector(15 DOWNTO 0);
SIGNAL \u_interfaz|sw_etapa_1\ : std_logic_vector(2 DOWNTO 0);
SIGNAL \u_ram|memoria_rtl_0_bypass\ : std_logic_vector(0 TO 24);
SIGNAL \u_interfaz|sw_etapa_2\ : std_logic_vector(2 DOWNTO 0);
SIGNAL \u_ram|dato_salida\ : std_logic_vector(7 DOWNTO 0);
SIGNAL \u_interfaz|lectura_puerto\ : std_logic_vector(7 DOWNTO 0);
SIGNAL \u_rom|instruccion\ : std_logic_vector(15 DOWNTO 0);
SIGNAL \u_pc|direccion\ : std_logic_vector(7 DOWNTO 0);

BEGIN

ww_clk <= clk;
ww_reset <= reset;
ww_sw_luz <= sw_luz;
ww_sw_ventilacion <= sw_ventilacion;
ww_sw_modo <= sw_modo;
salida_luz <= ww_salida_luz;
salida_ventilacion <= ww_salida_ventilacion;
ww_devoe <= devoe;
ww_devclrn <= devclrn;
ww_devpor <= devpor;

\u_rom|Mux12_rtl_0|auto_generated|ram_block1a0_PORTAADDR_bus\ <= (\u_pc|direccion\(7) & \u_pc|direccion\(6) & \u_pc|direccion\(5) & \u_pc|direccion\(4) & \u_pc|direccion\(3) & \u_pc|direccion\(2) & \u_pc|direccion\(1) & \u_pc|direccion\(0)
);

\u_rom|Mux12_rtl_0|auto_generated|ram_block1a0~portadataout\ <= \u_rom|Mux12_rtl_0|auto_generated|ram_block1a0_PORTADATAOUT_bus\(0);
\u_rom|Mux12_rtl_0|auto_generated|ram_block1a1\ <= \u_rom|Mux12_rtl_0|auto_generated|ram_block1a0_PORTADATAOUT_bus\(1);
\u_rom|Mux12_rtl_0|auto_generated|ram_block1a2\ <= \u_rom|Mux12_rtl_0|auto_generated|ram_block1a0_PORTADATAOUT_bus\(2);
\u_rom|Mux12_rtl_0|auto_generated|ram_block1a3\ <= \u_rom|Mux12_rtl_0|auto_generated|ram_block1a0_PORTADATAOUT_bus\(3);
\u_rom|Mux12_rtl_0|auto_generated|ram_block1a4\ <= \u_rom|Mux12_rtl_0|auto_generated|ram_block1a0_PORTADATAOUT_bus\(4);
\u_rom|Mux12_rtl_0|auto_generated|ram_block1a5\ <= \u_rom|Mux12_rtl_0|auto_generated|ram_block1a0_PORTADATAOUT_bus\(5);
\u_rom|Mux12_rtl_0|auto_generated|ram_block1a6\ <= \u_rom|Mux12_rtl_0|auto_generated|ram_block1a0_PORTADATAOUT_bus\(6);
\u_rom|Mux12_rtl_0|auto_generated|ram_block1a7\ <= \u_rom|Mux12_rtl_0|auto_generated|ram_block1a0_PORTADATAOUT_bus\(7);

\u_ram|memoria_rtl_0|auto_generated|ram_block1a0_PORTADATAIN_bus\ <= (gnd & gnd & gnd & gnd & gnd & gnd & gnd & gnd & gnd & gnd & gnd & gnd & gnd & gnd & gnd & gnd & gnd & gnd & gnd & gnd & gnd & gnd & gnd & gnd & gnd & gnd & gnd & gnd & 
\u_banco|registros~78_combout\ & \u_banco|registros~74_combout\ & \u_banco|registros~68_combout\ & \u_banco|registros~64_combout\ & \u_banco|registros~56_combout\ & \u_banco|registros~60_combout\ & \u_banco|registros~52_combout\ & 
\u_banco|registros~44_combout\);

\u_ram|memoria_rtl_0|auto_generated|ram_block1a0_PORTAADDR_bus\ <= (\u_ir|instruccion_guardada\(5) & \u_ir|instruccion_guardada\(5) & \u_ir|instruccion_guardada\(5) & \u_ir|instruccion_guardada\(4) & \u_ir|instruccion_guardada\(3) & 
\u_ir|instruccion_guardada\(2) & \u_ir|instruccion_guardada\(1) & \u_ir|instruccion_guardada\(0));

\u_ram|memoria_rtl_0|auto_generated|ram_block1a0_PORTBADDR_bus\ <= (\u_ir|instruccion_guardada~4_combout\ & \u_ir|instruccion_guardada~4_combout\ & \u_ir|instruccion_guardada~4_combout\ & \u_ir|instruccion_guardada~3_combout\ & 
\u_ir|instruccion_guardada~6_combout\ & \u_ir|instruccion_guardada~5_combout\ & \u_ir|instruccion_guardada~8_combout\ & \u_ir|instruccion_guardada~7_combout\);

\u_ram|memoria_rtl_0|auto_generated|ram_block1a0~portbdataout\ <= \u_ram|memoria_rtl_0|auto_generated|ram_block1a0_PORTBDATAOUT_bus\(0);
\u_ram|memoria_rtl_0|auto_generated|ram_block1a1\ <= \u_ram|memoria_rtl_0|auto_generated|ram_block1a0_PORTBDATAOUT_bus\(1);
\u_ram|memoria_rtl_0|auto_generated|ram_block1a2\ <= \u_ram|memoria_rtl_0|auto_generated|ram_block1a0_PORTBDATAOUT_bus\(2);
\u_ram|memoria_rtl_0|auto_generated|ram_block1a3\ <= \u_ram|memoria_rtl_0|auto_generated|ram_block1a0_PORTBDATAOUT_bus\(3);
\u_ram|memoria_rtl_0|auto_generated|ram_block1a4\ <= \u_ram|memoria_rtl_0|auto_generated|ram_block1a0_PORTBDATAOUT_bus\(4);
\u_ram|memoria_rtl_0|auto_generated|ram_block1a5\ <= \u_ram|memoria_rtl_0|auto_generated|ram_block1a0_PORTBDATAOUT_bus\(5);
\u_ram|memoria_rtl_0|auto_generated|ram_block1a6\ <= \u_ram|memoria_rtl_0|auto_generated|ram_block1a0_PORTBDATAOUT_bus\(6);
\u_ram|memoria_rtl_0|auto_generated|ram_block1a7\ <= \u_ram|memoria_rtl_0|auto_generated|ram_block1a0_PORTBDATAOUT_bus\(7);

\clk~inputclkctrl_INCLK_bus\ <= (vcc & vcc & vcc & \clk~input_o\);

-- Location: IOOBUF_X21_Y29_N9
\salida_luz~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \u_interfaz|salida_luz~q\,
	devoe => ww_devoe,
	o => \salida_luz~output_o\);

-- Location: IOOBUF_X26_Y29_N16
\salida_ventilacion~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \u_interfaz|salida_ventilacion~q\,
	devoe => ww_devoe,
	o => \salida_ventilacion~output_o\);

-- Location: IOIBUF_X0_Y14_N1
\clk~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_clk,
	o => \clk~input_o\);

-- Location: CLKCTRL_G4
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

-- Location: IOIBUF_X23_Y29_N1
\reset~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_reset,
	o => \reset~input_o\);

-- Location: LCCOMB_X24_Y21_N12
\u_pc|Add0~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_pc|Add0~0_combout\ = \u_pc|direccion\(0) $ (VCC)
-- \u_pc|Add0~1\ = CARRY(\u_pc|direccion\(0))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001111001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \u_pc|direccion\(0),
	datad => VCC,
	combout => \u_pc|Add0~0_combout\,
	cout => \u_pc|Add0~1\);

-- Location: LCCOMB_X23_Y20_N16
\u_control|estado_actual~20\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_control|estado_actual~20_combout\ = (\u_control|estado_actual.FETCH_IR~q\ & !\reset~input_o\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_control|estado_actual.FETCH_IR~q\,
	datad => \reset~input_o\,
	combout => \u_control|estado_actual~20_combout\);

-- Location: FF_X23_Y20_N17
\u_control|estado_actual.DECODE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_control|estado_actual~20_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_control|estado_actual.DECODE~q\);

-- Location: LCCOMB_X24_Y21_N14
\u_pc|Add0~3\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_pc|Add0~3_combout\ = (\u_pc|direccion\(1) & (!\u_pc|Add0~1\)) # (!\u_pc|direccion\(1) & ((\u_pc|Add0~1\) # (GND)))
-- \u_pc|Add0~4\ = CARRY((!\u_pc|Add0~1\) # (!\u_pc|direccion\(1)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \u_pc|direccion\(1),
	datad => VCC,
	cin => \u_pc|Add0~1\,
	combout => \u_pc|Add0~3_combout\,
	cout => \u_pc|Add0~4\);

-- Location: LCCOMB_X24_Y21_N16
\u_pc|Add0~6\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_pc|Add0~6_combout\ = (\u_pc|direccion\(2) & (\u_pc|Add0~4\ $ (GND))) # (!\u_pc|direccion\(2) & (!\u_pc|Add0~4\ & VCC))
-- \u_pc|Add0~7\ = CARRY((\u_pc|direccion\(2) & !\u_pc|Add0~4\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \u_pc|direccion\(2),
	datad => VCC,
	cin => \u_pc|Add0~4\,
	combout => \u_pc|Add0~6_combout\,
	cout => \u_pc|Add0~7\);

-- Location: LCCOMB_X24_Y21_N18
\u_pc|Add0~9\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_pc|Add0~9_combout\ = (\u_pc|direccion\(3) & (!\u_pc|Add0~7\)) # (!\u_pc|direccion\(3) & ((\u_pc|Add0~7\) # (GND)))
-- \u_pc|Add0~10\ = CARRY((!\u_pc|Add0~7\) # (!\u_pc|direccion\(3)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \u_pc|direccion\(3),
	datad => VCC,
	cin => \u_pc|Add0~7\,
	combout => \u_pc|Add0~9_combout\,
	cout => \u_pc|Add0~10\);

-- Location: LCCOMB_X24_Y21_N20
\u_pc|Add0~12\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_pc|Add0~12_combout\ = (\u_pc|direccion\(4) & (\u_pc|Add0~10\ $ (GND))) # (!\u_pc|direccion\(4) & (!\u_pc|Add0~10\ & VCC))
-- \u_pc|Add0~13\ = CARRY((\u_pc|direccion\(4) & !\u_pc|Add0~10\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \u_pc|direccion\(4),
	datad => VCC,
	cin => \u_pc|Add0~10\,
	combout => \u_pc|Add0~12_combout\,
	cout => \u_pc|Add0~13\);

-- Location: LCCOMB_X24_Y21_N22
\u_pc|Add0~15\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_pc|Add0~15_combout\ = (\u_pc|direccion\(5) & (!\u_pc|Add0~13\)) # (!\u_pc|direccion\(5) & ((\u_pc|Add0~13\) # (GND)))
-- \u_pc|Add0~16\ = CARRY((!\u_pc|Add0~13\) # (!\u_pc|direccion\(5)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \u_pc|direccion\(5),
	datad => VCC,
	cin => \u_pc|Add0~13\,
	combout => \u_pc|Add0~15_combout\,
	cout => \u_pc|Add0~16\);

-- Location: LCCOMB_X24_Y21_N24
\u_pc|Add0~18\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_pc|Add0~18_combout\ = (\u_pc|direccion\(6) & (\u_pc|Add0~16\ $ (GND))) # (!\u_pc|direccion\(6) & (!\u_pc|Add0~16\ & VCC))
-- \u_pc|Add0~19\ = CARRY((\u_pc|direccion\(6) & !\u_pc|Add0~16\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \u_pc|direccion\(6),
	datad => VCC,
	cin => \u_pc|Add0~16\,
	combout => \u_pc|Add0~18_combout\,
	cout => \u_pc|Add0~19\);

-- Location: LCCOMB_X24_Y21_N28
\u_pc|Add0~20\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_pc|Add0~20_combout\ = (\reset~input_o\ & (\u_pc|Add0~18_combout\)) # (!\reset~input_o\ & ((\u_pc|direccion[7]~0_combout\ & (\u_pc|Add0~18_combout\)) # (!\u_pc|direccion[7]~0_combout\ & ((\u_ir|instruccion_guardada\(5))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110111001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reset~input_o\,
	datab => \u_pc|Add0~18_combout\,
	datac => \u_pc|direccion[7]~0_combout\,
	datad => \u_ir|instruccion_guardada\(5),
	combout => \u_pc|Add0~20_combout\);

-- Location: LCCOMB_X23_Y20_N0
\u_pc|direccion[7]~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_pc|direccion[7]~1_combout\ = (\u_control|estado_actual.FETCH_IR~q\) # ((\reset~input_o\) # (!\u_pc|direccion[7]~0_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111110111011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_control|estado_actual.FETCH_IR~q\,
	datab => \u_pc|direccion[7]~0_combout\,
	datad => \reset~input_o\,
	combout => \u_pc|direccion[7]~1_combout\);

-- Location: FF_X24_Y21_N29
\u_pc|direccion[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_pc|Add0~20_combout\,
	sclr => \reset~input_o\,
	ena => \u_pc|direccion[7]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_pc|direccion\(6));

-- Location: LCCOMB_X24_Y21_N26
\u_pc|Add0~21\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_pc|Add0~21_combout\ = \u_pc|Add0~19\ $ (\u_pc|direccion\(7))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111111110000",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datad => \u_pc|direccion\(7),
	cin => \u_pc|Add0~19\,
	combout => \u_pc|Add0~21_combout\);

-- Location: LCCOMB_X24_Y21_N2
\u_pc|Add0~23\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_pc|Add0~23_combout\ = (\reset~input_o\ & (((\u_pc|Add0~21_combout\)))) # (!\reset~input_o\ & ((\u_pc|direccion[7]~0_combout\ & (\u_pc|Add0~21_combout\)) # (!\u_pc|direccion[7]~0_combout\ & ((\u_ir|instruccion_guardada\(5))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000111100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reset~input_o\,
	datab => \u_pc|direccion[7]~0_combout\,
	datac => \u_pc|Add0~21_combout\,
	datad => \u_ir|instruccion_guardada\(5),
	combout => \u_pc|Add0~23_combout\);

-- Location: FF_X24_Y21_N3
\u_pc|direccion[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_pc|Add0~23_combout\,
	sclr => \reset~input_o\,
	ena => \u_pc|direccion[7]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_pc|direccion\(7));

-- Location: LCCOMB_X26_Y21_N30
\u_rom|Mux1~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_rom|Mux1~0_combout\ = (!\u_pc|direccion\(6) & (!\u_pc|direccion\(5) & (!\u_pc|direccion\(7) & !\u_pc|direccion\(4))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_pc|direccion\(6),
	datab => \u_pc|direccion\(5),
	datac => \u_pc|direccion\(7),
	datad => \u_pc|direccion\(4),
	combout => \u_rom|Mux1~0_combout\);

-- Location: LCCOMB_X24_Y20_N12
\u_rom|Mux10~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_rom|Mux10~0_combout\ = (!\u_pc|direccion\(0) & !\u_pc|direccion\(2))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001000100010001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_pc|direccion\(0),
	datab => \u_pc|direccion\(2),
	combout => \u_rom|Mux10~0_combout\);

-- Location: LCCOMB_X24_Y20_N4
\u_rom|Mux7~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_rom|Mux7~0_combout\ = (\u_pc|direccion\(3) & (\u_pc|direccion\(1) & (\u_rom|Mux1~0_combout\ & \u_rom|Mux10~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_pc|direccion\(3),
	datab => \u_pc|direccion\(1),
	datac => \u_rom|Mux1~0_combout\,
	datad => \u_rom|Mux10~0_combout\,
	combout => \u_rom|Mux7~0_combout\);

-- Location: FF_X24_Y20_N5
\u_rom|instruccion[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_rom|Mux7~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_rom|instruccion\(5));

-- Location: LCCOMB_X26_Y20_N8
\u_ir|instruccion_guardada~4\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_ir|instruccion_guardada~4_combout\ = (!\reset~input_o\ & ((\u_control|estado_actual.FETCH_IR~q\ & (\u_rom|instruccion\(5))) # (!\u_control|estado_actual.FETCH_IR~q\ & ((\u_ir|instruccion_guardada\(5))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100010101000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reset~input_o\,
	datab => \u_rom|instruccion\(5),
	datac => \u_control|estado_actual.FETCH_IR~q\,
	datad => \u_ir|instruccion_guardada\(5),
	combout => \u_ir|instruccion_guardada~4_combout\);

-- Location: FF_X26_Y20_N21
\u_ir|instruccion_guardada[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	asdata => \u_ir|instruccion_guardada~4_combout\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_ir|instruccion_guardada\(5));

-- Location: LCCOMB_X24_Y21_N6
\u_pc|Add0~17\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_pc|Add0~17_combout\ = (\reset~input_o\ & (((\u_pc|Add0~15_combout\)))) # (!\reset~input_o\ & ((\u_pc|direccion[7]~0_combout\ & (\u_pc|Add0~15_combout\)) # (!\u_pc|direccion[7]~0_combout\ & ((\u_ir|instruccion_guardada\(5))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000111100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reset~input_o\,
	datab => \u_pc|direccion[7]~0_combout\,
	datac => \u_pc|Add0~15_combout\,
	datad => \u_ir|instruccion_guardada\(5),
	combout => \u_pc|Add0~17_combout\);

-- Location: FF_X24_Y21_N7
\u_pc|direccion[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_pc|Add0~17_combout\,
	sclr => \reset~input_o\,
	ena => \u_pc|direccion[7]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_pc|direccion\(5));

-- Location: M9K_X25_Y21_N0
\u_rom|Mux12_rtl_0|auto_generated|ram_block1a0\ : cycloneiii_ram_block
-- pragma translate_off
GENERIC MAP (
	mem_init2 => X"0031C00C70031C00C70031C00C70031C00C70031C00C70031C00C70031C00C70031C00C70031C00C70031C00C70031C00C70031C00C70031C00C70031C00C700",
	mem_init1 => X"31C00C70031C00C70031C00C70031C00C70031C00C70031C00C70031C00C70031C00C70031C00C70031C00C70031C00C70031C00C70031C00C70031C00C70031C00C70031C00C70031C00C70031C00C70031C00C70031C00C70031C00C70031C00C70031C00C70031C00C70031C00C70031C00C70031C00C70031C00C70031C00C70031C00C70031C00C70031C00C70031C00C70031C00C70031C00C70031C00C70031C00C70031C00C70031C00C70031C00C70031C00C70031C00C70031C00C70031C00C70031C00C70031C00C70031C00C70031C00C70031C00C70031C00C70031C00C70031C00C70031C00C70031C00C70031C00C70031C00C70031C00C70",
	mem_init0 => X"031C00C70031C00C70031C00C70031C00C70031C00C70031C00C70031C00C70031C00C70031C00C70031C00C70031C00C70031C00C70031C00C70031C00C70031C00C70031C00C70031C00C70031C00C70031C00C70031C00C70031C00C70031C00C70031C00C70031C00C70031C00C70031C00C70031C00C70031C00C70031C00C70031C00C70031C00C70031C00C70031C00C70031C00C70031C00C70031C00C70031C00C70031C00C70031C00C70031C00C70031C00C70031C00C70031C00C70031C00C70031C00C70031C00C70031C00C70031C00C70031C00C70031C00C70031C00C70031C006B0008400C4003940030000D00058001A000000008C0021",
	data_interleave_offset_in_bits => 1,
	data_interleave_width_in_bits => 1,
	init_file => "microcontrolador-risc-vhdl.top_level0.rtl.mif",
	init_file_layout => "port_a",
	logical_ram_name => "rom_programa:u_rom|altsyncram:Mux12_rtl_0|altsyncram_il11:auto_generated|ALTSYNCRAM",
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
	port_a_logical_ram_width => 8,
	port_a_read_during_write_mode => "new_data_with_nbe_read",
	port_a_write_enable_clock => "none",
	port_b_address_width => 8,
	port_b_data_width => 18,
	ram_block_type => "M9K")
-- pragma translate_on
PORT MAP (
	portare => VCC,
	clk0 => \clk~inputclkctrl_outclk\,
	portaaddr => \u_rom|Mux12_rtl_0|auto_generated|ram_block1a0_PORTAADDR_bus\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	portadataout => \u_rom|Mux12_rtl_0|auto_generated|ram_block1a0_PORTADATAOUT_bus\);

-- Location: LCCOMB_X26_Y20_N30
\u_ir|instruccion_guardada~3\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_ir|instruccion_guardada~3_combout\ = (!\reset~input_o\ & ((\u_control|estado_actual.FETCH_IR~q\ & ((\u_rom|Mux12_rtl_0|auto_generated|ram_block1a3\))) # (!\u_control|estado_actual.FETCH_IR~q\ & (\u_ir|instruccion_guardada\(4)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010000010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reset~input_o\,
	datab => \u_control|estado_actual.FETCH_IR~q\,
	datac => \u_ir|instruccion_guardada\(4),
	datad => \u_rom|Mux12_rtl_0|auto_generated|ram_block1a3\,
	combout => \u_ir|instruccion_guardada~3_combout\);

-- Location: FF_X26_Y20_N23
\u_ir|instruccion_guardada[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	asdata => \u_ir|instruccion_guardada~3_combout\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_ir|instruccion_guardada\(4));

-- Location: LCCOMB_X24_Y21_N8
\u_pc|Add0~14\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_pc|Add0~14_combout\ = (\reset~input_o\ & (\u_pc|Add0~12_combout\)) # (!\reset~input_o\ & ((\u_pc|direccion[7]~0_combout\ & (\u_pc|Add0~12_combout\)) # (!\u_pc|direccion[7]~0_combout\ & ((\u_ir|instruccion_guardada\(4))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110111001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reset~input_o\,
	datab => \u_pc|Add0~12_combout\,
	datac => \u_pc|direccion[7]~0_combout\,
	datad => \u_ir|instruccion_guardada\(4),
	combout => \u_pc|Add0~14_combout\);

-- Location: FF_X24_Y21_N9
\u_pc|direccion[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_pc|Add0~14_combout\,
	sclr => \reset~input_o\,
	ena => \u_pc|direccion[7]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_pc|direccion\(4));

-- Location: LCCOMB_X24_Y20_N24
\u_ir|instruccion_guardada~6\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_ir|instruccion_guardada~6_combout\ = (!\reset~input_o\ & ((\u_control|estado_actual.FETCH_IR~q\ & ((\u_rom|Mux12_rtl_0|auto_generated|ram_block1a2\))) # (!\u_control|estado_actual.FETCH_IR~q\ & (\u_ir|instruccion_guardada\(3)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011100010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_ir|instruccion_guardada\(3),
	datab => \u_control|estado_actual.FETCH_IR~q\,
	datac => \u_rom|Mux12_rtl_0|auto_generated|ram_block1a2\,
	datad => \reset~input_o\,
	combout => \u_ir|instruccion_guardada~6_combout\);

-- Location: LCCOMB_X23_Y20_N20
\u_ir|instruccion_guardada[3]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_ir|instruccion_guardada[3]~feeder_combout\ = \u_ir|instruccion_guardada~6_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \u_ir|instruccion_guardada~6_combout\,
	combout => \u_ir|instruccion_guardada[3]~feeder_combout\);

-- Location: FF_X23_Y20_N21
\u_ir|instruccion_guardada[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_ir|instruccion_guardada[3]~feeder_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_ir|instruccion_guardada\(3));

-- Location: LCCOMB_X24_Y21_N30
\u_pc|Add0~11\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_pc|Add0~11_combout\ = (\u_pc|direccion[7]~0_combout\ & (((\u_pc|Add0~9_combout\)))) # (!\u_pc|direccion[7]~0_combout\ & ((\reset~input_o\ & ((\u_pc|Add0~9_combout\))) # (!\reset~input_o\ & (\u_ir|instruccion_guardada\(3)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111000000010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_ir|instruccion_guardada\(3),
	datab => \u_pc|direccion[7]~0_combout\,
	datac => \reset~input_o\,
	datad => \u_pc|Add0~9_combout\,
	combout => \u_pc|Add0~11_combout\);

-- Location: FF_X24_Y21_N31
\u_pc|direccion[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_pc|Add0~11_combout\,
	sclr => \reset~input_o\,
	ena => \u_pc|direccion[7]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_pc|direccion\(3));

-- Location: LCCOMB_X24_Y20_N6
\u_rom|Mux10~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_rom|Mux10~1_combout\ = (!\u_pc|direccion\(3) & (!\u_pc|direccion\(1) & (\u_rom|Mux1~0_combout\ & \u_rom|Mux10~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_pc|direccion\(3),
	datab => \u_pc|direccion\(1),
	datac => \u_rom|Mux1~0_combout\,
	datad => \u_rom|Mux10~0_combout\,
	combout => \u_rom|Mux10~1_combout\);

-- Location: FF_X24_Y20_N7
\u_rom|instruccion[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_rom|Mux10~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_rom|instruccion\(2));

-- Location: LCCOMB_X23_Y20_N22
\u_ir|instruccion_guardada~5\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_ir|instruccion_guardada~5_combout\ = (!\reset~input_o\ & ((\u_control|estado_actual.FETCH_IR~q\ & ((\u_rom|instruccion\(2)))) # (!\u_control|estado_actual.FETCH_IR~q\ & (\u_ir|instruccion_guardada\(2)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010000010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reset~input_o\,
	datab => \u_control|estado_actual.FETCH_IR~q\,
	datac => \u_ir|instruccion_guardada\(2),
	datad => \u_rom|instruccion\(2),
	combout => \u_ir|instruccion_guardada~5_combout\);

-- Location: FF_X23_Y20_N5
\u_ir|instruccion_guardada[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	asdata => \u_ir|instruccion_guardada~5_combout\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_ir|instruccion_guardada\(2));

-- Location: LCCOMB_X24_Y21_N0
\u_pc|Add0~8\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_pc|Add0~8_combout\ = (\reset~input_o\ & (\u_pc|Add0~6_combout\)) # (!\reset~input_o\ & ((\u_pc|direccion[7]~0_combout\ & (\u_pc|Add0~6_combout\)) # (!\u_pc|direccion[7]~0_combout\ & ((\u_ir|instruccion_guardada\(2))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110111001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reset~input_o\,
	datab => \u_pc|Add0~6_combout\,
	datac => \u_pc|direccion[7]~0_combout\,
	datad => \u_ir|instruccion_guardada\(2),
	combout => \u_pc|Add0~8_combout\);

-- Location: FF_X24_Y21_N1
\u_pc|direccion[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_pc|Add0~8_combout\,
	sclr => \reset~input_o\,
	ena => \u_pc|direccion[7]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_pc|direccion\(2));

-- Location: LCCOMB_X22_Y21_N12
\u_ir|instruccion_guardada~8\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_ir|instruccion_guardada~8_combout\ = (!\reset~input_o\ & ((\u_control|estado_actual.FETCH_IR~q\ & ((\u_rom|Mux12_rtl_0|auto_generated|ram_block1a1\))) # (!\u_control|estado_actual.FETCH_IR~q\ & (\u_ir|instruccion_guardada\(1)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011000000100010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_ir|instruccion_guardada\(1),
	datab => \reset~input_o\,
	datac => \u_rom|Mux12_rtl_0|auto_generated|ram_block1a1\,
	datad => \u_control|estado_actual.FETCH_IR~q\,
	combout => \u_ir|instruccion_guardada~8_combout\);

-- Location: LCCOMB_X22_Y21_N6
\u_ir|instruccion_guardada[1]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_ir|instruccion_guardada[1]~feeder_combout\ = \u_ir|instruccion_guardada~8_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \u_ir|instruccion_guardada~8_combout\,
	combout => \u_ir|instruccion_guardada[1]~feeder_combout\);

-- Location: FF_X22_Y21_N7
\u_ir|instruccion_guardada[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_ir|instruccion_guardada[1]~feeder_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_ir|instruccion_guardada\(1));

-- Location: LCCOMB_X24_Y21_N10
\u_pc|Add0~5\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_pc|Add0~5_combout\ = (\reset~input_o\ & (((\u_pc|Add0~3_combout\)))) # (!\reset~input_o\ & ((\u_pc|direccion[7]~0_combout\ & (\u_pc|Add0~3_combout\)) # (!\u_pc|direccion[7]~0_combout\ & ((\u_ir|instruccion_guardada\(1))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000111100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reset~input_o\,
	datab => \u_pc|direccion[7]~0_combout\,
	datac => \u_pc|Add0~3_combout\,
	datad => \u_ir|instruccion_guardada\(1),
	combout => \u_pc|Add0~5_combout\);

-- Location: FF_X24_Y21_N11
\u_pc|direccion[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_pc|Add0~5_combout\,
	sclr => \reset~input_o\,
	ena => \u_pc|direccion[7]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_pc|direccion\(1));

-- Location: LCCOMB_X23_Y22_N24
\u_ir|instruccion_guardada~11\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_ir|instruccion_guardada~11_combout\ = (\u_rom|Mux12_rtl_0|auto_generated|ram_block1a6\ & !\reset~input_o\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \u_rom|Mux12_rtl_0|auto_generated|ram_block1a6\,
	datad => \reset~input_o\,
	combout => \u_ir|instruccion_guardada~11_combout\);

-- Location: LCCOMB_X23_Y22_N12
\u_ir|instruccion_guardada~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_ir|instruccion_guardada~1_combout\ = (\u_control|estado_actual.FETCH_IR~q\) # (\reset~input_o\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \u_control|estado_actual.FETCH_IR~q\,
	datad => \reset~input_o\,
	combout => \u_ir|instruccion_guardada~1_combout\);

-- Location: FF_X23_Y22_N25
\u_ir|instruccion_guardada[13]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_ir|instruccion_guardada~11_combout\,
	ena => \u_ir|instruccion_guardada~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_ir|instruccion_guardada\(13));

-- Location: LCCOMB_X24_Y20_N18
\u_rom|Mux1~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_rom|Mux1~1_combout\ = (!\u_pc|direccion\(0) & (\u_rom|Mux1~0_combout\ & (!\u_pc|direccion\(3) & \u_pc|direccion\(1))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000010000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_pc|direccion\(0),
	datab => \u_rom|Mux1~0_combout\,
	datac => \u_pc|direccion\(3),
	datad => \u_pc|direccion\(1),
	combout => \u_rom|Mux1~1_combout\);

-- Location: LCCOMB_X24_Y20_N8
\u_rom|instruccion[8]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_rom|instruccion[8]~feeder_combout\ = \u_rom|Mux1~1_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \u_rom|Mux1~1_combout\,
	combout => \u_rom|instruccion[8]~feeder_combout\);

-- Location: FF_X24_Y20_N9
\u_rom|instruccion[8]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_rom|instruccion[8]~feeder_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_rom|instruccion\(8));

-- Location: LCCOMB_X23_Y22_N30
\u_ir|instruccion_guardada~12\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_ir|instruccion_guardada~12_combout\ = (\u_rom|instruccion\(8) & !\reset~input_o\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \u_rom|instruccion\(8),
	datad => \reset~input_o\,
	combout => \u_ir|instruccion_guardada~12_combout\);

-- Location: FF_X23_Y22_N31
\u_ir|instruccion_guardada[14]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_ir|instruccion_guardada~12_combout\,
	ena => \u_ir|instruccion_guardada~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_ir|instruccion_guardada\(14));

-- Location: LCCOMB_X22_Y20_N6
\u_control|estado_actual~14\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_control|estado_actual~14_combout\ = (\u_control|estado_actual.DECODE~q\ & (\u_ir|instruccion_guardada\(13) & (!\reset~input_o\ & !\u_ir|instruccion_guardada\(14))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_control|estado_actual.DECODE~q\,
	datab => \u_ir|instruccion_guardada\(13),
	datac => \reset~input_o\,
	datad => \u_ir|instruccion_guardada\(14),
	combout => \u_control|estado_actual~14_combout\);

-- Location: LCCOMB_X23_Y22_N2
\u_ir|instruccion_guardada~10\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_ir|instruccion_guardada~10_combout\ = (!\reset~input_o\ & \u_rom|Mux12_rtl_0|auto_generated|ram_block1a7\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reset~input_o\,
	datad => \u_rom|Mux12_rtl_0|auto_generated|ram_block1a7\,
	combout => \u_ir|instruccion_guardada~10_combout\);

-- Location: FF_X23_Y22_N3
\u_ir|instruccion_guardada[15]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_ir|instruccion_guardada~10_combout\,
	ena => \u_ir|instruccion_guardada~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_ir|instruccion_guardada\(15));

-- Location: LCCOMB_X22_Y20_N14
\u_control|estado_actual~24\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_control|estado_actual~24_combout\ = (\u_control|estado_actual~14_combout\ & (!\u_ir|instruccion_guardada\(12) & \u_ir|instruccion_guardada\(15)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000101000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_control|estado_actual~14_combout\,
	datac => \u_ir|instruccion_guardada\(12),
	datad => \u_ir|instruccion_guardada\(15),
	combout => \u_control|estado_actual~24_combout\);

-- Location: FF_X22_Y20_N15
\u_control|estado_actual.EXEC_JMP\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_control|estado_actual~24_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_control|estado_actual.EXEC_JMP~q\);

-- Location: LCCOMB_X22_Y20_N24
\u_control|estado_actual~23\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_control|estado_actual~23_combout\ = (\u_control|estado_actual~14_combout\ & (\u_ir|instruccion_guardada\(12) & \u_ir|instruccion_guardada\(15)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_control|estado_actual~14_combout\,
	datac => \u_ir|instruccion_guardada\(12),
	datad => \u_ir|instruccion_guardada\(15),
	combout => \u_control|estado_actual~23_combout\);

-- Location: FF_X22_Y20_N25
\u_control|estado_actual.EXEC_JZ\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_control|estado_actual~23_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_control|estado_actual.EXEC_JZ~q\);

-- Location: LCCOMB_X22_Y20_N22
\u_control|estado_actual~17\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_control|estado_actual~17_combout\ = (!\reset~input_o\ & \u_control|estado_actual.DECODE~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \reset~input_o\,
	datad => \u_control|estado_actual.DECODE~q\,
	combout => \u_control|estado_actual~17_combout\);

-- Location: LCCOMB_X22_Y20_N18
\u_control|estado_actual~25\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_control|estado_actual~25_combout\ = (\u_control|estado_actual~17_combout\ & ((\u_ir|instruccion_guardada\(14) & ((!\u_ir|instruccion_guardada\(15)))) # (!\u_ir|instruccion_guardada\(14) & (!\u_ir|instruccion_guardada\(13) & 
-- \u_ir|instruccion_guardada\(15)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000001010001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_control|estado_actual~17_combout\,
	datab => \u_ir|instruccion_guardada\(14),
	datac => \u_ir|instruccion_guardada\(13),
	datad => \u_ir|instruccion_guardada\(15),
	combout => \u_control|estado_actual~25_combout\);

-- Location: FF_X22_Y20_N19
\u_control|estado_actual.EXEC_ALU\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_control|estado_actual~25_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_control|estado_actual.EXEC_ALU~q\);

-- Location: LCCOMB_X22_Y19_N28
\u_alu|Mux2~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_alu|Mux2~0_combout\ = (\u_ir|instruccion_guardada\(15) & (!\u_ir|instruccion_guardada\(14) & (\u_ir|instruccion_guardada\(12) & !\u_ir|instruccion_guardada\(13))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_ir|instruccion_guardada\(15),
	datab => \u_ir|instruccion_guardada\(14),
	datac => \u_ir|instruccion_guardada\(12),
	datad => \u_ir|instruccion_guardada\(13),
	combout => \u_alu|Mux2~0_combout\);

-- Location: LCCOMB_X22_Y20_N20
\u_alu|Mux2~4\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_alu|Mux2~4_combout\ = (!\u_ir|instruccion_guardada\(13) & !\u_ir|instruccion_guardada\(14))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \u_ir|instruccion_guardada\(13),
	datad => \u_ir|instruccion_guardada\(14),
	combout => \u_alu|Mux2~4_combout\);

-- Location: LCCOMB_X22_Y20_N28
\u_control|estado_actual~18\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_control|estado_actual~18_combout\ = (\u_control|estado_actual~17_combout\ & (\u_alu|Mux2~4_combout\ & (\u_ir|instruccion_guardada\(12) & !\u_ir|instruccion_guardada\(15))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000010000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_control|estado_actual~17_combout\,
	datab => \u_alu|Mux2~4_combout\,
	datac => \u_ir|instruccion_guardada\(12),
	datad => \u_ir|instruccion_guardada\(15),
	combout => \u_control|estado_actual~18_combout\);

-- Location: FF_X22_Y20_N29
\u_control|estado_actual.EXEC_LDI\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_control|estado_actual~18_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_control|estado_actual.EXEC_LDI~q\);

-- Location: LCCOMB_X22_Y20_N8
\u_control|estado_actual~21\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_control|estado_actual~21_combout\ = (\u_control|estado_actual~14_combout\ & (!\u_ir|instruccion_guardada\(12) & !\u_ir|instruccion_guardada\(15)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_control|estado_actual~14_combout\,
	datac => \u_ir|instruccion_guardada\(12),
	datad => \u_ir|instruccion_guardada\(15),
	combout => \u_control|estado_actual~21_combout\);

-- Location: FF_X22_Y20_N9
\u_control|estado_actual.LOAD_DIR\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_control|estado_actual~21_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_control|estado_actual.LOAD_DIR~q\);

-- Location: LCCOMB_X22_Y20_N2
\u_control|estado_actual~16\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_control|estado_actual~16_combout\ = (\u_control|estado_actual.LOAD_DIR~q\ & !\reset~input_o\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000110000001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \u_control|estado_actual.LOAD_DIR~q\,
	datac => \reset~input_o\,
	combout => \u_control|estado_actual~16_combout\);

-- Location: FF_X22_Y20_N3
\u_control|estado_actual.LOAD_REG\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_control|estado_actual~16_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_control|estado_actual.LOAD_REG~q\);

-- Location: LCCOMB_X22_Y20_N26
\u_control|banco_escribir~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_control|banco_escribir~0_combout\ = (!\reset~input_o\ & ((\u_control|estado_actual.EXEC_LDI~q\) # ((\u_control|estado_actual.LOAD_REG~q\) # (\u_control|estado_actual.EXEC_ALU~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_control|estado_actual.EXEC_LDI~q\,
	datab => \u_control|estado_actual.LOAD_REG~q\,
	datac => \reset~input_o\,
	datad => \u_control|estado_actual.EXEC_ALU~q\,
	combout => \u_control|banco_escribir~0_combout\);

-- Location: LCCOMB_X22_Y22_N16
\u_ir|instruccion_guardada~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_ir|instruccion_guardada~0_combout\ = (!\reset~input_o\ & \u_rom|Mux12_rtl_0|auto_generated|ram_block1a4\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \reset~input_o\,
	datad => \u_rom|Mux12_rtl_0|auto_generated|ram_block1a4\,
	combout => \u_ir|instruccion_guardada~0_combout\);

-- Location: FF_X22_Y22_N17
\u_ir|instruccion_guardada[11]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_ir|instruccion_guardada~0_combout\,
	ena => \u_ir|instruccion_guardada~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_ir|instruccion_guardada\(11));

-- Location: LCCOMB_X24_Y20_N14
\u_rom|Mux5~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_rom|Mux5~0_combout\ = (\u_pc|direccion\(0) & (\u_rom|Mux1~0_combout\ & (!\u_pc|direccion\(3) & !\u_pc|direccion\(1))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_pc|direccion\(0),
	datab => \u_rom|Mux1~0_combout\,
	datac => \u_pc|direccion\(3),
	datad => \u_pc|direccion\(1),
	combout => \u_rom|Mux5~0_combout\);

-- Location: FF_X24_Y20_N15
\u_rom|instruccion[10]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_rom|Mux5~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_rom|instruccion\(10));

-- Location: LCCOMB_X22_Y22_N28
\u_ir|instruccion_guardada~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_ir|instruccion_guardada~2_combout\ = (!\reset~input_o\ & \u_rom|instruccion\(10))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \reset~input_o\,
	datad => \u_rom|instruccion\(10),
	combout => \u_ir|instruccion_guardada~2_combout\);

-- Location: FF_X22_Y22_N29
\u_ir|instruccion_guardada[10]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_ir|instruccion_guardada~2_combout\,
	ena => \u_ir|instruccion_guardada~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_ir|instruccion_guardada\(10));

-- Location: LCCOMB_X21_Y22_N8
\u_banco|registros~47\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_banco|registros~47_combout\ = (\u_control|banco_escribir~0_combout\ & (\u_ir|instruccion_guardada\(11) & !\u_ir|instruccion_guardada\(10)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000010001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_control|banco_escribir~0_combout\,
	datab => \u_ir|instruccion_guardada\(11),
	datad => \u_ir|instruccion_guardada\(10),
	combout => \u_banco|registros~47_combout\);

-- Location: FF_X22_Y19_N1
\u_banco|registros~27\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	asdata => \Mux7~4_combout\,
	sload => VCC,
	ena => \u_banco|registros~47_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_banco|registros~27_q\);

-- Location: LCCOMB_X24_Y20_N2
\u_rom|Mux6~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_rom|Mux6~0_combout\ = (\u_pc|direccion\(2) & \u_rom|Mux1~1_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \u_pc|direccion\(2),
	datad => \u_rom|Mux1~1_combout\,
	combout => \u_rom|Mux6~0_combout\);

-- Location: FF_X24_Y20_N3
\u_rom|instruccion[9]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_rom|Mux6~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_rom|instruccion\(9));

-- Location: LCCOMB_X23_Y22_N0
\u_ir|instruccion_guardada~13\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_ir|instruccion_guardada~13_combout\ = (!\reset~input_o\ & \u_rom|instruccion\(9))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reset~input_o\,
	datad => \u_rom|instruccion\(9),
	combout => \u_ir|instruccion_guardada~13_combout\);

-- Location: FF_X23_Y22_N1
\u_ir|instruccion_guardada[9]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_ir|instruccion_guardada~13_combout\,
	ena => \u_ir|instruccion_guardada~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_ir|instruccion_guardada\(9));

-- Location: LCCOMB_X22_Y22_N10
\u_banco|registros~19feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_banco|registros~19feeder_combout\ = \Mux7~4_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \Mux7~4_combout\,
	combout => \u_banco|registros~19feeder_combout\);

-- Location: LCCOMB_X21_Y22_N26
\u_banco|registros~48\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_banco|registros~48_combout\ = (\u_control|banco_escribir~0_combout\ & (!\u_ir|instruccion_guardada\(11) & \u_ir|instruccion_guardada\(10)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010001000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_control|banco_escribir~0_combout\,
	datab => \u_ir|instruccion_guardada\(11),
	datad => \u_ir|instruccion_guardada\(10),
	combout => \u_banco|registros~48_combout\);

-- Location: FF_X22_Y22_N11
\u_banco|registros~19\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_banco|registros~19feeder_combout\,
	ena => \u_banco|registros~48_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_banco|registros~19_q\);

-- Location: LCCOMB_X22_Y19_N18
\u_banco|registros~11feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_banco|registros~11feeder_combout\ = \Mux7~4_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \Mux7~4_combout\,
	combout => \u_banco|registros~11feeder_combout\);

-- Location: LCCOMB_X21_Y22_N20
\u_banco|registros~49\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_banco|registros~49_combout\ = (\u_control|banco_escribir~0_combout\ & (!\u_ir|instruccion_guardada\(11) & !\u_ir|instruccion_guardada\(10)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000100010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_control|banco_escribir~0_combout\,
	datab => \u_ir|instruccion_guardada\(11),
	datad => \u_ir|instruccion_guardada\(10),
	combout => \u_banco|registros~49_combout\);

-- Location: FF_X22_Y19_N19
\u_banco|registros~11\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_banco|registros~11feeder_combout\,
	ena => \u_banco|registros~49_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_banco|registros~11_q\);

-- Location: LCCOMB_X22_Y19_N10
\u_banco|registros~45\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_banco|registros~45_combout\ = (\u_ir|instruccion_guardada\(9) & (((\u_ir|instruccion_guardada\(14))))) # (!\u_ir|instruccion_guardada\(9) & ((\u_ir|instruccion_guardada\(14) & (\u_banco|registros~19_q\)) # (!\u_ir|instruccion_guardada\(14) & 
-- ((\u_banco|registros~11_q\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101000001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_banco|registros~19_q\,
	datab => \u_banco|registros~11_q\,
	datac => \u_ir|instruccion_guardada\(9),
	datad => \u_ir|instruccion_guardada\(14),
	combout => \u_banco|registros~45_combout\);

-- Location: LCCOMB_X22_Y19_N12
\u_banco|registros~46\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_banco|registros~46_combout\ = (\u_ir|instruccion_guardada\(9) & ((\u_banco|registros~45_combout\ & ((\u_banco|registros~35_q\))) # (!\u_banco|registros~45_combout\ & (\u_banco|registros~27_q\)))) # (!\u_ir|instruccion_guardada\(9) & 
-- (((\u_banco|registros~45_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100111110100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_banco|registros~27_q\,
	datab => \u_banco|registros~35_q\,
	datac => \u_ir|instruccion_guardada\(9),
	datad => \u_banco|registros~45_combout\,
	combout => \u_banco|registros~46_combout\);

-- Location: LCCOMB_X22_Y19_N30
\u_alu|Mux2~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_alu|Mux2~1_combout\ = (!\u_ir|instruccion_guardada\(15) & (\u_ir|instruccion_guardada\(13) & \u_ir|instruccion_guardada\(14)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100010000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_ir|instruccion_guardada\(15),
	datab => \u_ir|instruccion_guardada\(13),
	datad => \u_ir|instruccion_guardada\(14),
	combout => \u_alu|Mux2~1_combout\);

-- Location: LCCOMB_X23_Y22_N18
\u_alu|Mux2~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_alu|Mux2~2_combout\ = (\u_ir|instruccion_guardada\(15)) # ((\u_ir|instruccion_guardada\(14) & (\u_ir|instruccion_guardada\(12) & \u_ir|instruccion_guardada\(13))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110110011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_ir|instruccion_guardada\(14),
	datab => \u_ir|instruccion_guardada\(15),
	datac => \u_ir|instruccion_guardada\(12),
	datad => \u_ir|instruccion_guardada\(13),
	combout => \u_alu|Mux2~2_combout\);

-- Location: LCCOMB_X22_Y19_N0
\u_alu|Mux2~3\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_alu|Mux2~3_combout\ = (\u_ir|instruccion_guardada\(15) & (!\u_ir|instruccion_guardada\(14) & !\u_ir|instruccion_guardada\(13))) # (!\u_ir|instruccion_guardada\(15) & ((!\u_ir|instruccion_guardada\(13)) # (!\u_ir|instruccion_guardada\(14))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001000101110111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_ir|instruccion_guardada\(15),
	datab => \u_ir|instruccion_guardada\(14),
	datad => \u_ir|instruccion_guardada\(13),
	combout => \u_alu|Mux2~3_combout\);

-- Location: LCCOMB_X23_Y19_N28
\u_alu|Add0~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_alu|Add0~0_combout\ = \u_ir|instruccion_guardada\(12) $ (\u_banco|registros~46_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \u_ir|instruccion_guardada\(12),
	datad => \u_banco|registros~46_combout\,
	combout => \u_alu|Add0~0_combout\);

-- Location: LCCOMB_X23_Y19_N4
\u_alu|Add0~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_alu|Add0~2_cout\ = CARRY(\u_ir|instruccion_guardada\(12))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \u_ir|instruccion_guardada\(12),
	datad => VCC,
	cout => \u_alu|Add0~2_cout\);

-- Location: LCCOMB_X23_Y19_N6
\u_alu|Add0~3\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_alu|Add0~3_combout\ = (\u_banco|registros~44_combout\ & ((\u_alu|Add0~0_combout\ & (\u_alu|Add0~2_cout\ & VCC)) # (!\u_alu|Add0~0_combout\ & (!\u_alu|Add0~2_cout\)))) # (!\u_banco|registros~44_combout\ & ((\u_alu|Add0~0_combout\ & 
-- (!\u_alu|Add0~2_cout\)) # (!\u_alu|Add0~0_combout\ & ((\u_alu|Add0~2_cout\) # (GND)))))
-- \u_alu|Add0~4\ = CARRY((\u_banco|registros~44_combout\ & (!\u_alu|Add0~0_combout\ & !\u_alu|Add0~2_cout\)) # (!\u_banco|registros~44_combout\ & ((!\u_alu|Add0~2_cout\) # (!\u_alu|Add0~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \u_banco|registros~44_combout\,
	datab => \u_alu|Add0~0_combout\,
	datad => VCC,
	cin => \u_alu|Add0~2_cout\,
	combout => \u_alu|Add0~3_combout\,
	cout => \u_alu|Add0~4\);

-- Location: LCCOMB_X22_Y19_N24
\u_alu|Mux7~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_alu|Mux7~0_combout\ = (\u_alu|Mux2~3_combout\ & (((\u_alu|Mux2~2_combout\) # (!\u_alu|Add0~3_combout\)) # (!\u_ir|instruccion_guardada\(14))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100010011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_ir|instruccion_guardada\(14),
	datab => \u_alu|Mux2~3_combout\,
	datac => \u_alu|Mux2~2_combout\,
	datad => \u_alu|Add0~3_combout\,
	combout => \u_alu|Mux7~0_combout\);

-- Location: LCCOMB_X22_Y19_N8
\u_alu|Mux7~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_alu|Mux7~2_combout\ = (\u_alu|Mux2~1_combout\ & (\u_banco|registros~46_combout\ $ (\u_alu|Mux2~2_combout\ $ (\u_alu|Mux7~0_combout\)))) # (!\u_alu|Mux2~1_combout\ & (((\u_alu|Mux2~2_combout\ & \u_alu|Mux7~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011010001001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_banco|registros~46_combout\,
	datab => \u_alu|Mux2~1_combout\,
	datac => \u_alu|Mux2~2_combout\,
	datad => \u_alu|Mux7~0_combout\,
	combout => \u_alu|Mux7~2_combout\);

-- Location: LCCOMB_X22_Y19_N2
\u_alu|Mux7~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_alu|Mux7~1_combout\ = (\u_banco|registros~46_combout\ & (!\u_alu|Mux2~1_combout\ & ((\u_alu|Mux2~2_combout\) # (\u_alu|Mux7~0_combout\)))) # (!\u_banco|registros~46_combout\ & (\u_alu|Mux2~1_combout\ $ (\u_alu|Mux2~2_combout\ $ 
-- (\u_alu|Mux7~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110001100110100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_banco|registros~46_combout\,
	datab => \u_alu|Mux2~1_combout\,
	datac => \u_alu|Mux2~2_combout\,
	datad => \u_alu|Mux7~0_combout\,
	combout => \u_alu|Mux7~1_combout\);

-- Location: LCCOMB_X22_Y19_N22
\u_alu|Mux7~3\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_alu|Mux7~3_combout\ = (\u_alu|Mux2~0_combout\ & (!\u_banco|registros~44_combout\)) # (!\u_alu|Mux2~0_combout\ & (\u_alu|Mux7~1_combout\ $ (((\u_banco|registros~44_combout\) # (!\u_alu|Mux7~2_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001001100111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_alu|Mux2~0_combout\,
	datab => \u_banco|registros~44_combout\,
	datac => \u_alu|Mux7~2_combout\,
	datad => \u_alu|Mux7~1_combout\,
	combout => \u_alu|Mux7~3_combout\);

-- Location: LCCOMB_X22_Y20_N16
\u_control|estado_actual~15\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_control|estado_actual~15_combout\ = (\u_control|estado_actual~14_combout\ & (\u_ir|instruccion_guardada\(12) & !\u_ir|instruccion_guardada\(15)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000010100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_control|estado_actual~14_combout\,
	datac => \u_ir|instruccion_guardada\(12),
	datad => \u_ir|instruccion_guardada\(15),
	combout => \u_control|estado_actual~15_combout\);

-- Location: FF_X22_Y20_N17
\u_control|estado_actual.EXEC_STORE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_control|estado_actual~15_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_control|estado_actual.EXEC_STORE~q\);

-- Location: LCCOMB_X26_Y20_N12
\u_ram|memoria~24\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_ram|memoria~24_combout\ = (!\reset~input_o\ & (\u_control|estado_actual.EXEC_STORE~q\ & ((!\u_ir|instruccion_guardada\(4)) # (!\u_ir|instruccion_guardada\(5)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001010100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reset~input_o\,
	datab => \u_ir|instruccion_guardada\(5),
	datac => \u_ir|instruccion_guardada\(4),
	datad => \u_control|estado_actual.EXEC_STORE~q\,
	combout => \u_ram|memoria~24_combout\);

-- Location: LCCOMB_X22_Y20_N4
\u_control|sel_dato_banco[1]~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_control|sel_dato_banco[1]~0_combout\ = (!\reset~input_o\ & \u_control|estado_actual.LOAD_REG~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \reset~input_o\,
	datad => \u_control|estado_actual.LOAD_REG~q\,
	combout => \u_control|sel_dato_banco[1]~0_combout\);

-- Location: FF_X26_Y21_N7
\u_ram|memoria_rtl_0_bypass[16]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	asdata => \u_ir|instruccion_guardada~4_combout\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_ram|memoria_rtl_0_bypass\(16));

-- Location: FF_X26_Y21_N1
\u_ram|memoria_rtl_0_bypass[15]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	asdata => \u_ir|instruccion_guardada\(5),
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_ram|memoria_rtl_0_bypass\(15));

-- Location: FF_X26_Y21_N29
\u_ram|memoria_rtl_0_bypass[14]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	asdata => \u_ir|instruccion_guardada~4_combout\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_ram|memoria_rtl_0_bypass\(14));

-- Location: FF_X26_Y21_N3
\u_ram|memoria_rtl_0_bypass[13]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	asdata => \u_ir|instruccion_guardada\(5),
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_ram|memoria_rtl_0_bypass\(13));

-- Location: LCCOMB_X26_Y21_N28
\u_ram|memoria~21\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_ram|memoria~21_combout\ = (\u_ram|memoria_rtl_0_bypass\(16) & (\u_ram|memoria_rtl_0_bypass\(15) & (\u_ram|memoria_rtl_0_bypass\(14) $ (!\u_ram|memoria_rtl_0_bypass\(13))))) # (!\u_ram|memoria_rtl_0_bypass\(16) & (!\u_ram|memoria_rtl_0_bypass\(15) & 
-- (\u_ram|memoria_rtl_0_bypass\(14) $ (!\u_ram|memoria_rtl_0_bypass\(13)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001000000001001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_ram|memoria_rtl_0_bypass\(16),
	datab => \u_ram|memoria_rtl_0_bypass\(15),
	datac => \u_ram|memoria_rtl_0_bypass\(14),
	datad => \u_ram|memoria_rtl_0_bypass\(13),
	combout => \u_ram|memoria~21_combout\);

-- Location: LCCOMB_X26_Y20_N6
\u_ram|memoria_rtl_0_bypass[11]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_ram|memoria_rtl_0_bypass[11]~feeder_combout\ = \u_ir|instruccion_guardada\(5)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \u_ir|instruccion_guardada\(5),
	combout => \u_ram|memoria_rtl_0_bypass[11]~feeder_combout\);

-- Location: FF_X26_Y20_N7
\u_ram|memoria_rtl_0_bypass[11]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_ram|memoria_rtl_0_bypass[11]~feeder_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_ram|memoria_rtl_0_bypass\(11));

-- Location: FF_X26_Y20_N29
\u_ram|memoria_rtl_0_bypass[9]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	asdata => \u_ir|instruccion_guardada\(4),
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_ram|memoria_rtl_0_bypass\(9));

-- Location: FF_X26_Y20_N1
\u_ram|memoria_rtl_0_bypass[12]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	asdata => \u_ir|instruccion_guardada~4_combout\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_ram|memoria_rtl_0_bypass\(12));

-- Location: FF_X26_Y20_N31
\u_ram|memoria_rtl_0_bypass[10]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_ir|instruccion_guardada~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_ram|memoria_rtl_0_bypass\(10));

-- Location: LCCOMB_X26_Y20_N0
\u_ram|memoria~20\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_ram|memoria~20_combout\ = (\u_ram|memoria_rtl_0_bypass\(11) & (\u_ram|memoria_rtl_0_bypass\(12) & (\u_ram|memoria_rtl_0_bypass\(9) $ (!\u_ram|memoria_rtl_0_bypass\(10))))) # (!\u_ram|memoria_rtl_0_bypass\(11) & (!\u_ram|memoria_rtl_0_bypass\(12) & 
-- (\u_ram|memoria_rtl_0_bypass\(9) $ (!\u_ram|memoria_rtl_0_bypass\(10)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000010000100001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_ram|memoria_rtl_0_bypass\(11),
	datab => \u_ram|memoria_rtl_0_bypass\(9),
	datac => \u_ram|memoria_rtl_0_bypass\(12),
	datad => \u_ram|memoria_rtl_0_bypass\(10),
	combout => \u_ram|memoria~20_combout\);

-- Location: FF_X26_Y20_N11
\u_ram|memoria_rtl_0_bypass[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	asdata => \u_ram|memoria~24_combout\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_ram|memoria_rtl_0_bypass\(0));

-- Location: FF_X24_Y20_N25
\u_ram|memoria_rtl_0_bypass[8]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_ir|instruccion_guardada~6_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_ram|memoria_rtl_0_bypass\(8));

-- Location: LCCOMB_X23_Y20_N12
\u_ram|memoria_rtl_0_bypass[7]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_ram|memoria_rtl_0_bypass[7]~feeder_combout\ = \u_ir|instruccion_guardada\(3)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \u_ir|instruccion_guardada\(3),
	combout => \u_ram|memoria_rtl_0_bypass[7]~feeder_combout\);

-- Location: FF_X23_Y20_N13
\u_ram|memoria_rtl_0_bypass[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_ram|memoria_rtl_0_bypass[7]~feeder_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_ram|memoria_rtl_0_bypass\(7));

-- Location: FF_X23_Y20_N31
\u_ram|memoria_rtl_0_bypass[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	asdata => \u_ir|instruccion_guardada~5_combout\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_ram|memoria_rtl_0_bypass\(6));

-- Location: FF_X23_Y20_N7
\u_ram|memoria_rtl_0_bypass[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	asdata => \u_ir|instruccion_guardada\(2),
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_ram|memoria_rtl_0_bypass\(5));

-- Location: LCCOMB_X23_Y20_N30
\u_ram|memoria~17\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_ram|memoria~17_combout\ = (\u_ram|memoria_rtl_0_bypass\(8) & (\u_ram|memoria_rtl_0_bypass\(7) & (\u_ram|memoria_rtl_0_bypass\(6) $ (!\u_ram|memoria_rtl_0_bypass\(5))))) # (!\u_ram|memoria_rtl_0_bypass\(8) & (!\u_ram|memoria_rtl_0_bypass\(7) & 
-- (\u_ram|memoria_rtl_0_bypass\(6) $ (!\u_ram|memoria_rtl_0_bypass\(5)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001000000001001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_ram|memoria_rtl_0_bypass\(8),
	datab => \u_ram|memoria_rtl_0_bypass\(7),
	datac => \u_ram|memoria_rtl_0_bypass\(6),
	datad => \u_ram|memoria_rtl_0_bypass\(5),
	combout => \u_ram|memoria~17_combout\);

-- Location: FF_X22_Y21_N17
\u_ram|memoria_rtl_0_bypass[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	asdata => \u_ir|instruccion_guardada\(1),
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_ram|memoria_rtl_0_bypass\(3));

-- Location: FF_X22_Y21_N13
\u_ram|memoria_rtl_0_bypass[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_ir|instruccion_guardada~8_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_ram|memoria_rtl_0_bypass\(4));

-- Location: LCCOMB_X22_Y21_N16
\u_ram|memoria~18\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_ram|memoria~18_combout\ = \u_ram|memoria_rtl_0_bypass\(3) $ (\u_ram|memoria_rtl_0_bypass\(4))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \u_ram|memoria_rtl_0_bypass\(3),
	datad => \u_ram|memoria_rtl_0_bypass\(4),
	combout => \u_ram|memoria~18_combout\);

-- Location: FF_X23_Y20_N29
\u_ram|memoria_rtl_0_bypass[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	asdata => \u_ir|instruccion_guardada\(0),
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_ram|memoria_rtl_0_bypass\(1));

-- Location: FF_X23_Y20_N19
\u_ram|memoria_rtl_0_bypass[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_ir|instruccion_guardada~7_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_ram|memoria_rtl_0_bypass\(2));

-- Location: LCCOMB_X23_Y20_N28
\u_ram|memoria~19\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_ram|memoria~19_combout\ = (\u_ram|memoria~17_combout\ & (!\u_ram|memoria~18_combout\ & (\u_ram|memoria_rtl_0_bypass\(1) $ (!\u_ram|memoria_rtl_0_bypass\(2)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010000000000010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_ram|memoria~17_combout\,
	datab => \u_ram|memoria~18_combout\,
	datac => \u_ram|memoria_rtl_0_bypass\(1),
	datad => \u_ram|memoria_rtl_0_bypass\(2),
	combout => \u_ram|memoria~19_combout\);

-- Location: LCCOMB_X26_Y20_N10
\u_ram|memoria~22\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_ram|memoria~22_combout\ = (\u_ram|memoria~21_combout\ & (\u_ram|memoria~20_combout\ & (\u_ram|memoria_rtl_0_bypass\(0) & \u_ram|memoria~19_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_ram|memoria~21_combout\,
	datab => \u_ram|memoria~20_combout\,
	datac => \u_ram|memoria_rtl_0_bypass\(0),
	datad => \u_ram|memoria~19_combout\,
	combout => \u_ram|memoria~22_combout\);

-- Location: LCCOMB_X24_Y20_N26
\u_ram|memoria_rtl_0_bypass[18]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_ram|memoria_rtl_0_bypass[18]~feeder_combout\ = \u_banco|registros~52_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \u_banco|registros~52_combout\,
	combout => \u_ram|memoria_rtl_0_bypass[18]~feeder_combout\);

-- Location: FF_X24_Y20_N27
\u_ram|memoria_rtl_0_bypass[18]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_ram|memoria_rtl_0_bypass[18]~feeder_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_ram|memoria_rtl_0_bypass\(18));

-- Location: LCCOMB_X26_Y20_N20
\u_interfaz|LessThan0~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_interfaz|LessThan0~0_combout\ = (\u_ir|instruccion_guardada\(4) & \u_ir|instruccion_guardada\(5))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010000010100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_ir|instruccion_guardada\(4),
	datac => \u_ir|instruccion_guardada\(5),
	combout => \u_interfaz|LessThan0~0_combout\);

-- Location: FF_X23_Y20_N25
\u_ram|memoria_rtl_0_bypass[19]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	asdata => \u_banco|registros~60_combout\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_ram|memoria_rtl_0_bypass\(19));

-- Location: FF_X23_Y19_N13
\u_ram|memoria_rtl_0_bypass[21]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	asdata => \u_banco|registros~64_combout\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_ram|memoria_rtl_0_bypass\(21));

-- Location: LCCOMB_X26_Y20_N4
\u_ram|memoria_rtl_0_bypass[22]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_ram|memoria_rtl_0_bypass[22]~feeder_combout\ = \u_banco|registros~68_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \u_banco|registros~68_combout\,
	combout => \u_ram|memoria_rtl_0_bypass[22]~feeder_combout\);

-- Location: FF_X26_Y20_N5
\u_ram|memoria_rtl_0_bypass[22]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_ram|memoria_rtl_0_bypass[22]~feeder_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_ram|memoria_rtl_0_bypass\(22));

-- Location: FF_X23_Y19_N19
\u_ram|memoria_rtl_0_bypass[23]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	asdata => \u_banco|registros~74_combout\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_ram|memoria_rtl_0_bypass\(23));

-- Location: FF_X24_Y20_N13
\u_ram|memoria_rtl_0_bypass[24]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	asdata => \u_banco|registros~78_combout\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_ram|memoria_rtl_0_bypass\(24));

-- Location: M9K_X25_Y20_N0
\u_ram|memoria_rtl_0|auto_generated|ram_block1a0\ : cycloneiii_ram_block
-- pragma translate_off
GENERIC MAP (
	data_interleave_offset_in_bits => 1,
	data_interleave_width_in_bits => 1,
	logical_ram_name => "ram_datos:u_ram|altsyncram:memoria_rtl_0|altsyncram_jrg1:auto_generated|ALTSYNCRAM",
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
	portawe => \u_ram|memoria~24_combout\,
	portbre => VCC,
	clk0 => \clk~inputclkctrl_outclk\,
	portadatain => \u_ram|memoria_rtl_0|auto_generated|ram_block1a0_PORTADATAIN_bus\,
	portaaddr => \u_ram|memoria_rtl_0|auto_generated|ram_block1a0_PORTAADDR_bus\,
	portbaddr => \u_ram|memoria_rtl_0|auto_generated|ram_block1a0_PORTBADDR_bus\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	portbdataout => \u_ram|memoria_rtl_0|auto_generated|ram_block1a0_PORTBDATAOUT_bus\);

-- Location: LCCOMB_X24_Y20_N20
\u_ram|memoria~31\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_ram|memoria~31_combout\ = (\u_ram|memoria~22_combout\ & (\u_ram|memoria_rtl_0_bypass\(24))) # (!\u_ram|memoria~22_combout\ & ((\u_ram|memoria_rtl_0|auto_generated|ram_block1a7\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011100010111000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_ram|memoria_rtl_0_bypass\(24),
	datab => \u_ram|memoria~22_combout\,
	datac => \u_ram|memoria_rtl_0|auto_generated|ram_block1a7\,
	combout => \u_ram|memoria~31_combout\);

-- Location: LCCOMB_X26_Y20_N26
\u_ram|dato_salida[0]~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_ram|dato_salida[0]~0_combout\ = (!\u_interfaz|LessThan0~0_combout\ & (\u_control|estado_actual.LOAD_DIR~q\ & (!\reset~input_o\ & !\u_control|estado_actual.EXEC_STORE~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_interfaz|LessThan0~0_combout\,
	datab => \u_control|estado_actual.LOAD_DIR~q\,
	datac => \reset~input_o\,
	datad => \u_control|estado_actual.EXEC_STORE~q\,
	combout => \u_ram|dato_salida[0]~0_combout\);

-- Location: FF_X24_Y20_N21
\u_ram|dato_salida[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_ram|memoria~31_combout\,
	ena => \u_ram|dato_salida[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_ram|dato_salida\(7));

-- Location: LCCOMB_X23_Y20_N10
\Mux0~3\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Mux0~3_combout\ = (\u_control|sel_dato_banco[1]~0_combout\ & (\u_ram|dato_salida\(7) & ((!\u_ir|instruccion_guardada\(5)) # (!\u_ir|instruccion_guardada\(4))))) # (!\u_control|sel_dato_banco[1]~0_combout\ & (((\u_ir|instruccion_guardada\(5)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011101110001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_ram|dato_salida\(7),
	datab => \u_control|sel_dato_banco[1]~0_combout\,
	datac => \u_ir|instruccion_guardada\(4),
	datad => \u_ir|instruccion_guardada\(5),
	combout => \Mux0~3_combout\);

-- Location: LCCOMB_X21_Y19_N10
\u_control|sel_dato_banco[0]~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_control|sel_dato_banco[0]~1_combout\ = (\u_control|estado_actual.EXEC_ALU~q\ & !\reset~input_o\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \u_control|estado_actual.EXEC_ALU~q\,
	datad => \reset~input_o\,
	combout => \u_control|sel_dato_banco[0]~1_combout\);

-- Location: LCCOMB_X21_Y22_N30
\u_banco|registros~50\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_banco|registros~50_combout\ = (\u_control|banco_escribir~0_combout\ & (\u_ir|instruccion_guardada\(11) & \u_ir|instruccion_guardada\(10)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000100000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_control|banco_escribir~0_combout\,
	datab => \u_ir|instruccion_guardada\(11),
	datad => \u_ir|instruccion_guardada\(10),
	combout => \u_banco|registros~50_combout\);

-- Location: FF_X24_Y19_N15
\u_banco|registros~42\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \Mux0~2_combout\,
	ena => \u_banco|registros~50_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_banco|registros~42_q\);

-- Location: FF_X21_Y22_N31
\u_banco|registros~18\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	asdata => \Mux0~2_combout\,
	sload => VCC,
	ena => \u_banco|registros~49_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_banco|registros~18_q\);

-- Location: LCCOMB_X21_Y22_N12
\u_banco|registros~75\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_banco|registros~75_combout\ = (\u_ir|instruccion_guardada\(9) & (((\u_ir|instruccion_guardada\(14))))) # (!\u_ir|instruccion_guardada\(9) & ((\u_ir|instruccion_guardada\(14) & (\u_banco|registros~26_q\)) # (!\u_ir|instruccion_guardada\(14) & 
-- ((\u_banco|registros~18_q\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111001010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_ir|instruccion_guardada\(9),
	datab => \u_banco|registros~26_q\,
	datac => \u_banco|registros~18_q\,
	datad => \u_ir|instruccion_guardada\(14),
	combout => \u_banco|registros~75_combout\);

-- Location: LCCOMB_X23_Y21_N10
\u_banco|registros~34feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_banco|registros~34feeder_combout\ = \Mux0~2_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \Mux0~2_combout\,
	combout => \u_banco|registros~34feeder_combout\);

-- Location: FF_X23_Y21_N11
\u_banco|registros~34\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_banco|registros~34feeder_combout\,
	ena => \u_banco|registros~47_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_banco|registros~34_q\);

-- Location: LCCOMB_X23_Y22_N20
\u_banco|registros~76\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_banco|registros~76_combout\ = (\u_ir|instruccion_guardada\(9) & ((\u_banco|registros~75_combout\ & (\u_banco|registros~42_q\)) # (!\u_banco|registros~75_combout\ & ((\u_banco|registros~34_q\))))) # (!\u_ir|instruccion_guardada\(9) & 
-- (((\u_banco|registros~75_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011110010110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_banco|registros~42_q\,
	datab => \u_ir|instruccion_guardada\(9),
	datac => \u_banco|registros~75_combout\,
	datad => \u_banco|registros~34_q\,
	combout => \u_banco|registros~76_combout\);

-- Location: LCCOMB_X23_Y22_N8
\u_alu|Mux0~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_alu|Mux0~0_combout\ = (\u_alu|Mux2~2_combout\ & ((\u_banco|registros~78_combout\ $ (\u_banco|registros~76_combout\)))) # (!\u_alu|Mux2~2_combout\ & (\u_ir|instruccion_guardada\(14)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010111011100010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_ir|instruccion_guardada\(14),
	datab => \u_alu|Mux2~2_combout\,
	datac => \u_banco|registros~78_combout\,
	datad => \u_banco|registros~76_combout\,
	combout => \u_alu|Mux0~0_combout\);

-- Location: LCCOMB_X23_Y22_N26
\u_alu|Add0~24\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_alu|Add0~24_combout\ = \u_ir|instruccion_guardada\(12) $ (\u_banco|registros~76_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \u_ir|instruccion_guardada\(12),
	datad => \u_banco|registros~76_combout\,
	combout => \u_alu|Add0~24_combout\);

-- Location: FF_X21_Y19_N29
\u_banco|registros~41\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \Mux1~2_combout\,
	ena => \u_banco|registros~50_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_banco|registros~41_q\);

-- Location: FF_X21_Y22_N27
\u_banco|registros~25\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	asdata => \Mux1~2_combout\,
	sload => VCC,
	ena => \u_banco|registros~48_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_banco|registros~25_q\);

-- Location: FF_X21_Y22_N21
\u_banco|registros~17\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	asdata => \Mux1~2_combout\,
	sload => VCC,
	ena => \u_banco|registros~49_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_banco|registros~17_q\);

-- Location: LCCOMB_X21_Y22_N6
\u_banco|registros~71\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_banco|registros~71_combout\ = (\u_ir|instruccion_guardada\(14) & ((\u_banco|registros~25_q\) # ((\u_ir|instruccion_guardada\(9))))) # (!\u_ir|instruccion_guardada\(14) & (((\u_banco|registros~17_q\ & !\u_ir|instruccion_guardada\(9)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000010101100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_banco|registros~25_q\,
	datab => \u_banco|registros~17_q\,
	datac => \u_ir|instruccion_guardada\(14),
	datad => \u_ir|instruccion_guardada\(9),
	combout => \u_banco|registros~71_combout\);

-- Location: LCCOMB_X21_Y19_N22
\u_banco|registros~72\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_banco|registros~72_combout\ = (\u_ir|instruccion_guardada\(9) & ((\u_banco|registros~71_combout\ & (\u_banco|registros~41_q\)) # (!\u_banco|registros~71_combout\ & ((\u_banco|registros~33_q\))))) # (!\u_ir|instruccion_guardada\(9) & 
-- (((\u_banco|registros~71_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101110110100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_ir|instruccion_guardada\(9),
	datab => \u_banco|registros~41_q\,
	datac => \u_banco|registros~33_q\,
	datad => \u_banco|registros~71_combout\,
	combout => \u_banco|registros~72_combout\);

-- Location: LCCOMB_X21_Y19_N16
\u_alu|Add0~21\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_alu|Add0~21_combout\ = \u_ir|instruccion_guardada\(12) $ (\u_banco|registros~72_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \u_ir|instruccion_guardada\(12),
	datac => \u_banco|registros~72_combout\,
	combout => \u_alu|Add0~21_combout\);

-- Location: FF_X24_Y22_N31
\u_banco|registros~16\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	asdata => \Mux2~2_combout\,
	sload => VCC,
	ena => \u_banco|registros~49_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_banco|registros~16_q\);

-- Location: LCCOMB_X22_Y22_N24
\u_banco|registros~24feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_banco|registros~24feeder_combout\ = \Mux2~2_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \Mux2~2_combout\,
	combout => \u_banco|registros~24feeder_combout\);

-- Location: FF_X22_Y22_N25
\u_banco|registros~24\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_banco|registros~24feeder_combout\,
	ena => \u_banco|registros~48_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_banco|registros~24_q\);

-- Location: LCCOMB_X24_Y22_N30
\u_banco|registros~69\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_banco|registros~69_combout\ = (\u_ir|instruccion_guardada\(9) & (\u_ir|instruccion_guardada\(14))) # (!\u_ir|instruccion_guardada\(9) & ((\u_ir|instruccion_guardada\(14) & ((\u_banco|registros~24_q\))) # (!\u_ir|instruccion_guardada\(14) & 
-- (\u_banco|registros~16_q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101110010011000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_ir|instruccion_guardada\(9),
	datab => \u_ir|instruccion_guardada\(14),
	datac => \u_banco|registros~16_q\,
	datad => \u_banco|registros~24_q\,
	combout => \u_banco|registros~69_combout\);

-- Location: FF_X23_Y21_N21
\u_banco|registros~32\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	asdata => \Mux2~2_combout\,
	sload => VCC,
	ena => \u_banco|registros~47_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_banco|registros~32_q\);

-- Location: LCCOMB_X24_Y22_N22
\u_banco|registros~70\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_banco|registros~70_combout\ = (\u_ir|instruccion_guardada\(9) & ((\u_banco|registros~69_combout\ & (\u_banco|registros~40_q\)) # (!\u_banco|registros~69_combout\ & ((\u_banco|registros~32_q\))))) # (!\u_ir|instruccion_guardada\(9) & 
-- (((\u_banco|registros~69_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101101011010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_ir|instruccion_guardada\(9),
	datab => \u_banco|registros~40_q\,
	datac => \u_banco|registros~69_combout\,
	datad => \u_banco|registros~32_q\,
	combout => \u_banco|registros~70_combout\);

-- Location: LCCOMB_X24_Y22_N4
\u_alu|Add0~18\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_alu|Add0~18_combout\ = \u_ir|instruccion_guardada\(12) $ (\u_banco|registros~70_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \u_ir|instruccion_guardada\(12),
	datac => \u_banco|registros~70_combout\,
	combout => \u_alu|Add0~18_combout\);

-- Location: FF_X21_Y19_N19
\u_banco|registros~39\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \Mux3~2_combout\,
	ena => \u_banco|registros~50_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_banco|registros~39_q\);

-- Location: LCCOMB_X21_Y22_N28
\u_banco|registros~23feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_banco|registros~23feeder_combout\ = \Mux3~2_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \Mux3~2_combout\,
	combout => \u_banco|registros~23feeder_combout\);

-- Location: FF_X21_Y22_N29
\u_banco|registros~23\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_banco|registros~23feeder_combout\,
	ena => \u_banco|registros~48_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_banco|registros~23_q\);

-- Location: FF_X21_Y22_N9
\u_banco|registros~15\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	asdata => \Mux3~2_combout\,
	sload => VCC,
	ena => \u_banco|registros~49_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_banco|registros~15_q\);

-- Location: LCCOMB_X21_Y22_N16
\u_banco|registros~65\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_banco|registros~65_combout\ = (\u_ir|instruccion_guardada\(9) & (((\u_ir|instruccion_guardada\(14))))) # (!\u_ir|instruccion_guardada\(9) & ((\u_ir|instruccion_guardada\(14) & (\u_banco|registros~23_q\)) # (!\u_ir|instruccion_guardada\(14) & 
-- ((\u_banco|registros~15_q\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101000001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_banco|registros~23_q\,
	datab => \u_banco|registros~15_q\,
	datac => \u_ir|instruccion_guardada\(9),
	datad => \u_ir|instruccion_guardada\(14),
	combout => \u_banco|registros~65_combout\);

-- Location: LCCOMB_X21_Y19_N24
\u_banco|registros~66\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_banco|registros~66_combout\ = (\u_ir|instruccion_guardada\(9) & ((\u_banco|registros~65_combout\ & (\u_banco|registros~39_q\)) # (!\u_banco|registros~65_combout\ & ((\u_banco|registros~31_q\))))) # (!\u_ir|instruccion_guardada\(9) & 
-- (((\u_banco|registros~65_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011101111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_banco|registros~39_q\,
	datab => \u_ir|instruccion_guardada\(9),
	datac => \u_banco|registros~31_q\,
	datad => \u_banco|registros~65_combout\,
	combout => \u_banco|registros~66_combout\);

-- Location: LCCOMB_X21_Y19_N8
\u_alu|Add0~15\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_alu|Add0~15_combout\ = \u_ir|instruccion_guardada\(12) $ (\u_banco|registros~66_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \u_ir|instruccion_guardada\(12),
	datad => \u_banco|registros~66_combout\,
	combout => \u_alu|Add0~15_combout\);

-- Location: FF_X22_Y19_N27
\u_banco|registros~14\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	asdata => \Mux4~1_combout\,
	sload => VCC,
	ena => \u_banco|registros~49_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_banco|registros~14_q\);

-- Location: LCCOMB_X22_Y19_N26
\u_banco|registros~57\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_banco|registros~57_combout\ = (\u_ir|instruccion_guardada\(9) & (((\u_ir|instruccion_guardada\(14))))) # (!\u_ir|instruccion_guardada\(9) & ((\u_ir|instruccion_guardada\(14) & (\u_banco|registros~22_q\)) # (!\u_ir|instruccion_guardada\(14) & 
-- ((\u_banco|registros~14_q\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111000110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_banco|registros~22_q\,
	datab => \u_ir|instruccion_guardada\(9),
	datac => \u_banco|registros~14_q\,
	datad => \u_ir|instruccion_guardada\(14),
	combout => \u_banco|registros~57_combout\);

-- Location: FF_X22_Y19_N21
\u_banco|registros~30\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	asdata => \Mux4~1_combout\,
	sload => VCC,
	ena => \u_banco|registros~47_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_banco|registros~30_q\);

-- Location: FF_X21_Y19_N3
\u_banco|registros~38\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \Mux4~1_combout\,
	ena => \u_banco|registros~50_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_banco|registros~38_q\);

-- Location: LCCOMB_X22_Y19_N16
\u_banco|registros~58\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_banco|registros~58_combout\ = (\u_banco|registros~57_combout\ & (((\u_banco|registros~38_q\) # (!\u_ir|instruccion_guardada\(9))))) # (!\u_banco|registros~57_combout\ & (\u_banco|registros~30_q\ & (\u_ir|instruccion_guardada\(9))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110101001001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_banco|registros~57_combout\,
	datab => \u_banco|registros~30_q\,
	datac => \u_ir|instruccion_guardada\(9),
	datad => \u_banco|registros~38_q\,
	combout => \u_banco|registros~58_combout\);

-- Location: LCCOMB_X22_Y19_N14
\u_alu|Add0~8\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_alu|Add0~8_combout\ = \u_ir|instruccion_guardada\(12) $ (\u_banco|registros~58_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \u_ir|instruccion_guardada\(12),
	datad => \u_banco|registros~58_combout\,
	combout => \u_alu|Add0~8_combout\);

-- Location: FF_X21_Y19_N11
\u_banco|registros~37\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	asdata => \Mux5~1_combout\,
	sload => VCC,
	ena => \u_banco|registros~50_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_banco|registros~37_q\);

-- Location: FF_X22_Y19_N31
\u_banco|registros~13\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	asdata => \Mux5~1_combout\,
	sload => VCC,
	ena => \u_banco|registros~49_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_banco|registros~13_q\);

-- Location: LCCOMB_X22_Y22_N4
\u_banco|registros~21feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_banco|registros~21feeder_combout\ = \Mux5~1_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \Mux5~1_combout\,
	combout => \u_banco|registros~21feeder_combout\);

-- Location: FF_X22_Y22_N5
\u_banco|registros~21\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_banco|registros~21feeder_combout\,
	ena => \u_banco|registros~48_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_banco|registros~21_q\);

-- Location: LCCOMB_X22_Y19_N6
\u_banco|registros~61\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_banco|registros~61_combout\ = (\u_ir|instruccion_guardada\(9) & (((\u_ir|instruccion_guardada\(14))))) # (!\u_ir|instruccion_guardada\(9) & ((\u_ir|instruccion_guardada\(14) & ((\u_banco|registros~21_q\))) # (!\u_ir|instruccion_guardada\(14) & 
-- (\u_banco|registros~13_q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110000001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_banco|registros~13_q\,
	datab => \u_banco|registros~21_q\,
	datac => \u_ir|instruccion_guardada\(9),
	datad => \u_ir|instruccion_guardada\(14),
	combout => \u_banco|registros~61_combout\);

-- Location: LCCOMB_X22_Y19_N4
\u_banco|registros~62\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_banco|registros~62_combout\ = (\u_ir|instruccion_guardada\(9) & ((\u_banco|registros~61_combout\ & (\u_banco|registros~37_q\)) # (!\u_banco|registros~61_combout\ & ((\u_banco|registros~29_q\))))) # (!\u_ir|instruccion_guardada\(9) & 
-- (((\u_banco|registros~61_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011101111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_banco|registros~37_q\,
	datab => \u_ir|instruccion_guardada\(9),
	datac => \u_banco|registros~29_q\,
	datad => \u_banco|registros~61_combout\,
	combout => \u_banco|registros~62_combout\);

-- Location: LCCOMB_X23_Y19_N26
\u_alu|Add0~9\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_alu|Add0~9_combout\ = \u_ir|instruccion_guardada\(12) $ (\u_banco|registros~62_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \u_ir|instruccion_guardada\(12),
	datac => \u_banco|registros~62_combout\,
	combout => \u_alu|Add0~9_combout\);

-- Location: FF_X23_Y22_N13
\u_banco|registros~28\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	asdata => \Mux6~1_combout\,
	sload => VCC,
	ena => \u_banco|registros~47_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_banco|registros~28_q\);

-- Location: FF_X24_Y22_N27
\u_banco|registros~36\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \Mux6~1_combout\,
	ena => \u_banco|registros~50_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_banco|registros~36_q\);

-- Location: LCCOMB_X24_Y22_N28
\u_banco|registros~12feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_banco|registros~12feeder_combout\ = \Mux6~1_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \Mux6~1_combout\,
	combout => \u_banco|registros~12feeder_combout\);

-- Location: FF_X24_Y22_N29
\u_banco|registros~12\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_banco|registros~12feeder_combout\,
	ena => \u_banco|registros~49_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_banco|registros~12_q\);

-- Location: LCCOMB_X24_Y22_N16
\u_banco|registros~53\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_banco|registros~53_combout\ = (\u_ir|instruccion_guardada\(14) & (((\u_ir|instruccion_guardada\(9)) # (\u_banco|registros~20_q\)))) # (!\u_ir|instruccion_guardada\(14) & (\u_banco|registros~12_q\ & (!\u_ir|instruccion_guardada\(9))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100111011000010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_banco|registros~12_q\,
	datab => \u_ir|instruccion_guardada\(14),
	datac => \u_ir|instruccion_guardada\(9),
	datad => \u_banco|registros~20_q\,
	combout => \u_banco|registros~53_combout\);

-- Location: LCCOMB_X23_Y22_N10
\u_banco|registros~54\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_banco|registros~54_combout\ = (\u_ir|instruccion_guardada\(9) & ((\u_banco|registros~53_combout\ & ((\u_banco|registros~36_q\))) # (!\u_banco|registros~53_combout\ & (\u_banco|registros~28_q\)))) # (!\u_ir|instruccion_guardada\(9) & 
-- (((\u_banco|registros~53_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100111110100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_banco|registros~28_q\,
	datab => \u_banco|registros~36_q\,
	datac => \u_ir|instruccion_guardada\(9),
	datad => \u_banco|registros~53_combout\,
	combout => \u_banco|registros~54_combout\);

-- Location: LCCOMB_X23_Y22_N28
\u_alu|Add0~5\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_alu|Add0~5_combout\ = \u_ir|instruccion_guardada\(12) $ (\u_banco|registros~54_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \u_ir|instruccion_guardada\(12),
	datad => \u_banco|registros~54_combout\,
	combout => \u_alu|Add0~5_combout\);

-- Location: LCCOMB_X23_Y19_N8
\u_alu|Add0~6\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_alu|Add0~6_combout\ = ((\u_alu|Add0~5_combout\ $ (\u_banco|registros~52_combout\ $ (!\u_alu|Add0~4\)))) # (GND)
-- \u_alu|Add0~7\ = CARRY((\u_alu|Add0~5_combout\ & ((\u_banco|registros~52_combout\) # (!\u_alu|Add0~4\))) # (!\u_alu|Add0~5_combout\ & (\u_banco|registros~52_combout\ & !\u_alu|Add0~4\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \u_alu|Add0~5_combout\,
	datab => \u_banco|registros~52_combout\,
	datad => VCC,
	cin => \u_alu|Add0~4\,
	combout => \u_alu|Add0~6_combout\,
	cout => \u_alu|Add0~7\);

-- Location: LCCOMB_X23_Y19_N10
\u_alu|Add0~10\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_alu|Add0~10_combout\ = (\u_alu|Add0~9_combout\ & ((\u_banco|registros~60_combout\ & (\u_alu|Add0~7\ & VCC)) # (!\u_banco|registros~60_combout\ & (!\u_alu|Add0~7\)))) # (!\u_alu|Add0~9_combout\ & ((\u_banco|registros~60_combout\ & (!\u_alu|Add0~7\)) # 
-- (!\u_banco|registros~60_combout\ & ((\u_alu|Add0~7\) # (GND)))))
-- \u_alu|Add0~11\ = CARRY((\u_alu|Add0~9_combout\ & (!\u_banco|registros~60_combout\ & !\u_alu|Add0~7\)) # (!\u_alu|Add0~9_combout\ & ((!\u_alu|Add0~7\) # (!\u_banco|registros~60_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \u_alu|Add0~9_combout\,
	datab => \u_banco|registros~60_combout\,
	datad => VCC,
	cin => \u_alu|Add0~7\,
	combout => \u_alu|Add0~10_combout\,
	cout => \u_alu|Add0~11\);

-- Location: LCCOMB_X23_Y19_N12
\u_alu|Add0~12\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_alu|Add0~12_combout\ = ((\u_alu|Add0~8_combout\ $ (\u_banco|registros~56_combout\ $ (!\u_alu|Add0~11\)))) # (GND)
-- \u_alu|Add0~13\ = CARRY((\u_alu|Add0~8_combout\ & ((\u_banco|registros~56_combout\) # (!\u_alu|Add0~11\))) # (!\u_alu|Add0~8_combout\ & (\u_banco|registros~56_combout\ & !\u_alu|Add0~11\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \u_alu|Add0~8_combout\,
	datab => \u_banco|registros~56_combout\,
	datad => VCC,
	cin => \u_alu|Add0~11\,
	combout => \u_alu|Add0~12_combout\,
	cout => \u_alu|Add0~13\);

-- Location: LCCOMB_X23_Y19_N14
\u_alu|Add0~16\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_alu|Add0~16_combout\ = (\u_banco|registros~64_combout\ & ((\u_alu|Add0~15_combout\ & (\u_alu|Add0~13\ & VCC)) # (!\u_alu|Add0~15_combout\ & (!\u_alu|Add0~13\)))) # (!\u_banco|registros~64_combout\ & ((\u_alu|Add0~15_combout\ & (!\u_alu|Add0~13\)) # 
-- (!\u_alu|Add0~15_combout\ & ((\u_alu|Add0~13\) # (GND)))))
-- \u_alu|Add0~17\ = CARRY((\u_banco|registros~64_combout\ & (!\u_alu|Add0~15_combout\ & !\u_alu|Add0~13\)) # (!\u_banco|registros~64_combout\ & ((!\u_alu|Add0~13\) # (!\u_alu|Add0~15_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \u_banco|registros~64_combout\,
	datab => \u_alu|Add0~15_combout\,
	datad => VCC,
	cin => \u_alu|Add0~13\,
	combout => \u_alu|Add0~16_combout\,
	cout => \u_alu|Add0~17\);

-- Location: LCCOMB_X23_Y19_N16
\u_alu|Add0~19\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_alu|Add0~19_combout\ = ((\u_alu|Add0~18_combout\ $ (\u_banco|registros~68_combout\ $ (!\u_alu|Add0~17\)))) # (GND)
-- \u_alu|Add0~20\ = CARRY((\u_alu|Add0~18_combout\ & ((\u_banco|registros~68_combout\) # (!\u_alu|Add0~17\))) # (!\u_alu|Add0~18_combout\ & (\u_banco|registros~68_combout\ & !\u_alu|Add0~17\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \u_alu|Add0~18_combout\,
	datab => \u_banco|registros~68_combout\,
	datad => VCC,
	cin => \u_alu|Add0~17\,
	combout => \u_alu|Add0~19_combout\,
	cout => \u_alu|Add0~20\);

-- Location: LCCOMB_X23_Y19_N18
\u_alu|Add0~22\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_alu|Add0~22_combout\ = (\u_alu|Add0~21_combout\ & ((\u_banco|registros~74_combout\ & (\u_alu|Add0~20\ & VCC)) # (!\u_banco|registros~74_combout\ & (!\u_alu|Add0~20\)))) # (!\u_alu|Add0~21_combout\ & ((\u_banco|registros~74_combout\ & 
-- (!\u_alu|Add0~20\)) # (!\u_banco|registros~74_combout\ & ((\u_alu|Add0~20\) # (GND)))))
-- \u_alu|Add0~23\ = CARRY((\u_alu|Add0~21_combout\ & (!\u_banco|registros~74_combout\ & !\u_alu|Add0~20\)) # (!\u_alu|Add0~21_combout\ & ((!\u_alu|Add0~20\) # (!\u_banco|registros~74_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \u_alu|Add0~21_combout\,
	datab => \u_banco|registros~74_combout\,
	datad => VCC,
	cin => \u_alu|Add0~20\,
	combout => \u_alu|Add0~22_combout\,
	cout => \u_alu|Add0~23\);

-- Location: LCCOMB_X23_Y19_N20
\u_alu|Add0~25\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_alu|Add0~25_combout\ = \u_banco|registros~78_combout\ $ (\u_alu|Add0~23\ $ (!\u_alu|Add0~24_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110011000011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \u_banco|registros~78_combout\,
	datad => \u_alu|Add0~24_combout\,
	cin => \u_alu|Add0~23\,
	combout => \u_alu|Add0~25_combout\);

-- Location: LCCOMB_X24_Y19_N16
\u_alu|Mux0~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_alu|Mux0~1_combout\ = (\u_alu|Mux2~3_combout\ & (\u_alu|Mux0~0_combout\ & ((\u_alu|Mux2~2_combout\) # (\u_alu|Add0~25_combout\)))) # (!\u_alu|Mux2~3_combout\ & (((!\u_alu|Mux2~2_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000110110000101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_alu|Mux2~3_combout\,
	datab => \u_alu|Mux0~0_combout\,
	datac => \u_alu|Mux2~2_combout\,
	datad => \u_alu|Add0~25_combout\,
	combout => \u_alu|Mux0~1_combout\);

-- Location: LCCOMB_X24_Y19_N6
\u_alu|Mux0~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_alu|Mux0~2_combout\ = (\u_alu|Mux2~1_combout\ & ((\u_banco|registros~76_combout\ & ((\u_banco|registros~78_combout\) # (!\u_alu|Mux0~1_combout\))) # (!\u_banco|registros~76_combout\ & (\u_banco|registros~78_combout\ & !\u_alu|Mux0~1_combout\)))) # 
-- (!\u_alu|Mux2~1_combout\ & (((\u_alu|Mux0~1_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000111111100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_banco|registros~76_combout\,
	datab => \u_banco|registros~78_combout\,
	datac => \u_alu|Mux2~1_combout\,
	datad => \u_alu|Mux0~1_combout\,
	combout => \u_alu|Mux0~2_combout\);

-- Location: LCCOMB_X24_Y19_N20
\u_alu|Mux0~3\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_alu|Mux0~3_combout\ = (\u_alu|Mux2~0_combout\ & (!\u_banco|registros~78_combout\)) # (!\u_alu|Mux2~0_combout\ & ((\u_alu|Mux0~2_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011111100110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \u_banco|registros~78_combout\,
	datac => \u_alu|Mux2~0_combout\,
	datad => \u_alu|Mux0~2_combout\,
	combout => \u_alu|Mux0~3_combout\);

-- Location: LCCOMB_X24_Y19_N14
\Mux0~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Mux0~2_combout\ = (\u_control|sel_dato_banco[0]~1_combout\ & (((!\u_control|sel_dato_banco[1]~0_combout\ & \u_alu|Mux0~3_combout\)))) # (!\u_control|sel_dato_banco[0]~1_combout\ & (\Mux0~3_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010111000100010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Mux0~3_combout\,
	datab => \u_control|sel_dato_banco[0]~1_combout\,
	datac => \u_control|sel_dato_banco[1]~0_combout\,
	datad => \u_alu|Mux0~3_combout\,
	combout => \Mux0~2_combout\);

-- Location: LCCOMB_X21_Y22_N18
\u_banco|registros~26feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_banco|registros~26feeder_combout\ = \Mux0~2_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \Mux0~2_combout\,
	combout => \u_banco|registros~26feeder_combout\);

-- Location: FF_X21_Y22_N19
\u_banco|registros~26\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_banco|registros~26feeder_combout\,
	ena => \u_banco|registros~48_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_banco|registros~26_q\);

-- Location: LCCOMB_X23_Y21_N12
\u_banco|registros~77\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_banco|registros~77_combout\ = (\u_ir|instruccion_guardada\(11) & ((\u_banco|registros~34_q\) # ((\u_ir|instruccion_guardada\(10))))) # (!\u_ir|instruccion_guardada\(11) & (((\u_banco|registros~18_q\ & !\u_ir|instruccion_guardada\(10)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110010111000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_banco|registros~34_q\,
	datab => \u_ir|instruccion_guardada\(11),
	datac => \u_banco|registros~18_q\,
	datad => \u_ir|instruccion_guardada\(10),
	combout => \u_banco|registros~77_combout\);

-- Location: LCCOMB_X23_Y21_N26
\u_banco|registros~78\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_banco|registros~78_combout\ = (\u_ir|instruccion_guardada\(10) & ((\u_banco|registros~77_combout\ & ((\u_banco|registros~42_q\))) # (!\u_banco|registros~77_combout\ & (\u_banco|registros~26_q\)))) # (!\u_ir|instruccion_guardada\(10) & 
-- (((\u_banco|registros~77_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111001110001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_banco|registros~26_q\,
	datab => \u_ir|instruccion_guardada\(10),
	datac => \u_banco|registros~42_q\,
	datad => \u_banco|registros~77_combout\,
	combout => \u_banco|registros~78_combout\);

-- Location: LCCOMB_X24_Y20_N10
\u_ram|memoria~30\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_ram|memoria~30_combout\ = (\u_ram|memoria~22_combout\ & (\u_ram|memoria_rtl_0_bypass\(23))) # (!\u_ram|memoria~22_combout\ & ((\u_ram|memoria_rtl_0|auto_generated|ram_block1a6\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011100010111000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_ram|memoria_rtl_0_bypass\(23),
	datab => \u_ram|memoria~22_combout\,
	datac => \u_ram|memoria_rtl_0|auto_generated|ram_block1a6\,
	combout => \u_ram|memoria~30_combout\);

-- Location: FF_X24_Y20_N11
\u_ram|dato_salida[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_ram|memoria~30_combout\,
	ena => \u_ram|dato_salida[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_ram|dato_salida\(6));

-- Location: LCCOMB_X26_Y20_N22
\Mux1~3\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Mux1~3_combout\ = (\u_control|sel_dato_banco[1]~0_combout\ & (\u_ram|dato_salida\(6) & ((!\u_ir|instruccion_guardada\(5)) # (!\u_ir|instruccion_guardada\(4))))) # (!\u_control|sel_dato_banco[1]~0_combout\ & (((\u_ir|instruccion_guardada\(5)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101110110001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_control|sel_dato_banco[1]~0_combout\,
	datab => \u_ram|dato_salida\(6),
	datac => \u_ir|instruccion_guardada\(4),
	datad => \u_ir|instruccion_guardada\(5),
	combout => \Mux1~3_combout\);

-- Location: LCCOMB_X21_Y19_N30
\u_alu|Mux1~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_alu|Mux1~0_combout\ = (\u_alu|Mux2~2_combout\ & (\u_banco|registros~72_combout\ $ ((\u_banco|registros~74_combout\)))) # (!\u_alu|Mux2~2_combout\ & (((\u_ir|instruccion_guardada\(14)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110111101100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_banco|registros~72_combout\,
	datab => \u_banco|registros~74_combout\,
	datac => \u_alu|Mux2~2_combout\,
	datad => \u_ir|instruccion_guardada\(14),
	combout => \u_alu|Mux1~0_combout\);

-- Location: LCCOMB_X21_Y19_N0
\u_alu|Mux1~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_alu|Mux1~1_combout\ = (\u_alu|Mux2~3_combout\ & (\u_alu|Mux1~0_combout\ & ((\u_alu|Mux2~2_combout\) # (\u_alu|Add0~22_combout\)))) # (!\u_alu|Mux2~3_combout\ & (!\u_alu|Mux2~2_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101000110010001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_alu|Mux2~2_combout\,
	datab => \u_alu|Mux2~3_combout\,
	datac => \u_alu|Mux1~0_combout\,
	datad => \u_alu|Add0~22_combout\,
	combout => \u_alu|Mux1~1_combout\);

-- Location: LCCOMB_X21_Y19_N6
\u_alu|Mux1~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_alu|Mux1~2_combout\ = (\u_alu|Mux2~1_combout\ & ((\u_banco|registros~72_combout\ & ((\u_banco|registros~74_combout\) # (!\u_alu|Mux1~1_combout\))) # (!\u_banco|registros~72_combout\ & (\u_banco|registros~74_combout\ & !\u_alu|Mux1~1_combout\)))) # 
-- (!\u_alu|Mux2~1_combout\ & (((\u_alu|Mux1~1_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101010110101000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_alu|Mux2~1_combout\,
	datab => \u_banco|registros~72_combout\,
	datac => \u_banco|registros~74_combout\,
	datad => \u_alu|Mux1~1_combout\,
	combout => \u_alu|Mux1~2_combout\);

-- Location: LCCOMB_X21_Y19_N12
\u_alu|Mux1~3\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_alu|Mux1~3_combout\ = (\u_alu|Mux2~0_combout\ & (!\u_banco|registros~74_combout\)) # (!\u_alu|Mux2~0_combout\ & ((\u_alu|Mux1~2_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011111100001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \u_alu|Mux2~0_combout\,
	datac => \u_banco|registros~74_combout\,
	datad => \u_alu|Mux1~2_combout\,
	combout => \u_alu|Mux1~3_combout\);

-- Location: LCCOMB_X21_Y19_N28
\Mux1~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Mux1~2_combout\ = (\u_control|sel_dato_banco[0]~1_combout\ & (((!\u_control|sel_dato_banco[1]~0_combout\ & \u_alu|Mux1~3_combout\)))) # (!\u_control|sel_dato_banco[0]~1_combout\ & (\Mux1~3_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011101000001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Mux1~3_combout\,
	datab => \u_control|sel_dato_banco[1]~0_combout\,
	datac => \u_control|sel_dato_banco[0]~1_combout\,
	datad => \u_alu|Mux1~3_combout\,
	combout => \Mux1~2_combout\);

-- Location: FF_X21_Y19_N23
\u_banco|registros~33\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	asdata => \Mux1~2_combout\,
	sload => VCC,
	ena => \u_banco|registros~47_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_banco|registros~33_q\);

-- Location: LCCOMB_X21_Y22_N24
\u_banco|registros~73\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_banco|registros~73_combout\ = (\u_ir|instruccion_guardada\(11) & (((\u_ir|instruccion_guardada\(10))))) # (!\u_ir|instruccion_guardada\(11) & ((\u_ir|instruccion_guardada\(10) & (\u_banco|registros~25_q\)) # (!\u_ir|instruccion_guardada\(10) & 
-- ((\u_banco|registros~17_q\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101000001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_banco|registros~25_q\,
	datab => \u_banco|registros~17_q\,
	datac => \u_ir|instruccion_guardada\(11),
	datad => \u_ir|instruccion_guardada\(10),
	combout => \u_banco|registros~73_combout\);

-- Location: LCCOMB_X21_Y19_N14
\u_banco|registros~74\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_banco|registros~74_combout\ = (\u_ir|instruccion_guardada\(11) & ((\u_banco|registros~73_combout\ & ((\u_banco|registros~41_q\))) # (!\u_banco|registros~73_combout\ & (\u_banco|registros~33_q\)))) # (!\u_ir|instruccion_guardada\(11) & 
-- (((\u_banco|registros~73_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100111110100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_banco|registros~33_q\,
	datab => \u_banco|registros~41_q\,
	datac => \u_ir|instruccion_guardada\(11),
	datad => \u_banco|registros~73_combout\,
	combout => \u_banco|registros~74_combout\);

-- Location: LCCOMB_X26_Y20_N14
\u_ram|memoria~29\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_ram|memoria~29_combout\ = (\u_ram|memoria~22_combout\ & (\u_ram|memoria_rtl_0_bypass\(22))) # (!\u_ram|memoria~22_combout\ & ((\u_ram|memoria_rtl_0|auto_generated|ram_block1a5\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111010110100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_ram|memoria~22_combout\,
	datac => \u_ram|memoria_rtl_0_bypass\(22),
	datad => \u_ram|memoria_rtl_0|auto_generated|ram_block1a5\,
	combout => \u_ram|memoria~29_combout\);

-- Location: FF_X26_Y20_N15
\u_ram|dato_salida[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_ram|memoria~29_combout\,
	ena => \u_ram|dato_salida[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_ram|dato_salida\(5));

-- Location: LCCOMB_X26_Y20_N18
\Mux2~3\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Mux2~3_combout\ = (\u_control|sel_dato_banco[1]~0_combout\ & (\u_ram|dato_salida\(5) & ((!\u_ir|instruccion_guardada\(5)) # (!\u_ir|instruccion_guardada\(4))))) # (!\u_control|sel_dato_banco[1]~0_combout\ & (((\u_ir|instruccion_guardada\(5)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111000011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_ir|instruccion_guardada\(4),
	datab => \u_ir|instruccion_guardada\(5),
	datac => \u_ram|dato_salida\(5),
	datad => \u_control|sel_dato_banco[1]~0_combout\,
	combout => \Mux2~3_combout\);

-- Location: LCCOMB_X23_Y19_N22
\u_alu|Mux2~5\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_alu|Mux2~5_combout\ = (\u_alu|Mux2~3_combout\ & (((\u_alu|Mux2~2_combout\) # (!\u_alu|Add0~19_combout\)) # (!\u_ir|instruccion_guardada\(14))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010001010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_alu|Mux2~3_combout\,
	datab => \u_ir|instruccion_guardada\(14),
	datac => \u_alu|Mux2~2_combout\,
	datad => \u_alu|Add0~19_combout\,
	combout => \u_alu|Mux2~5_combout\);

-- Location: LCCOMB_X24_Y22_N8
\u_alu|Mux2~7\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_alu|Mux2~7_combout\ = (\u_alu|Mux2~1_combout\ & (\u_banco|registros~70_combout\ $ (\u_alu|Mux2~2_combout\ $ (\u_alu|Mux2~5_combout\)))) # (!\u_alu|Mux2~1_combout\ & (((\u_alu|Mux2~2_combout\ & \u_alu|Mux2~5_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001110001100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_banco|registros~70_combout\,
	datab => \u_alu|Mux2~2_combout\,
	datac => \u_alu|Mux2~1_combout\,
	datad => \u_alu|Mux2~5_combout\,
	combout => \u_alu|Mux2~7_combout\);

-- Location: LCCOMB_X24_Y22_N18
\u_alu|Mux2~6\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_alu|Mux2~6_combout\ = (\u_banco|registros~70_combout\ & (!\u_alu|Mux2~1_combout\ & ((\u_alu|Mux2~2_combout\) # (\u_alu|Mux2~5_combout\)))) # (!\u_banco|registros~70_combout\ & (\u_alu|Mux2~2_combout\ $ (\u_alu|Mux2~1_combout\ $ 
-- (\u_alu|Mux2~5_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100101100011100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_banco|registros~70_combout\,
	datab => \u_alu|Mux2~2_combout\,
	datac => \u_alu|Mux2~1_combout\,
	datad => \u_alu|Mux2~5_combout\,
	combout => \u_alu|Mux2~6_combout\);

-- Location: LCCOMB_X24_Y22_N6
\u_alu|Mux2~8\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_alu|Mux2~8_combout\ = (\u_alu|Mux2~0_combout\ & (!\u_banco|registros~68_combout\)) # (!\u_alu|Mux2~0_combout\ & (\u_alu|Mux2~6_combout\ $ (((\u_banco|registros~68_combout\) # (!\u_alu|Mux2~7_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010001100111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_banco|registros~68_combout\,
	datab => \u_alu|Mux2~0_combout\,
	datac => \u_alu|Mux2~7_combout\,
	datad => \u_alu|Mux2~6_combout\,
	combout => \u_alu|Mux2~8_combout\);

-- Location: LCCOMB_X24_Y22_N24
\Mux2~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Mux2~2_combout\ = (\u_control|sel_dato_banco[0]~1_combout\ & (!\u_control|sel_dato_banco[1]~0_combout\ & ((\u_alu|Mux2~8_combout\)))) # (!\u_control|sel_dato_banco[0]~1_combout\ & (((\Mux2~3_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101110000001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_control|sel_dato_banco[1]~0_combout\,
	datab => \Mux2~3_combout\,
	datac => \u_control|sel_dato_banco[0]~1_combout\,
	datad => \u_alu|Mux2~8_combout\,
	combout => \Mux2~2_combout\);

-- Location: FF_X24_Y22_N25
\u_banco|registros~40\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \Mux2~2_combout\,
	ena => \u_banco|registros~50_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_banco|registros~40_q\);

-- Location: LCCOMB_X23_Y21_N22
\u_banco|registros~67\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_banco|registros~67_combout\ = (\u_ir|instruccion_guardada\(11) & (((\u_banco|registros~32_q\) # (\u_ir|instruccion_guardada\(10))))) # (!\u_ir|instruccion_guardada\(11) & (\u_banco|registros~16_q\ & ((!\u_ir|instruccion_guardada\(10)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_banco|registros~16_q\,
	datab => \u_banco|registros~32_q\,
	datac => \u_ir|instruccion_guardada\(11),
	datad => \u_ir|instruccion_guardada\(10),
	combout => \u_banco|registros~67_combout\);

-- Location: LCCOMB_X23_Y21_N24
\u_banco|registros~68\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_banco|registros~68_combout\ = (\u_ir|instruccion_guardada\(10) & ((\u_banco|registros~67_combout\ & (\u_banco|registros~40_q\)) # (!\u_banco|registros~67_combout\ & ((\u_banco|registros~24_q\))))) # (!\u_ir|instruccion_guardada\(10) & 
-- (((\u_banco|registros~67_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011110010110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_banco|registros~40_q\,
	datab => \u_ir|instruccion_guardada\(10),
	datac => \u_banco|registros~67_combout\,
	datad => \u_banco|registros~24_q\,
	combout => \u_banco|registros~68_combout\);

-- Location: LCCOMB_X24_Y20_N0
\u_ram|memoria~28\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_ram|memoria~28_combout\ = (\u_ram|memoria~22_combout\ & (\u_ram|memoria_rtl_0_bypass\(21))) # (!\u_ram|memoria~22_combout\ & ((\u_ram|memoria_rtl_0|auto_generated|ram_block1a4\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011100010111000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_ram|memoria_rtl_0_bypass\(21),
	datab => \u_ram|memoria~22_combout\,
	datac => \u_ram|memoria_rtl_0|auto_generated|ram_block1a4\,
	combout => \u_ram|memoria~28_combout\);

-- Location: FF_X24_Y20_N1
\u_ram|dato_salida[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_ram|memoria~28_combout\,
	ena => \u_ram|dato_salida[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_ram|dato_salida\(4));

-- Location: LCCOMB_X23_Y20_N8
\Mux3~3\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Mux3~3_combout\ = (\u_control|sel_dato_banco[1]~0_combout\ & (\u_ram|dato_salida\(4) & ((!\u_ir|instruccion_guardada\(5)) # (!\u_ir|instruccion_guardada\(4))))) # (!\u_control|sel_dato_banco[1]~0_combout\ & (\u_ir|instruccion_guardada\(4)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110001011100010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_ir|instruccion_guardada\(4),
	datab => \u_control|sel_dato_banco[1]~0_combout\,
	datac => \u_ram|dato_salida\(4),
	datad => \u_ir|instruccion_guardada\(5),
	combout => \Mux3~3_combout\);

-- Location: LCCOMB_X23_Y19_N2
\u_alu|Mux3~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_alu|Mux3~0_combout\ = (\u_alu|Mux2~3_combout\ & (((\u_alu|Mux2~2_combout\) # (!\u_alu|Add0~16_combout\)) # (!\u_ir|instruccion_guardada\(14))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101000101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_alu|Mux2~3_combout\,
	datab => \u_ir|instruccion_guardada\(14),
	datac => \u_alu|Add0~16_combout\,
	datad => \u_alu|Mux2~2_combout\,
	combout => \u_alu|Mux3~0_combout\);

-- Location: LCCOMB_X23_Y19_N30
\u_alu|Mux3~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_alu|Mux3~2_combout\ = (\u_alu|Mux2~1_combout\ & (\u_alu|Mux2~2_combout\ $ (\u_banco|registros~66_combout\ $ (\u_alu|Mux3~0_combout\)))) # (!\u_alu|Mux2~1_combout\ & (\u_alu|Mux2~2_combout\ & ((\u_alu|Mux3~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010011001001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_alu|Mux2~2_combout\,
	datab => \u_alu|Mux2~1_combout\,
	datac => \u_banco|registros~66_combout\,
	datad => \u_alu|Mux3~0_combout\,
	combout => \u_alu|Mux3~2_combout\);

-- Location: LCCOMB_X23_Y19_N0
\u_alu|Mux3~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_alu|Mux3~1_combout\ = (\u_banco|registros~66_combout\ & (!\u_alu|Mux2~1_combout\ & ((\u_alu|Mux2~2_combout\) # (\u_alu|Mux3~0_combout\)))) # (!\u_banco|registros~66_combout\ & (\u_alu|Mux2~2_combout\ $ (\u_alu|Mux2~1_combout\ $ 
-- (\u_alu|Mux3~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011100100100110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_alu|Mux2~2_combout\,
	datab => \u_alu|Mux2~1_combout\,
	datac => \u_banco|registros~66_combout\,
	datad => \u_alu|Mux3~0_combout\,
	combout => \u_alu|Mux3~1_combout\);

-- Location: LCCOMB_X23_Y19_N24
\u_alu|Mux3~3\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_alu|Mux3~3_combout\ = (\u_alu|Mux2~0_combout\ & (!\u_banco|registros~64_combout\)) # (!\u_alu|Mux2~0_combout\ & (\u_alu|Mux3~1_combout\ $ (((\u_banco|registros~64_combout\) # (!\u_alu|Mux3~2_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010001100111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_banco|registros~64_combout\,
	datab => \u_alu|Mux2~0_combout\,
	datac => \u_alu|Mux3~2_combout\,
	datad => \u_alu|Mux3~1_combout\,
	combout => \u_alu|Mux3~3_combout\);

-- Location: LCCOMB_X21_Y19_N18
\Mux3~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Mux3~2_combout\ = (\u_control|sel_dato_banco[0]~1_combout\ & (((!\u_control|sel_dato_banco[1]~0_combout\ & \u_alu|Mux3~3_combout\)))) # (!\u_control|sel_dato_banco[0]~1_combout\ & (\Mux3~3_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011101000001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Mux3~3_combout\,
	datab => \u_control|sel_dato_banco[1]~0_combout\,
	datac => \u_control|sel_dato_banco[0]~1_combout\,
	datad => \u_alu|Mux3~3_combout\,
	combout => \Mux3~2_combout\);

-- Location: FF_X21_Y19_N25
\u_banco|registros~31\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	asdata => \Mux3~2_combout\,
	sload => VCC,
	ena => \u_banco|registros~47_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_banco|registros~31_q\);

-- Location: LCCOMB_X21_Y22_N10
\u_banco|registros~63\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_banco|registros~63_combout\ = (\u_ir|instruccion_guardada\(11) & (((\u_ir|instruccion_guardada\(10))))) # (!\u_ir|instruccion_guardada\(11) & ((\u_ir|instruccion_guardada\(10) & (\u_banco|registros~23_q\)) # (!\u_ir|instruccion_guardada\(10) & 
-- ((\u_banco|registros~15_q\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101000001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_banco|registros~23_q\,
	datab => \u_banco|registros~15_q\,
	datac => \u_ir|instruccion_guardada\(11),
	datad => \u_ir|instruccion_guardada\(10),
	combout => \u_banco|registros~63_combout\);

-- Location: LCCOMB_X22_Y22_N14
\u_banco|registros~64\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_banco|registros~64_combout\ = (\u_ir|instruccion_guardada\(11) & ((\u_banco|registros~63_combout\ & ((\u_banco|registros~39_q\))) # (!\u_banco|registros~63_combout\ & (\u_banco|registros~31_q\)))) # (!\u_ir|instruccion_guardada\(11) & 
-- (((\u_banco|registros~63_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111001110001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_banco|registros~31_q\,
	datab => \u_ir|instruccion_guardada\(11),
	datac => \u_banco|registros~39_q\,
	datad => \u_banco|registros~63_combout\,
	combout => \u_banco|registros~64_combout\);

-- Location: LCCOMB_X24_Y20_N22
\u_ram|memoria~27\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_ram|memoria~27_combout\ = (\u_ram|memoria~22_combout\ & (\u_ram|memoria_rtl_0_bypass\(19))) # (!\u_ram|memoria~22_combout\ & ((\u_ram|memoria_rtl_0|auto_generated|ram_block1a2\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100111111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \u_ram|memoria_rtl_0_bypass\(19),
	datac => \u_ram|memoria~22_combout\,
	datad => \u_ram|memoria_rtl_0|auto_generated|ram_block1a2\,
	combout => \u_ram|memoria~27_combout\);

-- Location: FF_X24_Y20_N23
\u_ram|dato_salida[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_ram|memoria~27_combout\,
	ena => \u_ram|dato_salida[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_ram|dato_salida\(2));

-- Location: LCCOMB_X24_Y22_N2
\Mux5~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Mux5~0_combout\ = (\u_control|sel_dato_banco[1]~0_combout\ & (((!\u_interfaz|LessThan0~0_combout\ & \u_ram|dato_salida\(2))))) # (!\u_control|sel_dato_banco[1]~0_combout\ & (\u_ir|instruccion_guardada\(2)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100111001000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_control|sel_dato_banco[1]~0_combout\,
	datab => \u_ir|instruccion_guardada\(2),
	datac => \u_interfaz|LessThan0~0_combout\,
	datad => \u_ram|dato_salida\(2),
	combout => \Mux5~0_combout\);

-- Location: LCCOMB_X24_Y19_N12
\u_alu|Mux5~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_alu|Mux5~0_combout\ = (\u_alu|Mux2~3_combout\ & (((\u_alu|Mux2~2_combout\) # (!\u_alu|Add0~10_combout\)) # (!\u_ir|instruccion_guardada\(14))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010001010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_alu|Mux2~3_combout\,
	datab => \u_ir|instruccion_guardada\(14),
	datac => \u_alu|Mux2~2_combout\,
	datad => \u_alu|Add0~10_combout\,
	combout => \u_alu|Mux5~0_combout\);

-- Location: LCCOMB_X24_Y19_N30
\u_alu|Mux5~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_alu|Mux5~1_combout\ = (\u_banco|registros~62_combout\ & (!\u_alu|Mux2~1_combout\ & ((\u_alu|Mux2~2_combout\) # (\u_alu|Mux5~0_combout\)))) # (!\u_banco|registros~62_combout\ & (\u_alu|Mux2~2_combout\ $ (\u_alu|Mux2~1_combout\ $ 
-- (\u_alu|Mux5~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100101100011100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_banco|registros~62_combout\,
	datab => \u_alu|Mux2~2_combout\,
	datac => \u_alu|Mux2~1_combout\,
	datad => \u_alu|Mux5~0_combout\,
	combout => \u_alu|Mux5~1_combout\);

-- Location: LCCOMB_X24_Y19_N24
\u_alu|Mux5~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_alu|Mux5~2_combout\ = (\u_alu|Mux2~1_combout\ & (\u_banco|registros~62_combout\ $ (\u_alu|Mux2~2_combout\ $ (\u_alu|Mux5~0_combout\)))) # (!\u_alu|Mux2~1_combout\ & (((\u_alu|Mux2~2_combout\ & \u_alu|Mux5~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001110001100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_banco|registros~62_combout\,
	datab => \u_alu|Mux2~2_combout\,
	datac => \u_alu|Mux2~1_combout\,
	datad => \u_alu|Mux5~0_combout\,
	combout => \u_alu|Mux5~2_combout\);

-- Location: LCCOMB_X24_Y19_N22
\u_alu|Mux5~3\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_alu|Mux5~3_combout\ = (\u_alu|Mux2~0_combout\ & (!\u_banco|registros~60_combout\)) # (!\u_alu|Mux2~0_combout\ & (\u_alu|Mux5~1_combout\ $ (((\u_banco|registros~60_combout\) # (!\u_alu|Mux5~2_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101011001000111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_banco|registros~60_combout\,
	datab => \u_alu|Mux2~0_combout\,
	datac => \u_alu|Mux5~1_combout\,
	datad => \u_alu|Mux5~2_combout\,
	combout => \u_alu|Mux5~3_combout\);

-- Location: LCCOMB_X21_Y19_N26
\Mux5~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Mux5~1_combout\ = (\u_control|sel_dato_banco[0]~1_combout\ & (((!\u_control|sel_dato_banco[1]~0_combout\ & \u_alu|Mux5~3_combout\)))) # (!\u_control|sel_dato_banco[0]~1_combout\ & (\Mux5~0_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011000010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Mux5~0_combout\,
	datab => \u_control|sel_dato_banco[1]~0_combout\,
	datac => \u_alu|Mux5~3_combout\,
	datad => \u_control|sel_dato_banco[0]~1_combout\,
	combout => \Mux5~1_combout\);

-- Location: FF_X22_Y19_N5
\u_banco|registros~29\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	asdata => \Mux5~1_combout\,
	sload => VCC,
	ena => \u_banco|registros~47_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_banco|registros~29_q\);

-- Location: LCCOMB_X22_Y22_N26
\u_banco|registros~59\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_banco|registros~59_combout\ = (\u_ir|instruccion_guardada\(11) & (((\u_ir|instruccion_guardada\(10))))) # (!\u_ir|instruccion_guardada\(11) & ((\u_ir|instruccion_guardada\(10) & (\u_banco|registros~21_q\)) # (!\u_ir|instruccion_guardada\(10) & 
-- ((\u_banco|registros~13_q\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111000110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_banco|registros~21_q\,
	datab => \u_ir|instruccion_guardada\(11),
	datac => \u_banco|registros~13_q\,
	datad => \u_ir|instruccion_guardada\(10),
	combout => \u_banco|registros~59_combout\);

-- Location: LCCOMB_X22_Y22_N8
\u_banco|registros~60\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_banco|registros~60_combout\ = (\u_ir|instruccion_guardada\(11) & ((\u_banco|registros~59_combout\ & ((\u_banco|registros~37_q\))) # (!\u_banco|registros~59_combout\ & (\u_banco|registros~29_q\)))) # (!\u_ir|instruccion_guardada\(11) & 
-- (((\u_banco|registros~59_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111100001011000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_ir|instruccion_guardada\(11),
	datab => \u_banco|registros~29_q\,
	datac => \u_banco|registros~59_combout\,
	datad => \u_banco|registros~37_q\,
	combout => \u_banco|registros~60_combout\);

-- Location: LCCOMB_X24_Y20_N28
\u_ram|memoria~25\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_ram|memoria~25_combout\ = (\u_ram|memoria~22_combout\ & (\u_ram|memoria_rtl_0_bypass\(18))) # (!\u_ram|memoria~22_combout\ & ((\u_ram|memoria_rtl_0|auto_generated|ram_block1a1\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111001111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \u_ram|memoria~22_combout\,
	datac => \u_ram|memoria_rtl_0_bypass\(18),
	datad => \u_ram|memoria_rtl_0|auto_generated|ram_block1a1\,
	combout => \u_ram|memoria~25_combout\);

-- Location: FF_X24_Y20_N29
\u_ram|dato_salida[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_ram|memoria~25_combout\,
	ena => \u_ram|dato_salida[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_ram|dato_salida\(1));

-- Location: LCCOMB_X24_Y22_N12
\Mux6~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Mux6~0_combout\ = (\u_control|sel_dato_banco[1]~0_combout\ & (((\u_ram|dato_salida\(1) & !\u_interfaz|LessThan0~0_combout\)))) # (!\u_control|sel_dato_banco[1]~0_combout\ & (\u_ir|instruccion_guardada\(1)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000110010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_ir|instruccion_guardada\(1),
	datab => \u_ram|dato_salida\(1),
	datac => \u_interfaz|LessThan0~0_combout\,
	datad => \u_control|sel_dato_banco[1]~0_combout\,
	combout => \Mux6~0_combout\);

-- Location: LCCOMB_X24_Y22_N10
\u_alu|Mux6~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_alu|Mux6~0_combout\ = (\u_alu|Mux2~3_combout\ & ((\u_alu|Mux2~2_combout\) # ((!\u_alu|Add0~6_combout\) # (!\u_ir|instruccion_guardada\(14)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000101010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_alu|Mux2~3_combout\,
	datab => \u_alu|Mux2~2_combout\,
	datac => \u_ir|instruccion_guardada\(14),
	datad => \u_alu|Add0~6_combout\,
	combout => \u_alu|Mux6~0_combout\);

-- Location: LCCOMB_X24_Y22_N14
\u_alu|Mux6~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_alu|Mux6~2_combout\ = (\u_alu|Mux2~1_combout\ & (\u_banco|registros~54_combout\ $ (\u_alu|Mux2~2_combout\ $ (\u_alu|Mux6~0_combout\)))) # (!\u_alu|Mux2~1_combout\ & (((\u_alu|Mux2~2_combout\ & \u_alu|Mux6~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001110001100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_banco|registros~54_combout\,
	datab => \u_alu|Mux2~2_combout\,
	datac => \u_alu|Mux2~1_combout\,
	datad => \u_alu|Mux6~0_combout\,
	combout => \u_alu|Mux6~2_combout\);

-- Location: LCCOMB_X24_Y22_N20
\u_alu|Mux6~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_alu|Mux6~1_combout\ = (\u_banco|registros~54_combout\ & (!\u_alu|Mux2~1_combout\ & ((\u_alu|Mux2~2_combout\) # (\u_alu|Mux6~0_combout\)))) # (!\u_banco|registros~54_combout\ & (\u_alu|Mux2~2_combout\ $ (\u_alu|Mux2~1_combout\ $ 
-- (\u_alu|Mux6~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100101100011100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_banco|registros~54_combout\,
	datab => \u_alu|Mux2~2_combout\,
	datac => \u_alu|Mux2~1_combout\,
	datad => \u_alu|Mux6~0_combout\,
	combout => \u_alu|Mux6~1_combout\);

-- Location: LCCOMB_X24_Y22_N0
\u_alu|Mux6~3\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_alu|Mux6~3_combout\ = (\u_alu|Mux2~0_combout\ & (!\u_banco|registros~52_combout\)) # (!\u_alu|Mux2~0_combout\ & (\u_alu|Mux6~1_combout\ $ (((\u_banco|registros~52_combout\) # (!\u_alu|Mux6~2_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010001100111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_banco|registros~52_combout\,
	datab => \u_alu|Mux2~0_combout\,
	datac => \u_alu|Mux6~2_combout\,
	datad => \u_alu|Mux6~1_combout\,
	combout => \u_alu|Mux6~3_combout\);

-- Location: LCCOMB_X24_Y22_N26
\Mux6~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Mux6~1_combout\ = (\u_control|sel_dato_banco[0]~1_combout\ & (!\u_control|sel_dato_banco[1]~0_combout\ & ((\u_alu|Mux6~3_combout\)))) # (!\u_control|sel_dato_banco[0]~1_combout\ & (((\Mux6~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101110000001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_control|sel_dato_banco[1]~0_combout\,
	datab => \Mux6~0_combout\,
	datac => \u_control|sel_dato_banco[0]~1_combout\,
	datad => \u_alu|Mux6~3_combout\,
	combout => \Mux6~1_combout\);

-- Location: LCCOMB_X22_Y22_N2
\u_banco|registros~20feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_banco|registros~20feeder_combout\ = \Mux6~1_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \Mux6~1_combout\,
	combout => \u_banco|registros~20feeder_combout\);

-- Location: FF_X22_Y22_N3
\u_banco|registros~20\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_banco|registros~20feeder_combout\,
	ena => \u_banco|registros~48_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_banco|registros~20_q\);

-- Location: LCCOMB_X23_Y22_N22
\u_banco|registros~51\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_banco|registros~51_combout\ = (\u_ir|instruccion_guardada\(10) & (((\u_ir|instruccion_guardada\(11))))) # (!\u_ir|instruccion_guardada\(10) & ((\u_ir|instruccion_guardada\(11) & (\u_banco|registros~28_q\)) # (!\u_ir|instruccion_guardada\(11) & 
-- ((\u_banco|registros~12_q\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110001111100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_banco|registros~28_q\,
	datab => \u_ir|instruccion_guardada\(10),
	datac => \u_ir|instruccion_guardada\(11),
	datad => \u_banco|registros~12_q\,
	combout => \u_banco|registros~51_combout\);

-- Location: LCCOMB_X23_Y22_N16
\u_banco|registros~52\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_banco|registros~52_combout\ = (\u_banco|registros~51_combout\ & (((\u_banco|registros~36_q\) # (!\u_ir|instruccion_guardada\(10))))) # (!\u_banco|registros~51_combout\ & (\u_banco|registros~20_q\ & ((\u_ir|instruccion_guardada\(10)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100101011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_banco|registros~20_q\,
	datab => \u_banco|registros~36_q\,
	datac => \u_banco|registros~51_combout\,
	datad => \u_ir|instruccion_guardada\(10),
	combout => \u_banco|registros~52_combout\);

-- Location: LCCOMB_X23_Y21_N16
\u_ram|memoria_rtl_0_bypass[20]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_ram|memoria_rtl_0_bypass[20]~feeder_combout\ = \u_banco|registros~56_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \u_banco|registros~56_combout\,
	combout => \u_ram|memoria_rtl_0_bypass[20]~feeder_combout\);

-- Location: FF_X23_Y21_N17
\u_ram|memoria_rtl_0_bypass[20]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_ram|memoria_rtl_0_bypass[20]~feeder_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_ram|memoria_rtl_0_bypass\(20));

-- Location: LCCOMB_X26_Y20_N2
\u_ram|memoria~26\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_ram|memoria~26_combout\ = (\u_ram|memoria~22_combout\ & ((\u_ram|memoria_rtl_0_bypass\(20)))) # (!\u_ram|memoria~22_combout\ & (\u_ram|memoria_rtl_0|auto_generated|ram_block1a3\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_ram|memoria_rtl_0|auto_generated|ram_block1a3\,
	datac => \u_ram|memoria_rtl_0_bypass\(20),
	datad => \u_ram|memoria~22_combout\,
	combout => \u_ram|memoria~26_combout\);

-- Location: FF_X26_Y20_N3
\u_ram|dato_salida[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_ram|memoria~26_combout\,
	ena => \u_ram|dato_salida[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_ram|dato_salida\(3));

-- Location: LCCOMB_X26_Y20_N16
\Mux4~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Mux4~0_combout\ = (\u_control|sel_dato_banco[1]~0_combout\ & (((\u_ram|dato_salida\(3) & !\u_interfaz|LessThan0~0_combout\)))) # (!\u_control|sel_dato_banco[1]~0_combout\ & (\u_ir|instruccion_guardada\(3)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000110010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_ir|instruccion_guardada\(3),
	datab => \u_ram|dato_salida\(3),
	datac => \u_interfaz|LessThan0~0_combout\,
	datad => \u_control|sel_dato_banco[1]~0_combout\,
	combout => \Mux4~0_combout\);

-- Location: LCCOMB_X24_Y19_N8
\u_alu|Mux4~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_alu|Mux4~2_combout\ = (\u_alu|Mux2~0_combout\ & (!\u_banco|registros~56_combout\)) # (!\u_alu|Mux2~0_combout\ & ((\u_alu|Mux4~1_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011111100110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \u_banco|registros~56_combout\,
	datac => \u_alu|Mux2~0_combout\,
	datad => \u_alu|Mux4~1_combout\,
	combout => \u_alu|Mux4~2_combout\);

-- Location: LCCOMB_X21_Y19_N2
\Mux4~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Mux4~1_combout\ = (\u_control|sel_dato_banco[0]~1_combout\ & (((!\u_control|sel_dato_banco[1]~0_combout\ & \u_alu|Mux4~2_combout\)))) # (!\u_control|sel_dato_banco[0]~1_combout\ & (\Mux4~0_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011101000001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Mux4~0_combout\,
	datab => \u_control|sel_dato_banco[1]~0_combout\,
	datac => \u_control|sel_dato_banco[0]~1_combout\,
	datad => \u_alu|Mux4~2_combout\,
	combout => \Mux4~1_combout\);

-- Location: LCCOMB_X22_Y22_N12
\u_banco|registros~22feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_banco|registros~22feeder_combout\ = \Mux4~1_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \Mux4~1_combout\,
	combout => \u_banco|registros~22feeder_combout\);

-- Location: FF_X22_Y22_N13
\u_banco|registros~22\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_banco|registros~22feeder_combout\,
	ena => \u_banco|registros~48_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_banco|registros~22_q\);

-- Location: LCCOMB_X22_Y19_N20
\u_banco|registros~55\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_banco|registros~55_combout\ = (\u_ir|instruccion_guardada\(10) & (((\u_ir|instruccion_guardada\(11))))) # (!\u_ir|instruccion_guardada\(10) & ((\u_ir|instruccion_guardada\(11) & ((\u_banco|registros~30_q\))) # (!\u_ir|instruccion_guardada\(11) & 
-- (\u_banco|registros~14_q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110000100010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_banco|registros~14_q\,
	datab => \u_ir|instruccion_guardada\(10),
	datac => \u_banco|registros~30_q\,
	datad => \u_ir|instruccion_guardada\(11),
	combout => \u_banco|registros~55_combout\);

-- Location: LCCOMB_X22_Y22_N30
\u_banco|registros~56\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_banco|registros~56_combout\ = (\u_ir|instruccion_guardada\(10) & ((\u_banco|registros~55_combout\ & ((\u_banco|registros~38_q\))) # (!\u_banco|registros~55_combout\ & (\u_banco|registros~22_q\)))) # (!\u_ir|instruccion_guardada\(10) & 
-- (((\u_banco|registros~55_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111001110001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_banco|registros~22_q\,
	datab => \u_ir|instruccion_guardada\(10),
	datac => \u_banco|registros~38_q\,
	datad => \u_banco|registros~55_combout\,
	combout => \u_banco|registros~56_combout\);

-- Location: LCCOMB_X23_Y22_N14
\u_alu|resultado_alu~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_alu|resultado_alu~0_combout\ = \u_banco|registros~58_combout\ $ (\u_banco|registros~56_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \u_banco|registros~58_combout\,
	datad => \u_banco|registros~56_combout\,
	combout => \u_alu|resultado_alu~0_combout\);

-- Location: LCCOMB_X24_Y19_N26
\u_alu|Add0~14\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_alu|Add0~14_combout\ = (\u_ir|instruccion_guardada\(14) & \u_alu|Add0~12_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_ir|instruccion_guardada\(14),
	datad => \u_alu|Add0~12_combout\,
	combout => \u_alu|Add0~14_combout\);

-- Location: LCCOMB_X24_Y19_N0
\u_alu|Mux4~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_alu|Mux4~0_combout\ = (\u_alu|Mux2~2_combout\ & (\u_alu|resultado_alu~0_combout\ & ((\u_alu|Mux2~3_combout\)))) # (!\u_alu|Mux2~2_combout\ & (((\u_alu|Add0~14_combout\) # (!\u_alu|Mux2~3_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101100001010101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_alu|Mux2~2_combout\,
	datab => \u_alu|resultado_alu~0_combout\,
	datac => \u_alu|Add0~14_combout\,
	datad => \u_alu|Mux2~3_combout\,
	combout => \u_alu|Mux4~0_combout\);

-- Location: LCCOMB_X24_Y19_N2
\u_alu|Mux4~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_alu|Mux4~1_combout\ = (\u_alu|Mux2~1_combout\ & ((\u_banco|registros~56_combout\ & ((\u_banco|registros~58_combout\) # (!\u_alu|Mux4~0_combout\))) # (!\u_banco|registros~56_combout\ & (\u_banco|registros~58_combout\ & !\u_alu|Mux4~0_combout\)))) # 
-- (!\u_alu|Mux2~1_combout\ & (((\u_alu|Mux4~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101010110101000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_alu|Mux2~1_combout\,
	datab => \u_banco|registros~56_combout\,
	datac => \u_banco|registros~58_combout\,
	datad => \u_alu|Mux4~0_combout\,
	combout => \u_alu|Mux4~1_combout\);

-- Location: LCCOMB_X24_Y19_N28
\bandera_z~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bandera_z~2_combout\ = (!\u_alu|Mux5~3_combout\ & ((\u_alu|Mux2~0_combout\ & ((\u_banco|registros~56_combout\))) # (!\u_alu|Mux2~0_combout\ & (!\u_alu|Mux4~1_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000110100000001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_alu|Mux4~1_combout\,
	datab => \u_alu|Mux2~0_combout\,
	datac => \u_alu|Mux5~3_combout\,
	datad => \u_banco|registros~56_combout\,
	combout => \bandera_z~2_combout\);

-- Location: LCCOMB_X24_Y19_N18
\bandera_z~3\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bandera_z~3_combout\ = (!\u_alu|Mux0~3_combout\ & (!\u_alu|Mux3~3_combout\ & (!\u_alu|Mux1~3_combout\ & !\u_alu|Mux2~8_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_alu|Mux0~3_combout\,
	datab => \u_alu|Mux3~3_combout\,
	datac => \u_alu|Mux1~3_combout\,
	datad => \u_alu|Mux2~8_combout\,
	combout => \bandera_z~3_combout\);

-- Location: LCCOMB_X24_Y19_N10
\bandera_z~4\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bandera_z~4_combout\ = (!\u_alu|Mux7~3_combout\ & (\bandera_z~2_combout\ & (!\u_alu|Mux6~3_combout\ & \bandera_z~3_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000010000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_alu|Mux7~3_combout\,
	datab => \bandera_z~2_combout\,
	datac => \u_alu|Mux6~3_combout\,
	datad => \bandera_z~3_combout\,
	combout => \bandera_z~4_combout\);

-- Location: LCCOMB_X24_Y19_N4
\bandera_z~5\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bandera_z~5_combout\ = (!\reset~input_o\ & ((\u_control|estado_actual.EXEC_ALU~q\ & ((\bandera_z~4_combout\))) # (!\u_control|estado_actual.EXEC_ALU~q\ & (\bandera_z~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010000010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reset~input_o\,
	datab => \u_control|estado_actual.EXEC_ALU~q\,
	datac => \bandera_z~q\,
	datad => \bandera_z~4_combout\,
	combout => \bandera_z~5_combout\);

-- Location: FF_X24_Y19_N5
bandera_z : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \bandera_z~5_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \bandera_z~q\);

-- Location: LCCOMB_X23_Y20_N24
\u_pc|direccion[7]~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_pc|direccion[7]~0_combout\ = (!\u_control|estado_actual.EXEC_JMP~q\ & ((!\bandera_z~q\) # (!\u_control|estado_actual.EXEC_JZ~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001000101010101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_control|estado_actual.EXEC_JMP~q\,
	datab => \u_control|estado_actual.EXEC_JZ~q\,
	datad => \bandera_z~q\,
	combout => \u_pc|direccion[7]~0_combout\);

-- Location: LCCOMB_X24_Y21_N4
\u_pc|Add0~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_pc|Add0~2_combout\ = (\u_pc|direccion[7]~0_combout\ & (\u_pc|Add0~0_combout\)) # (!\u_pc|direccion[7]~0_combout\ & ((\reset~input_o\ & (\u_pc|Add0~0_combout\)) # (!\reset~input_o\ & ((\u_ir|instruccion_guardada\(0))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101110101000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_pc|Add0~0_combout\,
	datab => \u_pc|direccion[7]~0_combout\,
	datac => \reset~input_o\,
	datad => \u_ir|instruccion_guardada\(0),
	combout => \u_pc|Add0~2_combout\);

-- Location: FF_X24_Y21_N5
\u_pc|direccion[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_pc|Add0~2_combout\,
	sclr => \reset~input_o\,
	ena => \u_pc|direccion[7]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_pc|direccion\(0));

-- Location: LCCOMB_X23_Y22_N4
\u_ir|instruccion_guardada~9\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_ir|instruccion_guardada~9_combout\ = (!\reset~input_o\ & \u_rom|Mux12_rtl_0|auto_generated|ram_block1a5\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reset~input_o\,
	datad => \u_rom|Mux12_rtl_0|auto_generated|ram_block1a5\,
	combout => \u_ir|instruccion_guardada~9_combout\);

-- Location: FF_X23_Y22_N5
\u_ir|instruccion_guardada[12]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_ir|instruccion_guardada~9_combout\,
	ena => \u_ir|instruccion_guardada~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_ir|instruccion_guardada\(12));

-- Location: LCCOMB_X22_Y20_N10
\u_control|Mux0~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_control|Mux0~0_combout\ = (\u_ir|instruccion_guardada\(14) & (((!\u_ir|instruccion_guardada\(15))))) # (!\u_ir|instruccion_guardada\(14) & ((\u_ir|instruccion_guardada\(12)) # ((\u_ir|instruccion_guardada\(13)) # (\u_ir|instruccion_guardada\(15)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001111111110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_ir|instruccion_guardada\(12),
	datab => \u_ir|instruccion_guardada\(14),
	datac => \u_ir|instruccion_guardada\(13),
	datad => \u_ir|instruccion_guardada\(15),
	combout => \u_control|Mux0~0_combout\);

-- Location: LCCOMB_X22_Y20_N0
\u_control|WideOr1~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_control|WideOr1~0_combout\ = (!\u_control|estado_actual.FETCH_IR~q\ & (!\u_control|estado_actual.LOAD_DIR~q\ & (\u_control|estado_actual.FETCH_DIR~q\ & !\u_control|estado_actual.DECODE~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_control|estado_actual.FETCH_IR~q\,
	datab => \u_control|estado_actual.LOAD_DIR~q\,
	datac => \u_control|estado_actual.FETCH_DIR~q\,
	datad => \u_control|estado_actual.DECODE~q\,
	combout => \u_control|WideOr1~0_combout\);

-- Location: LCCOMB_X22_Y20_N30
\u_control|estado_actual~22\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_control|estado_actual~22_combout\ = (!\u_control|WideOr1~0_combout\ & (!\reset~input_o\ & ((\u_control|Mux0~0_combout\) # (!\u_control|estado_actual.DECODE~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000001000000011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_control|Mux0~0_combout\,
	datab => \u_control|WideOr1~0_combout\,
	datac => \reset~input_o\,
	datad => \u_control|estado_actual.DECODE~q\,
	combout => \u_control|estado_actual~22_combout\);

-- Location: FF_X22_Y20_N31
\u_control|estado_actual.FETCH_DIR\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_control|estado_actual~22_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_control|estado_actual.FETCH_DIR~q\);

-- Location: LCCOMB_X22_Y20_N12
\u_control|estado_actual~19\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_control|estado_actual~19_combout\ = (!\u_control|estado_actual.FETCH_DIR~q\ & !\reset~input_o\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000010100000101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_control|estado_actual.FETCH_DIR~q\,
	datac => \reset~input_o\,
	combout => \u_control|estado_actual~19_combout\);

-- Location: FF_X22_Y20_N13
\u_control|estado_actual.FETCH_IR\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_control|estado_actual~19_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_control|estado_actual.FETCH_IR~q\);

-- Location: LCCOMB_X23_Y20_N18
\u_ir|instruccion_guardada~7\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_ir|instruccion_guardada~7_combout\ = (!\reset~input_o\ & ((\u_control|estado_actual.FETCH_IR~q\ & ((\u_rom|Mux12_rtl_0|auto_generated|ram_block1a0~portadataout\))) # (!\u_control|estado_actual.FETCH_IR~q\ & (\u_ir|instruccion_guardada\(0)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010000010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reset~input_o\,
	datab => \u_control|estado_actual.FETCH_IR~q\,
	datac => \u_ir|instruccion_guardada\(0),
	datad => \u_rom|Mux12_rtl_0|auto_generated|ram_block1a0~portadataout\,
	combout => \u_ir|instruccion_guardada~7_combout\);

-- Location: LCCOMB_X23_Y20_N26
\u_ir|instruccion_guardada[0]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_ir|instruccion_guardada[0]~feeder_combout\ = \u_ir|instruccion_guardada~7_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \u_ir|instruccion_guardada~7_combout\,
	combout => \u_ir|instruccion_guardada[0]~feeder_combout\);

-- Location: FF_X23_Y20_N27
\u_ir|instruccion_guardada[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_ir|instruccion_guardada[0]~feeder_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_ir|instruccion_guardada\(0));

-- Location: LCCOMB_X24_Y20_N30
\u_ram|memoria_rtl_0_bypass[17]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_ram|memoria_rtl_0_bypass[17]~feeder_combout\ = \u_banco|registros~44_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \u_banco|registros~44_combout\,
	combout => \u_ram|memoria_rtl_0_bypass[17]~feeder_combout\);

-- Location: FF_X24_Y20_N31
\u_ram|memoria_rtl_0_bypass[17]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_ram|memoria_rtl_0_bypass[17]~feeder_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_ram|memoria_rtl_0_bypass\(17));

-- Location: LCCOMB_X24_Y20_N16
\u_ram|memoria~23\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_ram|memoria~23_combout\ = (\u_ram|memoria~22_combout\ & (\u_ram|memoria_rtl_0_bypass\(17))) # (!\u_ram|memoria~22_combout\ & ((\u_ram|memoria_rtl_0|auto_generated|ram_block1a0~portbdataout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111001111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \u_ram|memoria~22_combout\,
	datac => \u_ram|memoria_rtl_0_bypass\(17),
	datad => \u_ram|memoria_rtl_0|auto_generated|ram_block1a0~portbdataout\,
	combout => \u_ram|memoria~23_combout\);

-- Location: FF_X24_Y20_N17
\u_ram|dato_salida[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_ram|memoria~23_combout\,
	ena => \u_ram|dato_salida[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_ram|dato_salida\(0));

-- Location: LCCOMB_X23_Y21_N20
\u_interfaz|lectura_puerto~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_interfaz|lectura_puerto~0_combout\ = (!\u_control|estado_actual.EXEC_STORE~q\ & \u_control|estado_actual.LOAD_DIR~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \u_control|estado_actual.EXEC_STORE~q\,
	datad => \u_control|estado_actual.LOAD_DIR~q\,
	combout => \u_interfaz|lectura_puerto~0_combout\);

-- Location: IOIBUF_X23_Y29_N22
\sw_luz~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_sw_luz,
	o => \sw_luz~input_o\);

-- Location: LCCOMB_X22_Y21_N8
\u_interfaz|sw_etapa_1~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_interfaz|sw_etapa_1~1_combout\ = (!\reset~input_o\ & \sw_luz~input_o\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011000000110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \reset~input_o\,
	datac => \sw_luz~input_o\,
	combout => \u_interfaz|sw_etapa_1~1_combout\);

-- Location: FF_X22_Y21_N9
\u_interfaz|sw_etapa_1[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_interfaz|sw_etapa_1~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_interfaz|sw_etapa_1\(0));

-- Location: LCCOMB_X22_Y21_N24
\u_interfaz|sw_etapa_2~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_interfaz|sw_etapa_2~1_combout\ = (\u_interfaz|sw_etapa_1\(0) & !\reset~input_o\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \u_interfaz|sw_etapa_1\(0),
	datad => \reset~input_o\,
	combout => \u_interfaz|sw_etapa_2~1_combout\);

-- Location: FF_X22_Y21_N25
\u_interfaz|sw_etapa_2[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_interfaz|sw_etapa_2~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_interfaz|sw_etapa_2\(0));

-- Location: IOIBUF_X21_Y29_N15
\sw_ventilacion~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_sw_ventilacion,
	o => \sw_ventilacion~input_o\);

-- Location: LCCOMB_X22_Y21_N22
\u_interfaz|sw_etapa_1~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_interfaz|sw_etapa_1~2_combout\ = (\sw_ventilacion~input_o\ & !\reset~input_o\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \sw_ventilacion~input_o\,
	datad => \reset~input_o\,
	combout => \u_interfaz|sw_etapa_1~2_combout\);

-- Location: FF_X22_Y21_N23
\u_interfaz|sw_etapa_1[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_interfaz|sw_etapa_1~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_interfaz|sw_etapa_1\(1));

-- Location: LCCOMB_X22_Y21_N26
\u_interfaz|sw_etapa_2~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_interfaz|sw_etapa_2~2_combout\ = (\u_interfaz|sw_etapa_1\(1) & !\reset~input_o\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \u_interfaz|sw_etapa_1\(1),
	datad => \reset~input_o\,
	combout => \u_interfaz|sw_etapa_2~2_combout\);

-- Location: FF_X22_Y21_N27
\u_interfaz|sw_etapa_2[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_interfaz|sw_etapa_2~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_interfaz|sw_etapa_2\(1));

-- Location: LCCOMB_X22_Y21_N28
\u_interfaz|lectura_puerto~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_interfaz|lectura_puerto~1_combout\ = (\u_ir|instruccion_guardada\(1) & (((\u_ir|instruccion_guardada\(0))))) # (!\u_ir|instruccion_guardada\(1) & ((\u_ir|instruccion_guardada\(0) & ((\u_interfaz|sw_etapa_2\(1)))) # (!\u_ir|instruccion_guardada\(0) & 
-- (\u_interfaz|sw_etapa_2\(0)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101001000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_ir|instruccion_guardada\(1),
	datab => \u_interfaz|sw_etapa_2\(0),
	datac => \u_interfaz|sw_etapa_2\(1),
	datad => \u_ir|instruccion_guardada\(0),
	combout => \u_interfaz|lectura_puerto~1_combout\);

-- Location: IOIBUF_X41_Y21_N8
\sw_modo~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_sw_modo,
	o => \sw_modo~input_o\);

-- Location: LCCOMB_X22_Y21_N14
\u_interfaz|sw_etapa_1~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_interfaz|sw_etapa_1~0_combout\ = (!\reset~input_o\ & \sw_modo~input_o\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \reset~input_o\,
	datad => \sw_modo~input_o\,
	combout => \u_interfaz|sw_etapa_1~0_combout\);

-- Location: FF_X22_Y21_N15
\u_interfaz|sw_etapa_1[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_interfaz|sw_etapa_1~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_interfaz|sw_etapa_1\(2));

-- Location: LCCOMB_X22_Y21_N30
\u_interfaz|sw_etapa_2~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_interfaz|sw_etapa_2~0_combout\ = (\u_interfaz|sw_etapa_1\(2) & !\reset~input_o\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \u_interfaz|sw_etapa_1\(2),
	datad => \reset~input_o\,
	combout => \u_interfaz|sw_etapa_2~0_combout\);

-- Location: FF_X22_Y21_N31
\u_interfaz|sw_etapa_2[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_interfaz|sw_etapa_2~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_interfaz|sw_etapa_2\(2));

-- Location: LCCOMB_X26_Y21_N12
\u_interfaz|Mux0~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_interfaz|Mux0~0_combout\ = (!\u_ir|instruccion_guardada\(3) & (!\u_ir|instruccion_guardada\(2) & (\u_ir|instruccion_guardada\(5) & \u_ir|instruccion_guardada\(4))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_ir|instruccion_guardada\(3),
	datab => \u_ir|instruccion_guardada\(2),
	datac => \u_ir|instruccion_guardada\(5),
	datad => \u_ir|instruccion_guardada\(4),
	combout => \u_interfaz|Mux0~0_combout\);

-- Location: LCCOMB_X22_Y21_N10
\u_interfaz|lectura_puerto~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_interfaz|lectura_puerto~2_combout\ = (\u_interfaz|Mux0~0_combout\ & ((\u_ir|instruccion_guardada\(1) & (!\u_interfaz|lectura_puerto~1_combout\ & \u_interfaz|sw_etapa_2\(2))) # (!\u_ir|instruccion_guardada\(1) & 
-- (\u_interfaz|lectura_puerto~1_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110010000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_ir|instruccion_guardada\(1),
	datab => \u_interfaz|lectura_puerto~1_combout\,
	datac => \u_interfaz|sw_etapa_2\(2),
	datad => \u_interfaz|Mux0~0_combout\,
	combout => \u_interfaz|lectura_puerto~2_combout\);

-- Location: LCCOMB_X22_Y21_N18
\u_interfaz|lectura_puerto~3\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_interfaz|lectura_puerto~3_combout\ = (!\reset~input_o\ & ((\u_interfaz|lectura_puerto~0_combout\ & ((\u_interfaz|lectura_puerto~2_combout\))) # (!\u_interfaz|lectura_puerto~0_combout\ & (\u_interfaz|lectura_puerto\(0)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001000010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_interfaz|lectura_puerto~0_combout\,
	datab => \reset~input_o\,
	datac => \u_interfaz|lectura_puerto\(0),
	datad => \u_interfaz|lectura_puerto~2_combout\,
	combout => \u_interfaz|lectura_puerto~3_combout\);

-- Location: FF_X22_Y21_N19
\u_interfaz|lectura_puerto[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_interfaz|lectura_puerto~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_interfaz|lectura_puerto\(0));

-- Location: LCCOMB_X23_Y20_N14
\Mux7~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Mux7~2_combout\ = (\u_ir|instruccion_guardada\(4) & ((\u_ir|instruccion_guardada\(5) & ((\u_interfaz|lectura_puerto\(0)))) # (!\u_ir|instruccion_guardada\(5) & (\u_ram|dato_salida\(0))))) # (!\u_ir|instruccion_guardada\(4) & (((\u_ram|dato_salida\(0)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111100001110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_ir|instruccion_guardada\(4),
	datab => \u_ir|instruccion_guardada\(5),
	datac => \u_ram|dato_salida\(0),
	datad => \u_interfaz|lectura_puerto\(0),
	combout => \Mux7~2_combout\);

-- Location: LCCOMB_X21_Y19_N4
\Mux7~3\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Mux7~3_combout\ = (!\u_control|sel_dato_banco[0]~1_combout\ & ((\u_control|sel_dato_banco[1]~0_combout\ & ((\Mux7~2_combout\))) # (!\u_control|sel_dato_banco[1]~0_combout\ & (\u_ir|instruccion_guardada\(0)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011100010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_ir|instruccion_guardada\(0),
	datab => \u_control|sel_dato_banco[1]~0_combout\,
	datac => \Mux7~2_combout\,
	datad => \u_control|sel_dato_banco[0]~1_combout\,
	combout => \Mux7~3_combout\);

-- Location: LCCOMB_X21_Y19_N20
\Mux7~4\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Mux7~4_combout\ = (\Mux7~3_combout\) # ((!\reset~input_o\ & (\u_control|estado_actual.EXEC_ALU~q\ & \u_alu|Mux7~3_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011101010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Mux7~3_combout\,
	datab => \reset~input_o\,
	datac => \u_control|estado_actual.EXEC_ALU~q\,
	datad => \u_alu|Mux7~3_combout\,
	combout => \Mux7~4_combout\);

-- Location: FF_X21_Y19_N21
\u_banco|registros~35\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \Mux7~4_combout\,
	ena => \u_banco|registros~50_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_banco|registros~35_q\);

-- Location: LCCOMB_X22_Y22_N6
\u_banco|registros~43\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_banco|registros~43_combout\ = (\u_ir|instruccion_guardada\(11) & (((\u_ir|instruccion_guardada\(10))))) # (!\u_ir|instruccion_guardada\(11) & ((\u_ir|instruccion_guardada\(10) & (\u_banco|registros~19_q\)) # (!\u_ir|instruccion_guardada\(10) & 
-- ((\u_banco|registros~11_q\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111000110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_banco|registros~19_q\,
	datab => \u_ir|instruccion_guardada\(11),
	datac => \u_banco|registros~11_q\,
	datad => \u_ir|instruccion_guardada\(10),
	combout => \u_banco|registros~43_combout\);

-- Location: LCCOMB_X22_Y22_N20
\u_banco|registros~44\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_banco|registros~44_combout\ = (\u_ir|instruccion_guardada\(11) & ((\u_banco|registros~43_combout\ & (\u_banco|registros~35_q\)) # (!\u_banco|registros~43_combout\ & ((\u_banco|registros~27_q\))))) # (!\u_ir|instruccion_guardada\(11) & 
-- (((\u_banco|registros~43_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011101111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_banco|registros~35_q\,
	datab => \u_ir|instruccion_guardada\(11),
	datac => \u_banco|registros~27_q\,
	datad => \u_banco|registros~43_combout\,
	combout => \u_banco|registros~44_combout\);

-- Location: LCCOMB_X22_Y21_N20
\u_interfaz|salida_luz~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_interfaz|salida_luz~0_combout\ = (\u_ir|instruccion_guardada\(1) & (\u_ir|instruccion_guardada\(0) & (\u_control|estado_actual.EXEC_STORE~q\ & \u_interfaz|Mux0~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_ir|instruccion_guardada\(1),
	datab => \u_ir|instruccion_guardada\(0),
	datac => \u_control|estado_actual.EXEC_STORE~q\,
	datad => \u_interfaz|Mux0~0_combout\,
	combout => \u_interfaz|salida_luz~0_combout\);

-- Location: LCCOMB_X22_Y21_N0
\u_interfaz|salida_luz~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_interfaz|salida_luz~1_combout\ = (!\reset~input_o\ & ((\u_interfaz|salida_luz~0_combout\ & (\u_banco|registros~44_combout\)) # (!\u_interfaz|salida_luz~0_combout\ & ((\u_interfaz|salida_luz~q\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000010111000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_banco|registros~44_combout\,
	datab => \u_interfaz|salida_luz~0_combout\,
	datac => \u_interfaz|salida_luz~q\,
	datad => \reset~input_o\,
	combout => \u_interfaz|salida_luz~1_combout\);

-- Location: FF_X22_Y21_N1
\u_interfaz|salida_luz\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_interfaz|salida_luz~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_interfaz|salida_luz~q\);

-- Location: LCCOMB_X23_Y20_N2
\u_interfaz|salida_ventilacion~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_interfaz|salida_ventilacion~0_combout\ = (\u_ir|instruccion_guardada\(4) & (!\u_ir|instruccion_guardada\(3) & (!\u_ir|instruccion_guardada\(0) & \u_ir|instruccion_guardada\(5))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000001000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_ir|instruccion_guardada\(4),
	datab => \u_ir|instruccion_guardada\(3),
	datac => \u_ir|instruccion_guardada\(0),
	datad => \u_ir|instruccion_guardada\(5),
	combout => \u_interfaz|salida_ventilacion~0_combout\);

-- Location: LCCOMB_X23_Y20_N6
\u_interfaz|salida_ventilacion~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_interfaz|salida_ventilacion~1_combout\ = (\u_control|estado_actual.EXEC_STORE~q\ & (!\u_ir|instruccion_guardada\(1) & (\u_ir|instruccion_guardada\(2) & \u_interfaz|salida_ventilacion~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_control|estado_actual.EXEC_STORE~q\,
	datab => \u_ir|instruccion_guardada\(1),
	datac => \u_ir|instruccion_guardada\(2),
	datad => \u_interfaz|salida_ventilacion~0_combout\,
	combout => \u_interfaz|salida_ventilacion~1_combout\);

-- Location: LCCOMB_X26_Y20_N24
\u_interfaz|salida_ventilacion~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_interfaz|salida_ventilacion~2_combout\ = (!\reset~input_o\ & ((\u_interfaz|salida_ventilacion~1_combout\ & ((\u_banco|registros~44_combout\))) # (!\u_interfaz|salida_ventilacion~1_combout\ & (\u_interfaz|salida_ventilacion~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010000010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reset~input_o\,
	datab => \u_interfaz|salida_ventilacion~1_combout\,
	datac => \u_interfaz|salida_ventilacion~q\,
	datad => \u_banco|registros~44_combout\,
	combout => \u_interfaz|salida_ventilacion~2_combout\);

-- Location: FF_X26_Y20_N25
\u_interfaz|salida_ventilacion\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_interfaz|salida_ventilacion~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_interfaz|salida_ventilacion~q\);

ww_salida_luz <= \salida_luz~output_o\;

ww_salida_ventilacion <= \salida_ventilacion~output_o\;
END structure;


