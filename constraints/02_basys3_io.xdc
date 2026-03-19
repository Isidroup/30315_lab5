# --------------------------------------------------------------------------------
# Archivo: 02_basys3_io.xdc
# Descripcion: Asignacion de pines y configuracion de voltaje para Basys3
# --------------------------------------------------------------------------------

# 1. Reloj del sistema
set_property PACKAGE_PIN W5  [get_ports {CLK}]

# 2. Entradas (Reset externo activo en bajo)
set_property PACKAGE_PIN T18 [get_ports {RST}]

# 3. Salidas (UART TX)
set_property PACKAGE_PIN A18 [get_ports {TX}]

# --------------------------------------------------------------------------
# Configuracion electrica y de dispositivo
# --------------------------------------------------------------------------

# Estandar de E/S: LVCMOS33 para todos los puertos (alimentacion de 3.3 V)
set_property IOSTANDARD LVCMOS33 [get_ports {CLK RST}]
set_property IOSTANDARD LVCMOS33 [get_ports {TX}]

# Voltaje de referencia de configuracion y de los bancos de I/O
set_property CFGBVS VCCO        [current_design]
set_property CONFIG_VOLTAGE 3.3 [current_design]

# --------------------------------------------------------------------------
# NOTA SOBRE LA ASIGNACION DE PINES:
# Los pines aqui definidos corresponden a la placa Basys3 (Artix-7).
# Si se utiliza una placa o FPGA diferente, consultar la documentacion
# del fabricante para actualizar la asignacion de pines y los estandares
# electricos correspondientes.
# --------------------------------------------------------------------------
