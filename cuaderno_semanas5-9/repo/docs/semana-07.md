[🏠 Volver a la Portada](../README.md) | [◀ Semana Anterior](semana-05.md) | [Siguiente Semana ▶](semana-08.md)

---

# Semana 7: Latches y Señal de Reloj

Un circuito secuencial tiene **memoria**: su salida depende de la entrada actual y del estado anterior $Q$. Esa memoria se logra con realimentación. $Q^+$ es el estado siguiente.

## 7.1 Circuito 1: latch SR con NOR (memoria de alarma)

**Enunciado.** Si un sensor se activa ($S=1$), la sirena queda encendida aunque el sensor vuelva a 0, hasta pulsar rearme ($R=1$).

```text
R ──┐
    [NOR]──┬── Q
 ┌──┘      │
 │  ┌──────┘
 │  └──┐
 │     [NOR]──┬── /Q
S ─────┘      │
 └────────────┘
```

Ecuaciones: $Q=\overline{R+\bar{Q}}$ y $\bar{Q}=\overline{S+Q}$.

**Tabla característica:**

| $S$ | $R$ | $Q$ | $Q^+$ | Acción |
| :---: | :---: | :---: | :---: | :--- |
| 0 | 0 | 0 | 0 | Memoria |
| 0 | 0 | 1 | 1 | Memoria |
| 0 | 1 | 0 | 0 | Reset |
| 0 | 1 | 1 | 0 | Reset |
| 1 | 0 | 0 | 1 | Set |
| 1 | 0 | 1 | 1 | Set |
| 1 | 1 | 0 | X | Prohibido |
| 1 | 1 | 1 | X | Prohibido |

**Mapa de $Q^+$:**

| $S \backslash RQ$ | 00 | 01 | 11 | 10 |
| :---: | :---: | :---: | :---: | :---: |
| 0 | 0 | 1 | 0 | 0 |
| 1 | 1 | 1 | X | X |

$$Q^+ = S + \bar{R}Q,\qquad \text{con la restricción } SR=0$$

**Secuencia de prueba** ($Q$ inicial = 0):

| Paso | 1 | 2 | 3 | 4 | 5 | 6 |
| :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| $S$ | 0 | 1 | 0 | 0 | 0 | 1 |
| $R$ | 0 | 0 | 0 | 1 | 0 | 0 |
| $Q$ | 0 | 1 | 1 | 0 | 0 | 1 |

### Estado prohibido

Con $S=R=1$ las dos NOR entregan 0: $Q=\bar{Q}=0$, lo que rompe la complementariedad. Si después $S$ y $R$ bajan a la vez, el estado final depende de cuál compuerta responde primero y no es predecible.

## 7.2 Circuito 2: latch SR con NAND (marcha y paro)

**Enunciado.** Un motor arranca con un pulso en Marcha y se detiene con un pulso en Paro. Los pulsadores entregan 0 al presionarse (entradas activas en bajo, $\bar{S}$ y $\bar{R}$).

```text
/S ──[NAND]── Q  ──┐
       ▲           │
       └── /Q ◄──[NAND]── /R
   (Q realimenta a la segunda NAND)
```

Ecuaciones: $Q=\overline{\bar{S}\cdot Q_n}$ y $Q_n=\overline{\bar{R}\cdot Q}$, donde $Q_n$ es la salida complementaria.

| $\bar{S}$ | $\bar{R}$ | $Q^+$ | Acción |
| :---: | :---: | :---: | :--- |
| 1 | 1 | $Q$ | Memoria |
| 0 | 1 | 1 | Marcha |
| 1 | 0 | 0 | Paro |
| 0 | 0 | prohibido ($Q=Q_n=1$) | No usar |

**Secuencia de prueba** ($Q$ inicial = 0):

| Paso | 1 | 2 | 3 | 4 | 5 |
| :---: | :---: | :---: | :---: | :---: | :---: |
| $\bar{S}$ | 1 | 0 | 1 | 1 | 1 |
| $\bar{R}$ | 1 | 1 | 1 | 0 | 1 |
| $Q$ | 0 | 1 | 1 | 0 | 0 |

## 7.3 Circuito 3: latch D con 4 compuertas NAND

**Enunciado.** Guardar un bit $D$: mientras $E=1$ la salida lo copia; con $E=0$ lo conserva.

```text
D ──┐
    [NAND1]── s ──[NAND3]── Q
E ──┤          │     ▲ /Q
    [NAND2]── r ──[NAND4]── /Q
s ──┘                ▲ Q
```

$$s=\overline{DE},\quad r=\overline{sE},\quad Q=\overline{s\,Q_n},\quad Q_n=\overline{r\,Q}$$

| $E$ | $D$ | $s$ | $r$ | $Q^+$ |
| :---: | :---: | :---: | :---: | :---: |
| 0 | X | 1 | 1 | $Q$ |
| 1 | 0 | 1 | 0 | 0 |
| 1 | 1 | 0 | 1 | 1 |

$$Q^+ = ED + \bar{E}Q$$

Con $E=1$, $r$ es siempre el complemento de $s$, así que **el estado prohibido no puede ocurrir**.

**Cronograma** (cada columna es un intervalo):

```text
t   : 1 2 3 4 5 6 7 8
E   : 0 1 1 0 0 1 1 0
D   : 1 1 0 1 0 1 1 0
Q   : 0 1 0 0 0 1 1 1
```

En $t=2$ y $t=3$ el latch es transparente; en $t=4$ y $t=5$ ignora los cambios de $D$.

## 7.4 Circuito 4: reloj con 555 astable

**Enunciado.** Generar un reloj visible en un LED (cerca de 1,5 Hz) para habilitar el latch D.

Conexión: $R_A$ entre VCC y el pin 7; $R_B$ entre pines 7 y 6; pines 2 y 6 unidos a $C$ (a GND); pines 4 y 8 a VCC; pin 1 a GND; pin 3 = salida CLK; 10 nF del pin 5 a GND.

Valores elegidos: $R_A=1\,k\Omega$, $R_B=10\,k\Omega$, $C=47\,\mu F$.

| Magnitud | Cálculo | Resultado |
| :--- | :--- | :---: |
| $t_H$ | $0{,}693(R_A+R_B)C$ | 0,358 s |
| $t_L$ | $0{,}693R_BC$ | 0,326 s |
| $T$ | $t_H+t_L$ | 0,684 s |
| $f$ | $1/T$ | 1,46 Hz |
| Ciclo de trabajo | $t_H/T$ | 52,4 % |

```text
CLK : ▔▔▔▁▁▁▔▔▔▁▁▁▔▔▔▁▁▁
D   : 1  1  0  0  1  0      (un valor por semiperiodo)
Q   : 1  1  0  0  1  1
```

Con $E=CLK$, $Q$ sigue a $D$ durante todo el semiperiodo alto. Esta sensibilidad por **nivel** es la limitación que resuelven los flip-flops por flanco.

## 7.5 Simulación

| Herramienta | Bloque por modelar y comprobar | Evidencia |
| :--- | :--- | :--- |
| Logisim | Circuitos 1, 2 y 3 (compuertas realimentadas) | `[INSERTAR CAPTURA / ARCHIVO DE SIMULACIÓN]` |
| Multisim | Circuito 4: 555 y osciloscopio (medir $T$ y ciclo de trabajo) | `[INSERTAR CAPTURA / ARCHIVO DE SIMULACIÓN]` |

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

[🏠 Volver a la Portada](../README.md) | [◀ Semana Anterior](semana-05.md) | [Siguiente Semana ▶](semana-08.md)
