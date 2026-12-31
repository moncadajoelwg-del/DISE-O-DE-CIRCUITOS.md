[🏠 Volver a la Portada](../README.md) | [◀ Semana Anterior](semana-07.md) | [Siguiente Semana ▶](semana-09.md)

---

# Semana 8: Flip-Flops Disparados por Flanco

Un flip-flop solo cambia en el **flanco** del reloj (↑ subida, ↓ bajada). Los ejemplos usan flanco de subida salvo que se indique otro.

## 8.1 Tablas características y de excitación

| Tipo | Entradas → $Q^+$ | Ecuación característica |
| :---: | :--- | :--- |
| D | 0 → 0; 1 → 1 | $Q^+=D$ |
| JK | 00 → $Q$; 01 → 0; 10 → 1; 11 → $\bar{Q}$ | $Q^+=J\bar{Q}+\bar{K}Q$ |
| T | 0 → $Q$; 1 → $\bar{Q}$ | $Q^+=T\oplus Q$ |

**Excitación** (qué entradas se necesitan para lograr una transición):

| $Q \to Q^+$ | $D$ | $J$ | $K$ | $T$ |
| :---: | :---: | :---: | :---: | :---: |
| 0 → 0 | 0 | 0 | X | 0 |
| 0 → 1 | 1 | 1 | X | 1 |
| 1 → 0 | 0 | X | 1 | 1 |
| 1 → 1 | 1 | X | 0 | 0 |

## 8.2 Conversiones entre tipos

Método: tabla con las entradas deseadas y $Q$, obtener $Q^+$ y despejar la entrada del flip-flop disponible.

### Circuito 1: D a partir de JK

| $D$ | $Q$ | $Q^+$ | $J$ | $K$ |
| :---: | :---: | :---: | :---: | :---: |
| 0 | 0 | 0 | 0 | X |
| 0 | 1 | 0 | X | 1 |
| 1 | 0 | 1 | 1 | X |
| 1 | 1 | 1 | X | 0 |

Agrupando con las X: $J=D$, $K=\bar{D}$.

```text
D ──┬─────────── J ┌────┐
    └──[NOT]──── K │ JK │── Q
CLK ───────────── >└────┘
```

### Circuito 2: JK a partir de D

| $J$ | $K$ | $Q$ | $Q^+=D$ |
| :---: | :---: | :---: | :---: |
| 0 | 0 | 0 | 0 |
| 0 | 0 | 1 | 1 |
| 0 | 1 | 0 | 0 |
| 0 | 1 | 1 | 0 |
| 1 | 0 | 0 | 1 |
| 1 | 0 | 1 | 1 |
| 1 | 1 | 0 | 1 |
| 1 | 1 | 1 | 0 |

| $J \backslash KQ$ | 00 | 01 | 11 | 10 |
| :---: | :---: | :---: | :---: | :---: |
| 0 | 0 | 1 | 0 | 0 |
| 1 | 1 | 1 | 0 | 1 |

$$D=J\bar{Q}+\bar{K}Q$$

```text
J, /Q ──[AND]──┐
/K, Q ──[AND]──[OR]── D ─[FF D]── Q
```

### Circuito 3: T a partir de D

| $T$ | $Q$ | $Q^+=D$ |
| :---: | :---: | :---: |
| 0 | 0 | 0 |
| 0 | 1 | 1 |
| 1 | 0 | 1 |
| 1 | 1 | 0 |

$$D=T\oplus Q$$

```text
T, Q ──[XOR]── D ─[FF D]── Q
```

### Circuito 4: JK a partir de T

$T=1$ solo cuando $Q$ debe cambiar:

| $J \backslash KQ$ | 00 | 01 | 11 | 10 |
| :---: | :---: | :---: | :---: | :---: |
| 0 | 0 | 0 | 1 | 0 |
| 1 | 1 | 0 | 1 | 1 |

$$T=J\bar{Q}+KQ$$

