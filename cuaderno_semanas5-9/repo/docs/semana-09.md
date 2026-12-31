[🏠 Volver a la Portada](../README.md) | [◀ Semana Anterior](semana-08.md)

---

# Semana 9: Circuitos Secuenciales Síncronos y Máquinas de Estados

En un circuito síncrono todos los flip-flops comparten reloj. En **Moore** la salida depende solo del estado; en **Mealy**, del estado y de la entrada.

**Procedimiento:** enunciado → diagrama de estados → tabla de estados → asignación binaria → tabla de excitación → mapas de Karnaugh → circuito → verificación.

## 9.1 Circuito 1: detector de secuencia 101 (Moore, con solapamiento)

**Enunciado.** Por la entrada $x$ llega un bit por ciclo. $z=1$ cuando los tres últimos bits son 101. El último 1 puede iniciar otra secuencia.

```mermaid
stateDiagram-v2
    direction LR
    [*] --> S0
    S0 --> S0: x=0
    S0 --> S1: x=1
    S1 --> S1: x=1
    S1 --> S2: x=0
    S2 --> S0: x=0
    S2 --> S3: x=1
    S3 --> S2: x=0
    S3 --> S1: x=1
```

Significado y asignación: S0=00 (nada), S1=01 (llegó 1), S2=10 (llegó 10), S3=11 (llegó 101, $z=1$).

| Estado $Q_1Q_0$ | $x$ | $Q_1^+Q_0^+ = D_1D_0$ | $z$ |
| :---: | :---: | :---: | :---: |
| 00 | 0 | 00 | 0 |
| 00 | 1 | 01 | 0 |
| 01 | 0 | 10 | 0 |
| 01 | 1 | 01 | 0 |
| 10 | 0 | 00 | 0 |
| 10 | 1 | 11 | 0 |
| 11 | 0 | 10 | 1 |
| 11 | 1 | 01 | 1 |

**Mapas** (flip-flops D):

| $D_1$: $x \backslash Q_1Q_0$ | 00 | 01 | 11 | 10 |
| :---: | :---: | :---: | :---: | :---: |
| 0 | 0 | 1 | 1 | 0 |
| 1 | 0 | 0 | 0 | 1 |

| $D_0$: $x \backslash Q_1Q_0$ | 00 | 01 | 11 | 10 |
| :---: | :---: | :---: | :---: | :---: |
| 0 | 0 | 0 | 0 | 0 |
| 1 | 1 | 1 | 1 | 1 |

$$D_1 = Q_0\bar{x} + Q_1\bar{Q_0}x,\qquad D_0 = x,\qquad z=Q_1Q_0$$

```text
Q0, /x ──────[AND]──┐
Q1, /Q0, x ──[AND]──[OR]── D1 ─[FF1]── Q1
x ───────────────────────── D0 ─[FF0]── Q0
Q1, Q0 ──────[AND]── z
CLK común; CLR inicial lleva a 00
```

**Verificación** con la entrada 10101101:

| Ciclo | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 |
| :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| $x$ | 1 | 0 | 1 | 0 | 1 | 1 | 0 | 1 |
| Estado tras el flanco | S1 | S2 | S3 | S2 | S3 | S1 | S2 | S3 |
| $z$ | 0 | 0 | 1 | 0 | 1 | 0 | 0 | 1 |

## 9.2 Circuito 2: el mismo detector en Mealy, con flip-flops JK

**Enunciado.** Igual que el anterior, pero $z$ se activa en el mismo ciclo en que llega el último 1.

```mermaid
stateDiagram-v2
    direction LR
    [*] --> S0
    S0 --> S0: 0/0
    S0 --> S1: 1/0
    S1 --> S1: 1/0
    S1 --> S2: 0/0
    S2 --> S0: 0/0
    S2 --> S1: 1/1
```

S0=00, S1=01, S2=10; el código 11 no se usa (indiferente).

| $Q_1Q_0$ | $x$ | $Q_1^+Q_0^+$ | $J_1K_1$ | $J_0K_0$ | $z$ |
| :---: | :---: | :---: | :---: | :---: | :---: |
| 00 | 0 | 00 | 0X | 0X | 0 |
| 00 | 1 | 01 | 0X | 1X | 0 |
| 01 | 0 | 10 | 1X | X1 | 0 |
| 01 | 1 | 01 | 0X | X0 | 0 |
| 10 | 0 | 00 | X1 | 0X | 0 |
| 10 | 1 | 01 | X1 | 1X | 1 |

**Mapas de Karnaugh** (columnas $Q_1Q_0$):

