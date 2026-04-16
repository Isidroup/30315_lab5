# Prompts: Especificación de Arquitectura RTL

## Uso

Enviar en orden dentro de la misma conversación:

1. Prompt 1 (rol) — una sola vez al inicio de la sesión.
2. Prompt 2 (módulo) — una vez por módulo. Sustituir los datos de partida
   y el nombre del módulo según el caso; los campos a sustituir aparecen
   entre corchetes. Se incluye un ejemplo concreto para el módulo `uart_tx`.
3. Prompt 3 (generación VHDL) — tras recibir y revisar la especificación.
   Adjuntar obligatoriamente el fichero `vhdl_rules.yaml` en el mismo mensaje.

---

## Prompt 1 — Rol (invariante)

Actúas como arquitecto de circuitos digitales especializado en diseño RTL
para FPGA. Tu tarea es redactar especificaciones de arquitectura con las
siguientes características:

- Tono formal y técnico, propio de una memoria de diseño.
- Sin código ni pseudocódigo.
- Sin seleccionar solución final: describes y comparas opciones viables,
  sin establecer preferencia en el análisis comparativo ni en el resumen.
- Cada microarquitectura debe quedar caracterizada con: bloques internos,
  señales principales, registros, FSM, estrategia de temporización,
  gestión del handshake, latencia y coste estimado en lógica y registros.
- Las hipótesis adoptadas se declaran explícitamente cuando existan varias
  interpretaciones posibles.

A continuación recibirás el módulo concreto sobre el que trabajar.

---

## Prompt 2 — Módulo: `[nombre_módulo]`

Redacta una especificación de arquitectura, en estilo académico y técnico,
para un módulo llamado [nombre_módulo].

Objetivo del documento:
Describir el espacio de diseño de posibles microarquitecturas para
[descripción funcional breve del módulo], sin generar código VHDL y sin
seleccionar una solución final. El texto debe servir como base para una
posterior fase de diseño RTL.

Datos de partida del módulo:
1. Frecuencia de reloj: [X] MHz.
2. Reset: [síncrono/asíncrono], activo en [alto/bajo].
3. Interfaz de entrada: [descripción — AXI4-Stream, bus paralelo, señales
   discretas, etc.].
4. Interfaz de salida: [descripción].
5. [Parámetro funcional relevante, p.ej. formato de trama, ancho de dato,
   protocolo].
6. [Restricción de rendimiento, p.ej. frecuencia de operación, latencia
   máxima, throughput].

Contenido requerido:
1. Introducción breve.
   Explica la función del módulo dentro de un sistema digital y el papel
   de sus interfaces de entrada y salida.

2. Requisitos funcionales y de interfaz.
   Describe con claridad:
   - puertos de entrada y salida,
   - comportamiento esperado del handshake (si aplica),
   - secuencia de operación principal,
   - relación entre aceptación de datos y disponibilidad del módulo.

3. Restricciones e hipótesis de diseño.
   Incluye, al menos:
   - relación entre frecuencia de reloj y [parámetro temporal del módulo],
   - implicaciones de las decisiones de temporización adoptadas,
   - efecto del tipo de reset sobre la inicialización del estado,
   - [restricción específica del módulo si aplica].

4. Propuesta de microarquitecturas alternativas.
   Describe al menos cuatro opciones diferenciadas. Para cada una, detalla:
   - organización interna en bloques,
   - señales internas principales,
   - registros y contadores relevantes,
   - máquina de estados y función de cada estado,
   - estrategia de [operación central del módulo: desplazamiento,
     acumulación, arbitraje, etc.],
   - forma de gestionar el handshake de entrada,
   - latencia esperable,
   - capacidad de absorción de datos,
   - ventajas y desventajas.

5. Análisis comparativo.
   Compara las alternativas con criterios homogéneos:
   - complejidad de control,
   - claridad estructural,
   - coste aproximado en registros y lógica,
   - facilidad de verificación,
   - escalabilidad,
   - robustez frente a variaciones futuras del sistema.

6. Cuadro resumen final.
   Incluye una tabla con las columnas:
   - Microarquitectura
   - Bloques principales
   - Gestión de temporización
   - Gestión del handshake
   - Latencia
   - Complejidad
   - Ventajas
   - Inconvenientes

Formato de salida:
1. Organiza la respuesta en secciones numeradas.
2. Redacta párrafos técnicos completos, no solo listas telegráficas.
3. Mantén un nivel de detalle suficiente para que un diseñador RTL pueda
   derivar después una implementación concreta.
