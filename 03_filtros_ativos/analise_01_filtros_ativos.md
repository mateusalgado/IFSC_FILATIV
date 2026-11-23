# Análise 01 - Filtros ativos com amplificadores operacionais

**Curso:** Engenharia Eletrônica<br>**Unidade curricular:** Filtros Ativos<br>**Professor:** Luis Carlos Martinhago Schlichting

## 1. Objetivo

Projetar, simular e analisar quatro filtros ativos e montar o último em bancada:

| Item | Filtro | Corte | Ganho | Amplificador |
|:---:|---|---:|---:|---|
| 1 | Passa-alta de primeira ordem | 230 Hz | 3 | TL082 |
| 2 | Passa-alta de primeira ordem | 230 Hz | 30 | TL082 |
| 3 | Passa-baixa de primeira ordem | 10 kHz | 10 | TL082 e LM324 |
| 4 | Passa-baixa de quinta ordem | 1 kHz | 10 | TL082 |

No item 4, a aproximação, o corte, o ganho e o amplificador são escolha minha. Para cada filtro levanto módulo e fase de 1 Hz a 200 MHz e leio o ganho na banda passante, o ganho e a fase no corte e a taxa de atenuação.

O projeto segue o capítulo 8 de Pertence Jr., *Amplificadores Operacionais e Filtros Ativos*: estrutura VCVS, Quadros-Projeto 1, 3 e 4 e Tabela 8.1. Os números de equação e de figura citados na seção 2 são os do livro.

## 2. Projeto

### 2.1 Equações dos filtros de primeira ordem

O passa-baixa (Figura 8.1) e o passa-alta (Figura 8.4) usam uma rede RC ligada à entrada não inversora e dois resistores de ganho. Com $R_1$ e $C$ na rede, $R_2$ da entrada inversora ao terra e $R_3$ na realimentação:

$$K=1+\frac{R_3}{R_2}\qquad R_1=\frac{1}{b\,\omega_c C}\qquad R_2=\frac{K}{K-1}R_1\qquad R_3=K R_1$$

O parâmetro $b$ vale 1 em um filtro de primeira ordem. As duas últimas equações fazem $R_1=R_2\parallel R_3$, o que minimiza o offset de entrada. O capacitor segue a regra prática do livro, com $f_c$ em Hz e o resultado em µF:

$$C\approx\frac{10}{f_c}$$

Com essa regra $R_1$ fica sempre perto de 16 kΩ, qualquer que seja o corte. A rede RC dá os dois pontos de medida pedidos: o nó RC (antes da parte ativa) e a saída do amplificador (depois).

$$H_{PA}(s)=K\,\frac{sR_1C}{1+sR_1C}\qquad H_{PB}(s)=K\,\frac{1}{1+sR_1C}$$

### 2.2 Itens 1 e 2: passa-alta, 230 Hz (Quadro-Projeto 4)

$C$ = 10/230 = 0,043 µF → 47 nF.

$$R_1=\frac{1}{2\pi\cdot 230\cdot 47\ \text{nF}}=14{,}7\ \text{k}\Omega\ \rightarrow\ 15\ \text{k}\Omega$$

Com os valores comerciais o corte fica em 226 Hz, 1,8 % abaixo do pedido.

| Item | K | $R_2$ calculado | $R_2$ usado | $R_3$ calculado | $R_3$ usado | K obtido |
|:---:|---:|---:|---:|---:|---|---:|
| 1 | 3 | 22,1 kΩ | 22 kΩ | 44,2 kΩ | 44 kΩ (22 kΩ + 22 kΩ) | 3,00 |
| 2 | 30 | 15,2 kΩ | 15 kΩ | 442 kΩ | 435 kΩ (430 kΩ + 5,1 kΩ) | 30,0 |

Depois de arredondar $R_2$, escolhi $R_3=(K-1)R_2$ para manter o ganho exato.

O enunciado pede ganho 30 no item 2 e cita "ganhos 3 e 29" na comparação. Adotei 30; 29 é a razão $R_3/R_2$ que dá esse ganho.

