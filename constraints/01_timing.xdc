# --------------------------------------------------------------------------------
# Archivo: 01_timing.xdc
# Descripcion: Restricciones de temporizacion para el generador senoidal
# --------------------------------------------------------------------------------

# 1. Definicion del Reloj Maestro (100 MHz)
# CLK es el reloj principal del diseno y sirve como referencia temporal para
# toda la logica secuencial interna.
#
# Con `create_clock` se define un reloj de 100 MHz, con periodo de 10 ns y
# ciclo de trabajo del 50 %, para que Vivado pueda analizar setup/hold y
# calcular holguras en los caminos sincronizados a este reloj.
create_clock -add -name sys_clk -period 10.00 -waveform {0 5} [get_ports CLK]

# 2. Entradas Asincronas (Reset externo)
# RST es una entrada asincrona respecto a `sys_clk`, por lo que puede
# cambiar en cualquier instante sin relacion de fase fija con el reloj interno.
#
# Con `set_false_path -from` se excluyen del analisis temporal los caminos cuyo
# origen es este puerto. Asi se evita exigir un cierre de timing que no puede
# modelarse de forma determinista en una entrada asincrona.
set_false_path -from [get_ports RST]

# 3. Salidas Asincronas (UART TX)
# La salida TX se entrega a un dispositivo externo sin un reloj compartido que
# permita imponer requisitos de setup/hold en el pin de salida.
#
# Con `set_false_path -to` se evita que Vivado intente verificar timing hasta
# este puerto. La excepcion afecta solo al tramo final hacia TX; la logica
# interna previa sigue analizandose con normalidad.
set_false_path -to [get_ports TX]

# 4. Propiedad EXTRACT_ENABLE para los registros del oscilador
# Los registros `si_reg_reg*` y `sq_reg_reg*` disponen de una senal de
# habilitacion de carga (clock enable) que controla cuando se actualiza
# su contenido.
#
# Con `EXTRACT_ENABLE "yes"` se indica a Vivado que debe mapear esa senal
# sobre el pin CE dedicado del biestable hardware, en lugar de implementarla
# como logica combinacional en la entrada D.
# Esto mejora la calidad del routeado y mantiene el control de, carga lo mas
# cerca posible de los biestables.
set_property EXTRACT_ENABLE "yes" [get_cells -hierarchical {si_reg_reg* sq_reg_reg*}]

# 5. Caminos Multicycle en los registros si/sq
# Los registros `si_reg_reg*` y `sq_reg_reg*` pertenecen a una parte del diseno
# cuyo resultado util no necesita propagarse en un unico ciclo de reloj.
#
# Con esta restriccion de `setup` se indica a Vivado que los caminos entre esos
# registros disponen de 10 ciclos de `sys_clk` para estabilizarse. Esto relaja
# el requisito temporal cuando la transferencia funcional entre registros ocurre
# a un ritmo inferior al del reloj maestro.
set_multicycle_path 10   -setup \
    -from [get_cells -hierarchical {si_reg_reg* sq_reg_reg*}] \
    -to   [get_cells -hierarchical {si_reg_reg* sq_reg_reg*}]

# La restriccion de `hold` asociada debe ajustarse a `N-1` ciclos para mantener
# coherente el analisis temporal tras aplicar el multicycle de `setup`.
#
# En este caso, al usar 10 ciclos para `setup`, se fijan 9 ciclos para `hold`.
# Asi se evita que Vivado interprete incorrectamente la ventana de captura y se
# conserva un analisis consistente de estos mismos caminos multicycle.
set_multicycle_path 9 -hold \
    -from [get_cells -hierarchical {si_reg_reg* sq_reg_reg*}] \
    -to   [get_cells -hierarchical {si_reg_reg* sq_reg_reg*}]

# --------------------------------------------------------------------------------
# RESUMEN DE ESTRATEGIA:
# - Reloj maestro:    define la base temporal del analisis interno del diseno.
# - False paths:      excluyen los trayectos asincronos de entrada y salida.
# - EXTRACT_ENABLE:   fuerza el uso del pin CE dedicado en los biestables del
#                     oscilador, mejorando la calidad de la implementacion fisica.
# - Multicycle paths: amplian la ventana temporal de los caminos entre registros
#                     `si_reg_reg*` y `sq_reg_reg*` para reflejar que se
#                     actualizan cada 10 ciclos de reloj.
# --------------------------------------------------------------------------------
