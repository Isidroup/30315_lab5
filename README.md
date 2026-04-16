# Lab 5: Generador Senoidal en Cuadratura (Electrónica Digital)

Este repositorio contiene la implementación en VHDL de un **Generador Senoidal en Cuadratura Modular** para la FPGA Digilent Basys 3 (Artix-7). El proyecto forma parte del curso de Electrónica Digital (581-30315) de la Universidad de Zaragoza.

## Descripción del Proyecto

El sistema genera dos señales senoidales de 8 bits (en fase y en cuadratura) a una frecuencia específica utilizando el algoritmo del oscilador digital **Levine/Vicanek**. Los datos se procesan a través de un flujo modular y se transmiten mediante una interfaz UART para su visualización en tiempo real.

### Especificaciones Técnicas
- **Frecuencia de salida ($f_o$):** 293 Hz (Nota: RE4).
- **Frecuencia de muestreo ($f_s$):** 8 kHz.
- **Formato de datos:** 8 bits, complemento a 2.
- **Interfaz:** AXI4-Stream (handshake TVALID/TREADY).
- **Configuración UART:**  8n1 (8 bits de datos, sin paridad, 1 bit de parada).
- **Reloj:** 100 MHz (interno de la placa Basys 3).

## Arquitectura

El diseño sigue un enfoque estrictamente modular con alta cohesión y bajo acoplamiento.

### Puertos del Sistema (Top-Level)

| Puerto | Dirección |    Tipo     | Descripción                           | Pin (Basys 3) |
|:-------|:---------:|:-----------:|:--------------------------------------|:-------------:|
| `CLK`  |  Entrada  | `std_logic` | Reloj maestro del sistema (100 MHz)   |     `W5`      |
| `RST`  |  Entrada  | `std_logic` | Reset externo asíncrono (activo alto) |     `T18`     |
| `TX`   |  Salida   | `std_logic` | Salida de datos serie (UART)          |     `A18`     |


## Estructura de Directorios

```
30315_lab5/
├── README.md                     # Este archivo
├── constraints/                  # Restricciones de diseño
│   ├── 01_timing.xdc             # Restricciones de timing
│   └── 02_basys3_io.xdc          # Mapeo de I/O Basys3
├── rtl/                          # Código RTL
├── sim/                          # Simulación
├── prompts/                      # Prompts para generación con IA
│   ├── vhdl_rules.yaml           # Reglas de codificaciónVHDL
│   └── prompts_lab5.md           # Prompts específicos para el laboratorio
├── scripts/                      # Scripts de automatización
│   ├── lab.tcl                   # Script TCL para crear proyecto Vivado
│   └── lab_win.tcl               # Script TCL para crear proyecto Vivado (windows)
└── vivado/                       # Proyecto Vivado (generado)
```



---
**Asignatura:** Electrónica Digital (581-30315)
**Curso Académico:** 2025/26
**Universidad:** Universidad de Zaragoza