### 2.3 Item 3: passa-baixa, 10 kHz, ganho 10 (Quadro-Projeto 1)

$C$ = 10/10 000 = 0,001 µF = 1 nF.

| Componente | Calculado | Usado |
|---|---:|---|
| $R_1=1/(\omega_c C)$ | 15,9 kΩ | 16 kΩ |
| $R_2=K R_1/(K-1)$ | 17,7 kΩ | 18 kΩ |
| $R_3=K R_1$ | 159 kΩ | 162 kΩ (150 kΩ + 12 kΩ) |

O corte fica em 9,95 kHz e o ganho em 1 + 162/18 = 10,0. O mesmo circuito é simulado com TL082 e com LM324.

### 2.4 Item 4: passa-baixa de quinta ordem (seção 8.4)

Escolhi Butterworth, corte em 1 kHz, ganho total 10 (20 dB) e TL082. Butterworth porque a banda passante é plana e os parâmetros saem direto da Tabela 8.1. O corte em 1 kHz fica longe dos limites de banda e de slew rate do TL082.

O filtro é a associação em cascata de dois estágios de segunda ordem e um de primeira, todos com a mesma frequência de corte. Seguindo o livro:

- **Ganho por estágio:** igual em todos, $K=\sqrt[3]{K_T}=\sqrt[3]{10}=2{,}154$ (Equação 8-29).
- **Ordem dos estágios:** o de primeira ordem fica por último.
- **Parâmetros (Tabela 8.1, n = 5):** $a$ = 1,618 e $a$ = 0,618 nos estágios de segunda ordem, com $b$ = 1 em todos.

Cada estágio de segunda ordem é um VCVS (Figura 8.3), com $R_1$ e $R_2$ em série até a entrada não inversora, $C_1$ dessa entrada ao terra, $C_2$ do nó entre os resistores à saída, $R_3$ da entrada inversora ao terra e $R_4$ na realimentação:

$$K=1+\frac{R_4}{R_3}\qquad R_1=\frac{2}{\left[aC_2+\sqrt{\left[a^2+4b(K-1)\right]C_2^2-4bC_1C_2}\,\right]\omega_c}\qquad R_2=\frac{1}{bC_1C_2R_1\omega_c^2}$$

$$R_3=\frac{K(R_1+R_2)}{K-1}\qquad R_4=K(R_1+R_2)\qquad C_1\le\frac{\left[a^2+4b(K-1)\right]C_2}{4b}$$

$C_2$ = 10/1000 = 0,01 µF = 10 nF. A condição de $C_1$ dá no máximo 18,1 nF no estágio 1 e 12,5 nF no estágio 2; usei 10 nF nos dois, o que deixa todos os capacitores iguais.

| Estágio | Componente | Calculado | Usado |
|---|---|---:|---|
| 1 (a = 1,618) | $R_1$ | 9,32 kΩ | 9,1 kΩ |
| | $R_2$ | 27,2 kΩ | 27 kΩ |
| | $R_3$ | 68,1 kΩ | 68 kΩ |
| | $R_4$ | 78,7 kΩ | 78,6 kΩ (75 kΩ + 3,6 kΩ) |
| 2 (a = 0,618) | $R_1$ | 19,7 kΩ | 20 kΩ |
| | $R_2$ | 12,9 kΩ | 13 kΩ |
| | $R_3$ | 60,7 kΩ | 62 kΩ |
| | $R_4$ | 70,1 kΩ | 71,6 kΩ (68 kΩ + 3,6 kΩ) |
| 3 (primeira ordem) | $R_1$ | 15,9 kΩ | 16 kΩ |
| | $R_2$ | 29,7 kΩ | 30 kΩ |
| | $R_3$ | 34,3 kΩ | 34,6 kΩ (33 kΩ + 1,6 kΩ) |

Como nos itens anteriores, depois de arredondar o resistor ao terra ajustei o de realimentação para manter K = 2,15. O ganho total fica em 2,156 × 2,155 × 2,153 = 10,0 V/V (20,0 dB).