| Función | $x$ | 00 | 01 | 11 | 10 | Resultado |
| :---: | :---: | :---: | :---: | :---: | :---: | :--- |
| $J_1$ | 0 | 0 | 1 | X | X | $J_1=Q_0\bar{x}$ |
| | 1 | 0 | 0 | X | X | |
| $K_1$ | 0 | X | X | X | 1 | $K_1=1$ |
| | 1 | X | X | X | 1 | |
| $J_0$ | 0 | 0 | X | X | 0 | $J_0=x$ |
| | 1 | 1 | X | X | 1 | |
| $K_0$ | 0 | X | 1 | X | X | $K_0=\bar{x}$ |
| | 1 | X | 0 | X | X | |
| $z$ | 0 | 0 | 0 | X | 0 | $z=Q_1x$ |
| | 1 | 0 | 0 | X | 1 | |

```text
Q0, /x ──[AND]── J1 [FF1] K1 ── 1
x ────────────── J0 [FF0] K0 ──[NOT]── x
Q1, x ───[AND]── z
```

**Verificación** (entrada 10101101; $z$ se lee antes del flanco): salida 00101001.

**Estado no usado 11:** con el siguiente flanco pasa a 10 (si $x=0$) o a 01 (si $x=1$), ambos válidos. Con $x=1$ puede dar un $z=1$ falso, por eso se inicializa con CLR.

**Comparación:** Mealy usa 3 estados y Moore 4. La salida Mealy responde antes, pero refleja cualquier cambio de $x$ entre flancos.

## 9.3 Circuito 3: encender y apagar con un solo pulsador (Moore)

**Enunciado.** Cada pulsación de $p$ alterna una lámpara $L$. Mantener presionado no debe alternarla repetidamente. Se asume $p$ sin rebotes.

```mermaid
stateDiagram-v2
    direction LR
    [*] --> A
    A --> A: p=0
    A --> B: p=1
    B --> B: p=1
    B --> C: p=0
    C --> C: p=0
    C --> D: p=1
    D --> D: p=1
    D --> A: p=0
```

Asignación Gray: A=00 (apagada, suelto), B=01 (encendida, presionado), C=11 (encendida, suelto), D=10 (apagada, presionado).

| $Q_1Q_0$ | $D_1D_0$ con $p=0$ | $D_1D_0$ con $p=1$ | $L$ |
| :---: | :---: | :---: | :---: |
| 00 | 00 | 01 | 0 |
| 01 | 11 | 01 | 1 |
| 11 | 11 | 10 | 1 |
| 10 | 00 | 10 | 0 |

| $D_1$: $p \backslash Q_1Q_0$ | 00 | 01 | 11 | 10 |
| :---: | :---: | :---: | :---: | :---: |
| 0 | 0 | 1 | 1 | 0 |
| 1 | 0 | 0 | 1 | 1 |

| $D_0$: $p \backslash Q_1Q_0$ | 00 | 01 | 11 | 10 |
| :---: | :---: | :---: | :---: | :---: |
| 0 | 0 | 1 | 1 | 0 |
| 1 | 1 | 1 | 0 | 0 |

$$D_1=Q_0\bar{p}+Q_1p,\qquad D_0=Q_0\bar{p}+\bar{Q_1}p,\qquad L=Q_0$$

El término $Q_0\bar{p}$ se comparte entre ambas funciones.

```text
D1 = OR( AND(Q0, /p), AND(Q1, p) )  ─[FF1]── Q1
D0 = OR( AND(Q0, /p), AND(/Q1, p) ) ─[FF0]── Q0 ── L
CLK común; el AND(Q0, /p) se comparte
```

**Verificación:**

| Ciclo | 1 | 2 | 3 | 4 | 5 | 6 | 7 |
| :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| $p$ | 1 | 1 | 0 | 0 | 1 | 1 | 0 |
| Estado | B | B | C | C | D | D | A |
| $L$ | 1 | 1 | 1 | 1 | 0 | 0 | 0 |

## 9.4 Simulación

| Herramienta | Bloque por modelar y comprobar | Evidencia |
| :--- | :--- | :--- |
| Logisim | Circuitos 1 y 2 (reloj manual, paso a paso) | `[INSERTAR CAPTURA / ARCHIVO DE SIMULACIÓN]` |
| Multisim | Circuito 3 con pulsador, reloj y LED | `[INSERTAR CAPTURA / ARCHIVO DE SIMULACIÓN]` |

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

[🏠 Volver a la Portada](../README.md) | [◀ Semana Anterior](semana-08.md)
