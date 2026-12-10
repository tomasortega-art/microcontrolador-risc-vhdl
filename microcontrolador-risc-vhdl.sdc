# Reloj integrado de la DE0: 50 MHz = 20 ns.
create_clock -name clk -period 20.000 [get_ports {clk}]
derive_clock_uncertainty

# Entradas asincronas: la interfaz IO las sincroniza con dos registros.
# No existe un reloj externo asociado a los interruptores.
set_false_path -from [get_ports {sw_luz sw_ventilacion sw_modo}]

# LED y ventilador: salidas sin interfaz externa sincronizada.
# Los caminos internos entre registros conservan su analisis temporal.
<Q58679-+