```text
J, /Q ──[AND]──┐
K,  Q ──[AND]──[OR]── T ─[FF T]── Q
```

## 8.3 Circuito 5: JK con preset y clear asíncronos

**Enunciado.** Un bit de control debe poder forzarse a 1 o a 0 en cualquier momento, sin esperar al reloj. $\overline{PRE}$ y $\overline{CLR}$ son activas en bajo y tienen prioridad.

| $\overline{PRE}$ | $\overline{CLR}$ | Comportamiento |
| :---: | :---: | :--- |
| 0 | 1 | $Q=1$ inmediato |
| 1 | 0 | $Q=0$ inmediato |
| 0 | 0 | No permitido |
| 1 | 1 | Funciona como JK en el flanco |

**Cronograma** (una columna por ciclo; $Q$ inicial = 0):

| Ciclo | 1 | 2 | 3 | 4 | 5 | 6 |
| :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| $\overline{PRE}$ | 1 | 1 | 1 | 1 | 0 | 1 |
| $\overline{CLR}$ | 1 | 1 | 1 | 0 | 1 | 1 |
| $J$ | 1 | 0 | 1 | 1 | 0 | 0 |
| $K$ | 0 | 0 | 1 | 0 | 0 | 1 |
| $Q$ | 1 | 1 | 0 | 0 | 1 | 0 |

En el ciclo 4, $J=1$ pide poner 1, pero $\overline{CLR}=0$ domina. Como referencia de circuitos integrados: 74LS74 (D, flanco de subida) y 74LS112 (JK, flanco de bajada).

## 8.4 Circuito 6: divisor de frecuencia entre 2 y entre 4

**Enunciado.** A partir de un reloj de frecuencia $f$, obtener $f/2$ y $f/4$.

Diseño: dos JK de **flanco de bajada** con $J=K=1$; el reloj entra al primero y $Q_0$ sirve de reloj al segundo. Es un circuito asíncrono: los dos flip-flops no comparten reloj.

```text
          1 ─ J,K                 1 ─ J,K
CLK ──○>[  FF0  ]── Q0 (f/2) ──○>[  FF1  ]── Q1 (f/4)
```

| Flanco ↓ | inicio | 1 | 2 | 3 | 4 | 5 |
| :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| $Q_1Q_0$ | 00 | 01 | 10 | 11 | 00 | 01 |

$Q_0$ cambia en cada flanco y $Q_1$ solo cuando $Q_0$ cae de 1 a 0.

## 8.5 Circuito 7: latch D frente a flip-flop D

**Enunciado.** Aplicar la misma señal a ambos y comparar. Cada ciclo tiene dos mitades (A: CLK=1 recién subido; B: CLK=1, $D$ puede cambiar; C: CLK=0).

| Instante | 1A | 1B | 1C | 2A | 2B | 2C |
| :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| CLK | 1 | 1 | 0 | 1 | 1 | 0 |
| $D$ | 1 | 0 | 1 | 0 | 1 | 1 |
| $Q$ latch | 1 | 0 | 0 | 0 | 1 | 1 |
| $Q$ flip-flop | 1 | 1 | 1 | 0 | 0 | 0 |

El latch sigue a $D$ mientras CLK=1; el flip-flop solo toma el valor de $D$ en 1A y 2A.

## 8.6 Simulación

| Herramienta | Bloque por modelar y comprobar | Evidencia |
| :--- | :--- | :--- |
| Logisim | Circuitos 1 a 4 (conversiones) y 7 | `[INSERTAR CAPTURA / ARCHIVO DE SIMULACIÓN]` |
| Multisim | Circuitos 5 y 6 con analizador lógico | `[INSERTAR CAPTURA / ARCHIVO DE SIMULACIÓN]` |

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

[🏠 Volver a la Portada](../README.md) | [◀ Semana Anterior](semana-07.md) | [Siguiente Semana ▶](semana-09.md)