No circuito, cada componente recebe o número do estágio antes do índice do livro: R21 é o $R_1$ do estágio 2, C12 é o $C_2$ do estágio 1.

São três amplificadores, ou seja, dois TL082. O amplificador que sobra fica como seguidor com a entrada no terra.

## 3. Previsão teórica

Calculei as respostas com as funções de transferência de cada estágio, já com os valores comerciais, e um amplificador de um polo, com produto ganho-banda (GBW) de 3 MHz no TL082 e 1 MHz no LM324. Em um estágio não inversor de ganho K, esse polo aparece em $GBW/K$. Para o estágio de segunda ordem:

$$H(s)=\frac{K}{s^2R_1R_2C_1C_2+s\left[C_1(R_1+R_2)+R_1C_2(1-K)\right]+1}$$

| Filtro | Ganho na banda passante | Corte | Ganho no corte | Fase no corte | Taxa de atenuação | Polo do amplificador |
|---|---:|---:|---:|---:|---:|---:|
| Item 1, passa-alta, ganho 3 | 9,54 dB | 226 Hz | 6,53 dB | +45° | 20 dB/déc | 1 MHz |
| Item 2, passa-alta, ganho 30 | 29,5 dB | 225 Hz | 26,5 dB | +45° | 20 dB/déc | 100 kHz |
| Item 3, passa-baixa, TL082 | 20,0 dB | 9,94 kHz | 17,0 dB | -46,9° | -20 dB/déc | 300 kHz |
| Item 3, passa-baixa, LM324 | 20,0 dB | 9,85 kHz | 17,0 dB | -50,3° | -20 dB/déc | 100 kHz |
| Item 4, quinta ordem | 20,0 dB | 998 Hz | 17,0 dB | -226° | -100 dB/déc | 1,4 MHz por estágio |

![Bode teórico dos itens 1 e 2](imgs/geradas/bode_teorico_itens_1_2.svg)

*Gráfico 1 - Passa-alta teórico: RC sozinho, saída com ganho 3 e saída com ganho 30.*

![Bode teórico do item 3](imgs/geradas/bode_teorico_item_3.svg)

*Gráfico 2 - Passa-baixa teórico: RC sozinho, saída com TL082 e saída com LM324.*

![Bode teórico do item 4](imgs/geradas/bode_teorico_item_4.svg)

*Gráfico 3 - Quinta ordem teórico: saída de cada estágio.*

O que espero ver na simulação:

- **Parte ativa:** soma o ganho à curva do RC, sem mudar o corte nem a inclinação.
- **Ganho:** quanto maior, mais baixo fica o polo do amplificador. O passa-alta vira um passa-faixa, com limite superior em 1 MHz (ganho 3) ou 100 kHz (ganho 30).
- **Amplificador:** no item 3 o polo do LM324 fica só uma década acima do corte e já atrasa a fase em 5° em 10 kHz. No TL082 o efeito é três vezes mais distante.
- **Quinta ordem:** cinco polos dão 100 dB/déc e -225° no corte, 45° por polo. Os estágios isolados não são Butterworth: o estágio 1 já está 3 dB abaixo em 863 Hz, e o pico do estágio 2 perto do corte compensa essa queda.

## 4. Simulação no Proteus

Em todos os circuitos a entrada é um gerador senoidal de 1 V, a alimentação é de ±15 V e o gráfico FREQUENCY varre de 1 Hz a 200 MHz com 100 pontos por década. Há uma ponta de tensão no nó RC e uma em cada saída. Os amplificadores usam os modelos SPICE do Proteus (`TL082` e `LM324/NS`).

Fiz as leituras nos dados exportados do gráfico (Export Graph Data):

- **Ganho na banda passante:** valor do patamar.
- **Frequência de corte:** onde o ganho fica 3 dB abaixo do patamar.
- **Ganho e fase no corte:** valores das duas curvas nessa frequência.
- **Taxa de atenuação:** diferença de ganho entre duas frequências, dividida pelo número de décadas entre elas.

