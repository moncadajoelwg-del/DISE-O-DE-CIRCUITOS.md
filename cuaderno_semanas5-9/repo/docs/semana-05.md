[🏠 Volver a la Portada](../README.md) | [◀ Semana Anterior](semana-04.md) | [Siguiente Semana ▶](semana-07.md)

---

# Semana 5: Selección y Codificación de Datos

Convención: lógica positiva; en cada número binario la variable de la izquierda es la más significativa.

## 5.1 Circuito 1: multiplexor 4:1

**Enunciado.** Un monitor tiene cuatro sensores ($I_0$ a $I_3$) y una sola línea de lectura $Y$. Dos bits de selección $S_1S_0$ eligen qué sensor se observa.

**Tabla de verdad compacta** (equivale a las 64 filas de 6 entradas):

| $S_1$ | $S_0$ | $Y$ |
| :---: | :---: | :---: |
| 0 | 0 | $I_0$ |
| 0 | 1 | $I_1$ |
| 1 | 0 | $I_2$ |
| 1 | 1 | $I_3$ |

**Ecuación** (un producto por fila; no admite más reducción porque las $I_i$ son independientes):

$$Y = \bar{S_1}\bar{S_0}I_0 + \bar{S_1}S_0I_1 + S_1\bar{S_0}I_2 + S_1S_0I_3$$

**Esquema:** 2 NOT, 4 AND de 3 entradas y 1 OR de 4 entradas.

```text
I0, /S1, /S0 ──[AND]──┐
I1, /S1,  S0 ──[AND]──┤
I2,  S1, /S0 ──[AND]──┼──[OR]── Y
I3,  S1,  S0 ──[AND]──┘
```

**Verificación:** con $(I_0,I_1,I_2,I_3)=(1,0,1,1)$ y $S_1S_0=01$ solo se habilita la segunda AND, así que $Y=I_1=0$. Con $S_1S_0=10$, $Y=I_2=1$.

## 5.2 Circuito 2: demultiplexor 1:4

**Enunciado.** Una señal de aviso $E$ debe enviarse a una sola de cuatro zonas, elegida con $S_1S_0$.

| $E$ | $S_1$ | $S_0$ | $Y_0$ | $Y_1$ | $Y_2$ | $Y_3$ |
| :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| 0 | X | X | 0 | 0 | 0 | 0 |
| 1 | 0 | 0 | 1 | 0 | 0 | 0 |
| 1 | 0 | 1 | 0 | 1 | 0 | 0 |
| 1 | 1 | 0 | 0 | 0 | 1 | 0 |
| 1 | 1 | 1 | 0 | 0 | 0 | 1 |

$$Y_0=E\bar{S_1}\bar{S_0},\quad Y_1=E\bar{S_1}S_0,\quad Y_2=ES_1\bar{S_0},\quad Y_3=ES_1S_0$$

```text
E ──┬──[AND /S1 /S0]── Y0
    ├──[AND /S1  S0]── Y1
    ├──[AND  S1 /S0]── Y2
    └──[AND  S1  S0]── Y3
```

**Verificación:** $Y_0+Y_1+Y_2+Y_3 = E(\bar{S_1}+S_1)(\bar{S_0}+S_0)=E$. Nunca hay dos zonas activas.

## 5.3 Circuito 3: codificador de prioridad 4:2

**Enunciado.** Cuatro dispositivos piden atención ($D_3$ es el más urgente). La salida $Y_1Y_0$ indica cuál atender y $V$ indica si hay alguna petición.

| $D_3$ | $D_2$ | $D_1$ | $D_0$ | $Y_1$ | $Y_0$ | $V$ |
| :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| 0 | 0 | 0 | 0 | X | X | 0 |
| 0 | 0 | 0 | 1 | 0 | 0 | 1 |
| 0 | 0 | 1 | X | 0 | 1 | 1 |
| 0 | 1 | X | X | 1 | 0 | 1 |
| 1 | X | X | X | 1 | 1 | 1 |

**Mapa de $Y_0$** (filas $D_3D_2$, columnas $D_1D_0$):

| $D_3D_2 \backslash D_1D_0$ | 00 | 01 | 11 | 10 |
| :---: | :---: | :---: | :---: | :---: |
| 00 | X | 0 | 1 | 1 |
| 01 | 0 | 0 | 0 | 0 |
| 11 | 1 | 1 | 1 | 1 |
| 10 | 1 | 1 | 1 | 1 |

Grupos: las filas 11 y 10 dan $D_3$; las celdas 0011 y 0010 (más 1011 y 1010) dan $\bar{D_2}D_1$.

