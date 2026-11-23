# Roteiro de bancada: passa-baixa Butterworth de 5ª ordem

Dois estágios VCVS de 2ª ordem (Figura 8.3 do Pertence) e um de 1ª ordem (Figura 8.1), K = 2,15 cada. Previsto: 20,0 dB, corte em 998 Hz, -100 dB/déc.

## Esquemático

![Esquemático de bancada do filtro de quinta ordem](imgs/protoboard/esquematico_bancada.svg)

Números em vermelho: pinos do TL082. `Rxy` = resistor `Ry` do livro no estágio `x`. Versão para imprimir: `imgs/protoboard/esquematico_bancada.png`.

## Material

| Qtde | Componente | Uso |
|---:|---|---|
| 2 | TL082 | 3 amplificadores + 1 sobra |
| 5 | 10 nF, poliéster | C11, C12, C21, C22, C31 |
| 4 | 100 nF, cerâmico | desacoplamento |
| 1 | 9,1 kΩ | R11 |
| 1 | 27 kΩ | R12 |
| 2 | 68 kΩ | R13; parte de R24 |
| 1 | 75 kΩ | parte de R14 |
| 2 | 3,6 kΩ | partes de R14 e R24 |
| 1 | 20 kΩ | R21 |
| 1 | 13 kΩ | R22 |
| 1 | 62 kΩ | R23 |
| 1 | 16 kΩ | R31 |
| 1 | 30 kΩ | R32 |
| 1 + 1 | 33 kΩ + 1,6 kΩ | R33 |

Alternativas com série E12 (erro de ganho < 0,5 %): 9,1 k = 8,2 k + 1 k; 13 k = 12 k + 1 k; 16 k = 15 k + 1 k; 20 k = 10 k + 10 k; 30 k = 15 k + 15 k; 62 k = 56 k + 5,6 k; 78,6 k = 68 k + 10 k; 71,6 k = 68 k + 3,3 k; 34,6 k = 33 k + 1,5 k.

O corte acompanha os valores reais de R e C: se possível, medir os capacitores e R11, R12, R21, R22, R31 antes de montar.

## Pinagem do TL082

| Pino | Função | Pino | Função |
|---:|---|---:|---|
| 1 | saída A | 8 | +15 V |
| 2 | entrada - A | 7 | saída B |
| 3 | entrada + A | 6 | entrada - B |
| 4 | -15 V | 5 | entrada + B |

Desacoplamento: 100 nF do pino 8 ao terra e do pino 4 ao terra, junto de cada CI.

## Ligações

**Estágio 1 (U1A), 2ª ordem, a = 1,618**

| Componente | Valor | De | Para |
|---|---:|---|---|
| R11 | 9,1 kΩ | entrada | nó A1 |
| R12 | 27 kΩ | nó A1 | U1 pino 3 |
| C12 | 10 nF | nó A1 | U1 pino 1 |
| C11 | 10 nF | U1 pino 3 | terra |
| R14 | 78,6 kΩ | U1 pino 1 | U1 pino 2 |
| R13 | 68 kΩ | U1 pino 2 | terra |

**Estágio 2 (U1B), 2ª ordem, a = 0,618**

| Componente | Valor | De | Para |
|---|---:|---|---|
| R21 | 20 kΩ | U1 pino 1 | nó A2 |
| R22 | 13 kΩ | nó A2 | U1 pino 5 |
| C22 | 10 nF | nó A2 | U1 pino 7 |
| C21 | 10 nF | U1 pino 5 | terra |
| R24 | 71,6 kΩ | U1 pino 7 | U1 pino 6 |
| R23 | 62 kΩ | U1 pino 6 | terra |

**Estágio 3 (U2A), 1ª ordem**

| Componente | Valor | De | Para |
|---|---:|---|---|
| R31 | 16 kΩ | U1 pino 7 | U2 pino 3 |
| C31 | 10 nF | U2 pino 3 | terra |
| R33 | 34,6 kΩ | U2 pino 1 | U2 pino 2 |
| R32 | 30 kΩ | U2 pino 2 | terra |

U2B (sobra): pino 5 no terra, pino 6 no pino 7. Saída do filtro: U2 pino 1.

## Medidas

1. ±15 V; entrada senoidal de 1 Vpp sem offset.
2. Conferência em 100 Hz: U1 pino 1 = 2,2 Vpp; U1 pino 7 = 4,6 Vpp; U2 pino 1 = 10,0 Vpp.
3. CH1 na entrada, CH2 na saída, as duas pontas em x10 e os canais configurados igual.
4. Em cada frequência: Vpp dos dois canais, atraso Δt (ou fase) e foto da tela. Fase = -360° · f · Δt.
5. Corte: frequência em que a saída cai a 0,707 do valor em 100 Hz (≈ 7,1 Vpp).

| Frequência | Saída prevista | Fase | Fase na tela |
|---:|---:|---:|---:|
| 100 Hz | 10,0 Vpp | -19° | -19° |
| 200 Hz | 10,0 Vpp | -37° | -37° |
| 500 Hz | 10,0 Vpp | -96° | -96° |
| 800 Hz | 9,63 Vpp | -168° | -168° |
| 1 kHz | 7,04 Vpp | -227° | +133° |
| 1,2 kHz | 3,65 Vpp | -275° | +85° |
| 1,5 kHz | 1,28 Vpp | -317° | +43° |
| 2 kHz | 308 mVpp | -354° | +6° |
| 3 kHz | 41 mVpp | -387° | -27° |

Em 3 kHz, se o ruído atrapalhar, usar 5 Vpp na entrada só nesse ponto.

Fotos em `imgs/protoboard/`, com os nomes de `imgs/protoboard/LEIA-ME.txt`.