Exemplo, com o item 1: o patamar é 9,54 dB, e a curva cruza 6,53 dB em 226 Hz, onde a fase é +45,0°. Na região de queda o ganho é -30,5 dB em 2,26 Hz e -10,6 dB em 22,6 Hz: 19,9 dB em uma década.

### 4.1 Passa-alta (itens 1 e 2)

![Circuito dos itens 1 e 2 no Proteus](imgs/simulacao/circuito_itens_1_2.png)

*Figura 1 - Passa-alta no Proteus: U1 com ganho 3 e U2 com ganho 30, ligados ao mesmo nó RC (C1 = 47 nF, R5 = 15 kΩ).*

![Gráfico FREQUENCY do Proteus, itens 1 e 2](imgs/simulacao/bode_proteus_itens_1_2.png)

*Figura 2 - Gráfico do Proteus, de 1 Hz a 200 MHz. Ganho em dB no eixo esquerdo: ganho 3 em verde, ganho 30 em vermelho e nó RC em azul. Fase em graus no eixo direito: ganho 3 em amarelo, ganho 30 em magenta e nó RC em ciano.*

![Itens 1 e 2: Proteus e teórico](imgs/geradas/bode_sim_x_teoria_itens_1_2.svg)

*Gráfico 4 - Passa-alta: os dados do Proteus (linha contínua) sobre a curva teórica (tracejado).*

| Curva | Ganho na banda passante | Corte inferior | Ganho no corte | Fase no corte | Taxa de atenuação | Corte superior |
|---|---:|---:|---:|---:|---:|---:|
| Nó RC (antes) | 0,00 dB | 226 Hz | -3,01 dB | +45,0° | 20,0 dB/déc | não há |
| Item 1, ganho 3 | 9,54 dB | 226 Hz | 6,53 dB | +45,0° | 20,0 dB/déc | 1,38 MHz |
| Item 2, ganho 30 | 29,52 dB | 225 Hz | 26,51 dB | +45,0° | 20,0 dB/déc | 117 kHz |

**Antes e depois da parte ativa.** Abaixo de 10 kHz as três curvas têm a mesma forma: a saída é a curva do RC mais 9,54 dB ou 29,52 dB, com a mesma fase. O corte e a inclinação de 20 dB/déc não mudam.

**Influência do ganho.** O ganho só altera a alta frequência. Em 100 kHz a saída de ganho 3 ainda está em 9,5 dB e -5°, e a de ganho 30 já caiu para 27,2 dB e -41°. O corte superior ficou em 1,38 MHz e 117 kHz: multiplicar o ganho por 10 custou cerca de uma década de banda.

**Influência do amplificador.** O limite superior é do TL082, não da rede RC, que continua em 0 dB até 200 MHz. O modelo do Proteus tem GBW perto de 4 MHz, acima dos 3 MHz da previsão, e por isso os cortes superiores simulados são maiores que os teóricos. Acima de 3 MHz a fase passa de -90° e chega a -178°: o modelo tem um segundo polo, que a previsão não considera.

### 4.2 Passa-baixa (item 3)

![Circuito do item 3 no Proteus](imgs/simulacao/circuito_item_3.png)

*Figura 3 - Passa-baixa no Proteus: U1 com modelo TL082 e U2 com modelo LM324, com os mesmos resistores (R5 = 16 kΩ, C2 = 1 nF, ganho 1 + 162k/18k).*

![Gráfico FREQUENCY do Proteus, item 3](imgs/simulacao/bode_proteus_item_3.png)

*Figura 4 - Gráfico do Proteus, de 1 Hz a 200 MHz. Ganho no eixo esquerdo: TL082 em verde, LM324 em vermelho e nó RC em azul. Fase no eixo direito: TL082 em amarelo, LM324 em magenta e nó RC em ciano. O Proteus mostra a fase entre -180° e +180°, daí os saltos verticais. Abaixo de -100 dB os valores não têm significado prático.*

![Item 3: Proteus e teórico](imgs/geradas/bode_sim_x_teoria_item_3.svg)

*Gráfico 5 - Passa-baixa: os dados do Proteus (linha contínua) sobre a curva teórica (tracejado), com a fase sem os saltos.*