$$Y_0 = D_3 + \bar{D_2}D_1$$

**Mapa de $Y_1$:**

| $D_3D_2 \backslash D_1D_0$ | 00 | 01 | 11 | 10 |
| :---: | :---: | :---: | :---: | :---: |
| 00 | X | 0 | 0 | 0 |
| 01 | 1 | 1 | 1 | 1 |
| 11 | 1 | 1 | 1 | 1 |
| 10 | 1 | 1 | 1 | 1 |

$$Y_1 = D_3 + D_2,\qquad V = D_3+D_2+D_1+D_0$$

```text
D2 ──[NOT]──┐
D1 ─────────[AND]──┐
D3 ────────────────[OR]── Y0
D3, D2 ────────────[OR]── Y1
D3, D2, D1, D0 ────[OR]── V
```

**Verificación:** con $D_3D_2D_1D_0=0110$ compiten $D_2$ y $D_1$; $Y_1Y_0=10$, se atiende $D_2$.

## 5.4 Circuito 4: decodificador 2:4 con habilitación

**Enunciado.** Seleccionar uno de cuatro bancos de memoria a partir de $A_1A_0$, solo cuando $EN=1$.

| $EN$ | $A_1$ | $A_0$ | $O_3O_2O_1O_0$ |
| :---: | :---: | :---: | :---: |
| 0 | X | X | 0000 |
| 1 | 0 | 0 | 0001 |
| 1 | 0 | 1 | 0010 |
| 1 | 1 | 0 | 0100 |
| 1 | 1 | 1 | 1000 |

$$O_0=EN\,\bar{A_1}\bar{A_0},\; O_1=EN\,\bar{A_1}A_0,\; O_2=EN\,A_1\bar{A_0},\; O_3=EN\,A_1A_0$$

```text
A1, A0 ──[NOT x2]──┐
EN ────────────────┼──[4 x AND de 3 entradas]── O0..O3
```

**Verificación:** cada salida es un minitérmino distinto de $A_1A_0$. Es la misma red que el demultiplexor con $E=EN$.

## 5.5 Circuito 5: decodificador BCD a 7 segmentos

**Enunciado.** Mostrar el dígito BCD $ABCD$ en un display de **cátodo común** (segmento encendido con 1). Los códigos 10 a 15 no ocurren y son condiciones indiferentes.

```text
     a
   ┌───┐
 f │ g │ b
   ├───┤
 e │   │ c
   └───┘
     d
```

| Dígito | $ABCD$ | a | b | c | d | e | f | g |
| :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| 0 | 0000 | 1 | 1 | 1 | 1 | 1 | 1 | 0 |
| 1 | 0001 | 0 | 1 | 1 | 0 | 0 | 0 | 0 |
| 2 | 0010 | 1 | 1 | 0 | 1 | 1 | 0 | 1 |
| 3 | 0011 | 1 | 1 | 1 | 1 | 0 | 0 | 1 |
| 4 | 0100 | 0 | 1 | 1 | 0 | 0 | 1 | 1 |
| 5 | 0101 | 1 | 0 | 1 | 1 | 0 | 1 | 1 |
| 6 | 0110 | 1 | 0 | 1 | 1 | 1 | 1 | 1 |
| 7 | 0111 | 1 | 1 | 1 | 0 | 0 | 0 | 0 |
| 8 | 1000 | 1 | 1 | 1 | 1 | 1 | 1 | 1 |
| 9 | 1001 | 1 | 1 | 1 | 1 | 0 | 1 | 1 |

**Mapa del segmento $a$** (filas $AB$, columnas $CD$):

| $AB \backslash CD$ | 00 | 01 | 11 | 10 |
| :---: | :---: | :---: | :---: | :---: |
| 00 | 1 | 0 | 1 | 1 |
| 01 | 0 | 1 | 1 | 1 |
| 11 | X | X | X | X |
| 10 | 1 | 1 | X | X |

Grupos: filas 11 y 10 = $A$; columnas 11 y 10 = $C$; $\{5,7,13,15\}=BD$; cuatro esquinas $\{0,2,8,10\}=\bar{B}\bar{D}$.

**Agrupaciones de los siete segmentos** (mismo mapa, con X en 10 a 15):

