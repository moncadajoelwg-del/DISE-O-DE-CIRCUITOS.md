# Diseño de Circuitos Digitales

![Unidad](https://img.shields.io/badge/Unidades-1%20y%202-blue) ![Semanas](https://img.shields.io/badge/Semanas-1--5%20y%207--9-green) ![Licencia](https://img.shields.io/badge/Licencia-MIT-yellow) ![Estado](https://img.shields.io/badge/Estado-completo-brightgreen)

> **Repositorio didáctico de aprendizaje**: cuaderno individual de *Diseño de Circuitos Digitales* (Carrera de Computación, Universidad Nacional de Loja). Cubre la **Unidad 1: lógica combinacional** (Semanas 1 a 5) y la **Unidad 2: lógica secuencial** (Semanas 7 a 9).

<img src="https://github.com/user-attachments/assets/be930018-392d-46e4-8b56-f8b648c9c27c" width="900" alt="Descripción">

## Descripción general

Este repositorio va desde la representación de la información, las compuertas, el álgebra de Boole y los mapas de Karnaugh hasta los bloques aritméticos y de selección de datos; continúa con latches, flip-flops y máquinas de estados finitos. El curso inició con Logisim y durante su desarrollo volvió a Multisim.

## Objetivos académicos

- Representar información en distintos sistemas numéricos y códigos, y operar con complemento a dos.
- Traducir requerimientos en lenguaje natural a tablas de verdad y expresiones canónicas (SOP/POS).
- Simplificar funciones mediante álgebra de Boole y mapas de Karnaugh, incluyendo condiciones indiferentes.
- Implementar funciones con compuertas universales NAND y NOR.
- Diseñar y verificar bloques aritméticos combinacionales: semisumador, sumador completo, sumador paralelo, restador y comparador.
- Diseñar circuitos con multiplexores, demultiplexores, codificadores, decodificadores y display de 7 segmentos.
- Analizar latches y flip-flops mediante tablas características, de excitación y cronogramas.
- Diseñar máquinas de estados finitos de Moore y Mealy.

## Menú de navegación
| Semana | Temas clave | |Enlace |
| :---: | :--- | :---: | :---: |
| 1 | ![Sistemas numéricos](https://img.shields.io/badge/-Sistemas%20num%C3%A9ricos-blue) ![Complemento a dos](https://img.shields.io/badge/-Complemento%20a%20dos-blue) ![BCD/Gray/ASCII](https://img.shields.io/badge/-BCD%20%7C%20Gray%20%7C%20ASCII-blue) ![74LS](https://img.shields.io/badge/-Compuertas%2074LS-blue) | 👉 | [Abrir](docs/semana-01.md) |
| 2 | ![Postulados](https://img.shields.io/badge/-Postulados%20y%20De%20Morgan-orange) ![SOP/POS](https://img.shields.io/badge/-SOP%20%7C%20POS-orange) ![Alarma](https://img.shields.io/badge/-Caso%20alarma%203%20sensores-orange) | ➡️ | [Abrir](docs/semana-02.md) |
| 3 | ![Karnaugh](https://img.shields.io/badge/-Mapas%20de%20Karnaugh-purple) ![Don't care](https://img.shields.io/badge/-Condiciones%20indiferentes-purple) ![NAND/NOR](https://img.shields.io/badge/-NAND%20%7C%20NOR%20universales-purple) | 👉 | [Abrir](docs/semana-03.md) |
| 4 | ![Sumadores](https://img.shields.io/badge/-Semisumador%20y%20sumador%20completo-red) ![Ripple Carry](https://img.shields.io/badge/-Ripple%20Carry-red) ![Resta C2](https://img.shields.io/badge/-Resta%20C2-red) ![Comparador y ALU](https://img.shields.io/badge/-Comparador%20y%20ALU-red) | ➡️ | [Abrir](docs/semana-04.md) |
| 5 | MUX, DEMUX, codificador, decodificador, 7 segmentos | 👉 | [Abrir](docs/semana-05.md) |
| 7 | Latches SR y D, reloj y 555 | ➡️ | [Abrir](docs/semana-07.md) |
| 8 | Flip-flops D, JK y T, conversiones y cronogramas | 👉 | [Abrir](docs/semana-08.md) |
| 9 | Máquinas de estados Moore y Mealy | ➡️ | [Abrir](docs/semana-09.md) |

## Referencias bibliográficas (fuentes del sílabo)

- Carpinelli, J. D. (2023). *An Animated Introduction to Digital Logic Design*. New Jersey Institute of Technology.
- Bégin, G. (2023). *Circuits logiques combinatoires et séquentiels*.
- Pedroni, V. A. (2020). *Circuit Design with VHDL*. The MIT Press.
- Sílabo de la asignatura *Diseño de Circuitos Digitales* (2026-2027), Universidad Nacional de Loja.
  
##  Declaración de Uso de Inteligencia Artificial

Este repositorio ha sido desarrollado incorporando herramientas de Inteligencia Artificial como apoyo metodológico y de estructuración:
- **Google Gemini:** Utilizado como asistente de desarrollo para estructurar, dar formato y organizar la documentación técnica en lenguaje Markdown.
- **NotebookLM:** Utilizado como herramienta de análisis documental para sintetizar, organizar y generar contenidos académicos basados estrictamente en el sílabo oficial de la asignatura.

- **Claude (Anthropic):** Utilizado para redactar las semanas 5, 7, 8 y 9 y desarrollar sus circuitos; el detalle consta al final de cada una.

*Nota: el contenido de las semanas 1 a 4 fue revisado y adaptado para el proyecto; la verificación de las semanas 5, 7, 8 y 9 se registra en la lista de cada archivo.*