| Curva | Ganho na banda passante | Corte | Ganho no corte | Fase no corte | Taxa de 100 kHz a 1 MHz |
|---|---:|---:|---:|---:|---:|
| Nó RC (antes) | 0,00 dB | 9,91 kHz | -3,01 dB | -45,0° | -19,9 dB/déc |
| TL082 | 20,00 dB | 9,90 kHz | 16,99 dB | -46,6° | -29,0 dB/déc |
| LM324 | 20,00 dB | 9,78 kHz | 16,99 dB | -51,9° | -41,3 dB/déc |

**Antes e depois da parte ativa.** Até o corte, a saída é a curva do RC mais 20 dB. Depois dele, o RC segue em -20 dB/déc e para em -90°, enquanto as saídas caem mais rápido e continuam atrasando, porque o polo do amplificador se soma ao do filtro.

**TL082 e LM324.** Na banda passante e no corte os dois dão o mesmo módulo. A diferença está na fase e acima do corte:

| Frequência | TL082 | LM324 |
|---:|---:|---:|
| 10 kHz | 16,9 dB, -46,9° | 16,9 dB, -52,7° |
| 100 kHz | -0,4 dB, -101° | -3,9 dB, -142° |
| 1 MHz | -29,5 dB, -169° | -45,3 dB, -244° |

Com ganho 10, o polo do LM324 fica perto de 100 kHz e o do TL082 perto de 400 kHz. No corte o LM324 já atrasa 5° a mais que o TL082; em 1 MHz a diferença é de 16 dB e 75°. Para um passa-baixa de 10 kHz com ganho 10, o TL082 fica mais perto da resposta de primeira ordem. O LM324 atende se só o módulo até o corte importar.

### 4.3 Quinta ordem (item 4)

![Circuito do item 4 no Proteus](imgs/simulacao/circuito_item_4.png)

*Figura 5 - Quinta ordem no Proteus. O sinal entra em R9 e passa por U2 (estágio 1, a = 1,618), U3 (estágio 2, a = 0,618) e U1 (estágio 3, primeira ordem); a saída do filtro é U1(OP).*

![Gráfico FREQUENCY do Proteus, item 4](imgs/simulacao/bode_proteus_item_4.png)

*Figura 6 - Gráfico do Proteus, de 1 Hz a 200 MHz. Ganho no eixo esquerdo: saída do filtro, U1(OP), em verde; estágio 1, U2(OP), em vermelho; estágio 2, U3(OP), em azul. Fase no eixo direito: U1 em amarelo, U2 em magenta e U3 em ciano, com saltos onde ela cruza -180°. A reta em -200 dB acima de 30 MHz é o piso numérico do Proteus, não uma medida.*

![Item 4: Proteus e teórico](imgs/geradas/bode_sim_x_teoria_item_4.svg)

*Gráfico 6 - Quinta ordem: os dados do Proteus (linha contínua) sobre a curva teórica (tracejado), com a fase sem os saltos.*

| Ponto | Ganho na banda passante | Corte (-3 dB) | Ganho no corte | Fase no corte | Taxa de atenuação |
|---|---:|---:|---:|---:|---:|
| Saída do estágio 1 | 6,67 dB | 863 Hz | 3,66 dB | -78,7° | -37,6 dB/déc (2 a 4 kHz) |
| Saída do estágio 2 | 13,34 dB | 1,13 kHz | 10,33 dB | -211,7° | -82,1 dB/déc (2 a 4 kHz) |
| Saída do filtro | 20,00 dB | 998 Hz | 16,99 dB | -226,3° | -99,7 dB/déc (2 a 4 kHz) |

A simulação repete a previsão: 20,00 dB, corte em 998 Hz, -226° no corte e 100 dB/déc. A banda passante é plana, com máximo de 20,05 dB, e de 2 kHz a 4 kHz a saída cai de -10,1 dB para -40,1 dB. Os estágios isolados não são Butterworth: o estágio 1 já está 3 dB abaixo em 863 Hz, e o estágio 2 tem um pico de 15,2 dB perto do corte que compensa essa queda. Só o conjunto é plano até 1 kHz.

