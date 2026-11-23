# Roteiro de bancada: passa-baixa Butterworth de quinta ordem

Projeto pelo capítulo 8 do Pertence Jr.: dois estágios de segunda ordem VCVS (Figura 8.3) seguidos de um de primeira ordem (Figura 8.1), cada um com ganho 2,15.

Corte previsto de 998 Hz, ganho total de 10,0 V/V (20,0 dB), queda de 100 dB/década.

## Esquemático

![Esquemático de bancada do filtro de quinta ordem](imgs/protoboard/esquematico_bancada.svg)

Os números em vermelho são os pinos do TL082. Nos nomes, `Rxy` é o resistor `Ry` do livro no estágio `x`. Há uma cópia em PNG, para abrir no celular ou imprimir: `imgs/protoboard/esquematico_bancada.png`.

## Material

| Qtde | Componente | Onde |
|---:|---|---|
| 2 | TL082 | três amplificadores usados, um de sobra |
| 5 | capacitor 10 nF, poliéster | C11, C12, C21, C22, C31 |
| 4 | capacitor 100 nF, cerâmico | desacoplamento |
| 1 | 9,1 kΩ | R11 |
| 1 | 27 kΩ | R12 |
| 2 | 68 kΩ | R13 e parte de R24 |
| 1 | 75 kΩ | parte de R14 |
| 2 | 3,6 kΩ | parte de R14 e de R24 |
| 1 | 20 kΩ | R21 |
| 1 | 13 kΩ | R22 |
| 1 | 62 kΩ | R23 |
| 1 | 16 kΩ | R31 |
| 1 | 30 kΩ | R32 |
| 1 | 33 kΩ e 1 de 1,6 kΩ | R33 |

Se o laboratório só tiver a série E12, estas associações em série servem:

| Valor do projeto | Associação E12 |
|---:|---|
| 9,1 kΩ | 8,2 kΩ + 1 kΩ |
| 13 kΩ | 12 kΩ + 1 kΩ |
| 16 kΩ | 15 kΩ + 1 kΩ |
| 20 kΩ | 10 kΩ + 10 kΩ |
| 30 kΩ | 15 kΩ + 15 kΩ |
| 62 kΩ | 56 kΩ + 5,6 kΩ |
| 78,6 kΩ | 68 kΩ + 10 kΩ |
| 71,6 kΩ | 68 kΩ + 3,3 kΩ |
| 34,6 kΩ | 33 kΩ + 1,5 kΩ |

Essas trocas mudam o ganho de cada estágio em menos de 0,5 %.

Se puder, meça os cinco capacitores de 10 nF e os resistores R11, R12, R21, R22 e R31 antes de montar e anote os valores. O corte medido segue os componentes reais, e um capacitor 10 % fora do valor desloca o corte na mesma proporção.

## Pinagem do TL082

| Pino | Função | Pino | Função |
|---:|---|---:|---|
| 1 | saída A | 8 | +15 V |
| 2 | entrada - A | 7 | saída B |
| 3 | entrada + A | 6 | entrada - B |
| 4 | -15 V | 5 | entrada + B |

Em cada CI, um capacitor de 100 nF do pino 8 ao terra e outro do pino 4 ao terra, o mais perto possível do chip.

## Ligações

**Estágio 1 (U1, amplificador A): segunda ordem, a = 1,618**

| Componente | Valor | De | Para |
|---|---:|---|---|
| R11 | 9,1 kΩ | entrada do filtro | nó A1 |
| R12 | 27 kΩ | nó A1 | U1 pino 3 |
| C12 | 10 nF | nó A1 | U1 pino 1 |
| C11 | 10 nF | U1 pino 3 | terra |
| R14 | 78,6 kΩ (75 kΩ + 3,6 kΩ) | U1 pino 1 | U1 pino 2 |
| R13 | 68 kΩ | U1 pino 2 | terra |

**Estágio 2 (U1, amplificador B): segunda ordem, a = 0,618**

| Componente | Valor | De | Para |
|---|---:|---|---|
| R21 | 20 kΩ | U1 pino 1 | nó A2 |
| R22 | 13 kΩ | nó A2 | U1 pino 5 |
| C22 | 10 nF | nó A2 | U1 pino 7 |
| C21 | 10 nF | U1 pino 5 | terra |
| R24 | 71,6 kΩ (68 kΩ + 3,6 kΩ) | U1 pino 7 | U1 pino 6 |
| R23 | 62 kΩ | U1 pino 6 | terra |

**Estágio 3 (U2, amplificador A): primeira ordem**

| Componente | Valor | De | Para |
|---|---:|---|---|
| R31 | 16 kΩ | U1 pino 7 | U2 pino 3 |
| C31 | 10 nF | U2 pino 3 | terra |
| R33 | 34,6 kΩ (33 kΩ + 1,6 kΩ) | U2 pino 1 | U2 pino 2 |
| R32 | 30 kΩ | U2 pino 2 | terra |

**Amplificador de sobra (U2, B):** pino 5 no terra e pino 6 ligado ao pino 7.

A saída do filtro é o pino 1 de U2.

## Medidas

- **Alimentação:** ±15 V.
- **Entrada:** senoide de 1 Vpp, sem offset. A saída chega a 10,0 Vpp na banda passante.
- **Osciloscópio:** CH1 na entrada, CH2 na saída, as duas pontas na mesma atenuação (x10) e o canal configurado igual. Na Atividade 02 a primeira rodada foi descartada por causa disso.
- **Leituras em cada frequência:** Vpp dos dois canais, fase e uma foto da tela.
- **Frequências:** 100, 200, 500 e 800 Hz; 1, 1,2, 1,5, 2 e 3 kHz.
- **Corte:** depois da tabela, varie a frequência perto de 1 kHz até a saída cair para 0,707 do valor medido em 100 Hz (cerca de 7,1 Vpp) e anote essa frequência e a fase.

Valores previstos, com 1 Vpp na entrada:

| Frequência | Saída | Fase | Fase na tela |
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

O osciloscópio mostra a fase entre -180° e +180°; a última coluna é o que deve aparecer.

Em 3 kHz a saída prevista é de 41 mVpp. Se o ruído atrapalhar, aumente a entrada para 5 Vpp só nesse ponto: a saída continua pequena e o ganho é o mesmo.

## Conferência rápida antes de medir

Meça a saída de cada estágio em 100 Hz com 1 Vpp na entrada. Cada estágio multiplica por 2,15, então os valores esperados localizam um erro de montagem sem precisar desmontar nada:

| Ponto | Esperado em 100 Hz |
|---|---:|
| U1 pino 1 (estágio 1) | 2,2 Vpp |
| U1 pino 7 (estágio 2) | 4,6 Vpp |
| U2 pino 1 (saída) | 10,0 Vpp |

## Fotos

Salvar em `imgs/protoboard/` com os nomes de `imgs/protoboard/LEIA-ME.txt`.
