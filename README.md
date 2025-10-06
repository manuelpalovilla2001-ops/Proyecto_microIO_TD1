MicroIO es un microprocesador de 16 bits desarrollado en VHDL como proyecto académico para la materia Técnicas Digitales I.
---
El diseño fue implementado y sintetizado en Vivado para el dispositivo Xilinx xc7z010iclg400-1L.

## Los módulos que se utilizan son:
- PC (Program Counter): direccionamiento secuencial y carga paralela de memoria de programa.
- ALU: ejecución de operaciones aritméticas/lógicas y gestión de flags.
- PortIO: manejo de los puertos de entrada y salida registrados.
- UC (Unidad de Control): decodificación de instrucciones y control de flujo.
- UART: transmisión y recepción de datos en serie.

## Las instrucciones que soporta el microIO son:
- NOP: No operación.
- ALU: Operaciones aritméticas y lógicas.
- JMP: Saltos condicionales e incondicionales.
- MOV: Transferencia de datos entre registros, memoria, puertos y UART.  