**Influência do amplificador.** Em 1 kHz o TL082 não aparece na resposta. Ele aparece na banda de rejeição: acima de 60 kHz a saída do estágio 1 para de cair e sobe até um patamar perto de -35 dB, e a do estágio 2 faz o mesmo a partir de 80 kHz, com patamar perto de -78 dB. No estágio de segunda ordem o capacitor $C_2$ liga a entrada à saída do amplificador; quando o ganho de malha acaba, o sinal passa por esse caminho. O estágio de primeira ordem, por último, não tem esse caminho e atenua esse vazamento: a saída do filtro fica abaixo de -140 dB em toda a faixa acima de 20 kHz. Na bancada isso não aparece: -140 dB de 1 Vpp são 0,1 µV.

## 5. Implementação prática do filtro de quinta ordem

> **Pendente.** Montagem e medidas ainda não feitas.

Previsão para a bancada, com 1 Vpp na entrada e alimentação de ±15 V:

| Frequência | Ganho previsto | Saída prevista | Fase prevista | Entrada medida | Saída medida | Ganho medido | Fase medida |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 100 Hz | 10,0 (20,0 dB) | 10,0 Vpp | -19° | | | | |
| 200 Hz | 10,0 (20,0 dB) | 10,0 Vpp | -37° | | | | |
| 500 Hz | 10,0 (20,0 dB) | 10,0 Vpp | -96° | | | | |
| 800 Hz | 9,63 (19,7 dB) | 9,63 Vpp | -168° | | | | |
| 1 kHz | 7,04 (17,0 dB) | 7,04 Vpp | -227° | | | | |
| 1,2 kHz | 3,65 (11,2 dB) | 3,65 Vpp | -275° | | | | |
| 1,5 kHz | 1,28 (2,1 dB) | 1,28 Vpp | -317° | | | | |
| 2 kHz | 0,31 (-10,2 dB) | 308 mVpp | -354° | | | | |
| 3 kHz | 0,041 (-27,8 dB) | 41 mVpp | -387° | | | | |

O osciloscópio mostra a fase entre -180° e +180°: -227° aparece na tela como +133°, e -354°, como +6°.

A varredura AC do Proteus é linear e não mostra saturação nem slew rate. Conferi os dois à parte: a saída máxima, de 10,0 Vpp, cabe na alimentação de ±15 V, e com o slew rate de 13 V/µs do TL082 uma senoide dessa amplitude só deforma acima de $f=SR/(\pi V_{pp})\approx 410$ kHz.

## 6. Conclusão

> **Parcial.** Falta a comparação com a bancada do filtro de quinta ordem.

Os quatro filtros, projetados pelo capítulo 8 de Pertence Jr., atendem ao pedido na simulação. Os passa-alta cortam em 226 Hz com 9,54 dB e 29,52 dB; o passa-baixa corta em 9,90 kHz com 20,00 dB; o de quinta ordem corta em 998 Hz com 20,00 dB, -226° no corte e 100 dB/déc. A diferença para os 230 Hz, 10 kHz e 1 kHz pedidos vem do arredondamento dos resistores para valores comerciais.

Nos filtros de primeira ordem a parte ativa não muda o corte nem a inclinação da rede RC: ela soma o ganho e acrescenta o polo do amplificador. Esse polo desce na proporção em que o ganho sobe, de 1,38 MHz com ganho 3 para 117 kHz com ganho 30.

O amplificador pesa quando esse polo fica perto do corte. No passa-baixa de 10 kHz com ganho 10, o LM324 atrasa a fase 5° a mais que o TL082 no corte e 75° a mais em 1 MHz, com o mesmo módulo na banda passante. No filtro de quinta ordem, com corte em 1 kHz, o TL082 só aparece na banda de rejeição, em níveis que a bancada não mede.

A previsão com amplificador de um polo acertou ganho, corte e fase no corte com erro menor que 0,1 dB e 1°. Ela erra acima de 1 MHz, onde os modelos do Proteus têm mais polos.