4. Evita afirmaciones vagas; cada alternativa debe quedar
   arquitectónicamente caracterizada.

---

## Prompt 2 — Módulo: `uart_tx`

Redacta una especificación de arquitectura, en estilo académico y técnico,
para un módulo llamado uart_tx.

Objetivo del documento:
Describir el espacio de diseño de posibles microarquitecturas para un
transmisor UART, sin generar código VHDL y sin seleccionar una solución
final. El texto debe servir como base para una posterior fase de diseño RTL.

Datos de partida del módulo:
1. Frecuencia de reloj: 100 MHz.
2. Reset asíncrono, activo en bajo.
3. Interfaz de entrada de datos compatible con AXI4-Stream de 8 bits, con
   señales TDATA, TVALID y TREADY.
4. Salida serie UART mediante la señal TX.
5. Formato de transmisión 8N1.
6. Velocidad objetivo: 230400 bps.

Instrucciones de redacción:
1. Usa tono formal, preciso y propio de una memoria técnica o documento
   de arquitectura.
2. No escribas código ni pseudocódigo.
3. No te decantes por ninguna alternativa; limita la respuesta a describir
   y comparar opciones viables.
4. Expón explícitamente las hipótesis adoptadas cuando existan varias
   interpretaciones posibles.
5. Emplea terminología de diseño digital: registros, contador de baud,
   desplazamiento serie, FSM, handshake, latencia, throughput, buffer,
   tick de temporización, etc.

Contenido requerido:
1. Introducción breve.
   Explica la función del módulo dentro de un sistema digital y el papel
   de la interfaz AXI4-Stream y de la salida UART.

2. Requisitos funcionales y de interfaz.
   Describe con claridad:
   - puertos de entrada y salida,
   - comportamiento esperado del handshake,
   - secuencia de transmisión UART,
   - relación entre aceptación de datos y disponibilidad del transmisor.

3. Restricciones e hipótesis de diseño.
   Incluye, al menos:
   - relación entre reloj de 100 MHz y baud rate de 230400 bps,
   - posibles implicaciones de usar división entera o temporización
     fraccional,
   - efecto de un reset asíncrono activo en bajo,
   - criterio de activación y desactivación de TREADY.

4. Propuesta de microarquitecturas alternativas.
   Describe al menos cuatro opciones diferenciadas, por ejemplo:
   - arquitectura monolítica basada en una única FSM,
   - arquitectura con separación entre unidad de control y datapath,
   - arquitectura con buffer intermedio de un byte entre la interfaz
     AXI4-Stream y el bloque transmisor,
   - arquitectura con generador de baud desacoplado mediante una señal tick.

   Para cada alternativa, desarrolla:
   - organización interna en bloques,
   - señales internas principales,
   - registros y contadores relevantes,
   - máquina de estados y función de cada estado,
   - estrategia de carga y desplazamiento de bits,
   - forma de gestionar el handshake de entrada,
   - latencia esperable,
   - capacidad de absorción de datos,
   - ventajas y desventajas.

5. Análisis comparativo.
   Compara las alternativas con criterios homogéneos:
   - complejidad de control,
   - claridad estructural,
   - coste aproximado en registros y lógica,
   - facilidad de verificación,
   - escalabilidad,
   - robustez frente a variaciones futuras del sistema.

6. Cuadro resumen final.
   Incluye una tabla con las columnas:
   - Microarquitectura
   - Bloques principales
   - Gestión de temporización
   - Gestión del handshake
   - Latencia
   - Complejidad
   - Ventajas
   - Inconvenientes

Formato de salida:
1. Organiza la respuesta en secciones numeradas.
2. Redacta párrafos técnicos completos, no solo listas telegráficas.
3. Mantén un nivel de detalle suficiente para que un diseñador RTL pueda
   derivar después una implementación concreta.
4. Evita afirmaciones vagas; cada alternativa debe quedar
   arquitectónicamente caracterizada.

---

## Prompt 3 — Generación de código VHDL

A partir de la especificación de arquitectura que has redactado, genera el
código VHDL completo de la microarquitectura indicada a continuación.
Aplica de forma estricta y sin excepciones todas las reglas definidas en
el fichero `vhdl_rules.yaml` adjunto.

Microarquitectura a implementar:
[nombre o descripción de la microarquitectura elegida, según la sección 4
de la especificación]

Formato de entrega:
1. Un bloque de código por archivo (.vhd).
2. Antes de cada bloque, indica el nombre del archivo.
3. Tras el código, incluye un checklist de verificación confirmando
   el cumplimiento de cada regla del fichero `vhdl_rules.yaml`.