| Segmento | Minitérminos en 1 | Ecuación mínima |
| :---: | :--- | :--- |
| a | 0,2,3,5,6,7,8,9 | $A + C + BD + \bar{B}\bar{D}$ |
| b | 0,1,2,3,4,7,8,9 | $\bar{B} + \bar{C}\bar{D} + CD$ |
| c | 0,1,3,4,5,6,7,8,9 | $B + \bar{C} + D$ |
| d | 0,2,3,5,6,8,9 | $A + \bar{B}\bar{D} + \bar{B}C + C\bar{D} + B\bar{C}D$ |
| e | 0,2,6,8 | $\bar{B}\bar{D} + C\bar{D}$ |
| f | 0,4,5,6,8,9 | $A + \bar{C}\bar{D} + B\bar{C} + B\bar{D}$ |
| g | 2,3,4,5,6,8,9 | $A + B\bar{C} + \bar{B}C + C\bar{D}$ |

Los términos $\bar{B}\bar{D}$, $C\bar{D}$, $\bar{C}\bar{D}$, $B\bar{C}$ y $\bar{B}C$ se reutilizan entre segmentos, lo que ahorra compuertas.

**Verificación (dígito 6, $ABCD=0110$):** $a,c,d,e,f,g=1$ y $b=0$, como en la tabla.

## 5.6 Circuito 6: función de 3 variables con MUX 8:1

**Enunciado.** Generar paridad: $P=1$ si hay una cantidad impar de unos en $ABC$.

$$P(A,B,C)=\sum m(1,2,4,7)$$

Con $S_2S_1S_0=ABC$, cada entrada $I_i$ toma el valor de la fila $i$:

| $ABC$ | 000 | 001 | 010 | 011 | 100 | 101 | 110 | 111 |
| :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| $I_i = P$ | 0 | 1 | 1 | 0 | 1 | 0 | 0 | 1 |

```text
GND ── I0, I3, I5, I6 ┐
VCC ── I1, I2, I4, I7 ┤ MUX 8:1 ── P
          A, B, C ──── S2, S1, S0
```

**Verificación:** $ABC=110$ selecciona $I_6=0$ (dos unos, paridad par).

## 5.7 Circuito 7: función de 4 variables con MUX 8:1

**Enunciado.** Implementar $F(A,B,C,D)=\sum m(0,1,5,6,7,9,12,14,15)$. $ABC$ van a la selección y $D$ queda como residuo.

| $ABC$ | $F$ con $D=0$ | $F$ con $D=1$ | Entrada |
| :---: | :---: | :---: | :---: |
| 000 | 1 | 1 | $I_0=1$ |
| 001 | 0 | 0 | $I_1=0$ |
| 010 | 0 | 1 | $I_2=D$ |
| 011 | 1 | 1 | $I_3=1$ |
| 100 | 0 | 1 | $I_4=D$ |
| 101 | 0 | 0 | $I_5=0$ |
| 110 | 1 | 0 | $I_6=\bar{D}$ |
| 111 | 1 | 1 | $I_7=1$ |

**Verificación:** $ABCD=1100$ (m12) selecciona $I_6=\bar{D}=1$; $1101$ (m13) da 0. Solo hace falta un inversor externo.

## 5.8 Simulación

| Herramienta | Bloque por modelar y comprobar | Evidencia |
| :--- | :--- | :--- |
| Logisim | Circuitos 1 a 4 y 6 a 7 | `[INSERTAR CAPTURA / ARCHIVO DE SIMULACIÓN]` |
| Multisim | Circuito 5 con display de cátodo común | `[INSERTAR CAPTURA / ARCHIVO DE SIMULACIÓN]` |

> **Nota sobre herramientas:** el curso inició con Logisim y durante su desarrollo volvió a Multisim. Los marcadores de esta página se completan con evidencias propias.

---

## Declaración de uso de Inteligencia Artificial

- **Herramienta:** Claude (Anthropic).
- **Finalidad:** redactar el contenido de esta semana, plantear los ejercicios y desarrollar sus tablas, mapas, ecuaciones y esquemas.
- **Límites:** la IA no ejecutó simulaciones en Logisim ni en Multisim ni produjo capturas. Los esquemas en texto o Mermaid son apoyo visual. Parte de la lógica se comprobó con un script, lo que no reemplaza mi verificación.
- **Verificación manual del estudiante** (marcar solo lo realmente hecho):
  - [ ] Rehíce las tablas y mapas de Karnaugh.
  - [ ] Comprobé las ecuaciones con casos de prueba.
  - [ ] Simulé los circuitos y adjunté mis evidencias.
  - [ ] Puedo explicar cada circuito sin ayuda.

---

[🏠 Volver a la Portada](../README.md) | [◀ Semana Anterior](semana-04.md) | [Siguiente Semana ▶](semana-07.md)
