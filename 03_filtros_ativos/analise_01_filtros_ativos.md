# Análise 01 - Filtros ativos com amplificadores operacionais

**Curso:** Engenharia Eletrônica<br>**Unidade curricular:** Filtros Ativos<br>**Professor:** Luis Carlos Martinhago Schlichting

## 1. Objetivo

Projetar, simular e analisar os filtros abaixo e montar o filtro de quinta ordem em bancada.

| Item | Filtro | Corte | Ganho | Amplificador |
|:---:|---|---:|---:|---|
| 1 | Passa-alta, 1ª ordem | 230 Hz | 3 | TL082 |
| 2 | Passa-alta, 1ª ordem | 230 Hz | 30 | TL082 |
| 3 | Passa-baixa, 1ª ordem | 10 kHz | 10 | TL082 e LM324 |
| 4 | Passa-baixa, 5ª ordem, Butterworth | 1 kHz | 10 | TL082 |

Em cada filtro foram levantados módulo e fase de 1 Hz a 200 MHz, com ganho na banda passante, ganho e fase no corte e taxa de atenuação. O enunciado cita "ganhos 3 e 29" na comparação dos itens 1 e 2; foi adotado ganho 30, e 29 é a razão $R_3/R_2$ correspondente.

## 2. Fundamentação teórica

Referência: Pertence Jr., *Amplificadores Operacionais e Filtros Ativos*, cap. 8. Todos os filtros usam a estrutura VCVS (Sallen-Key).

### 2.1 Filtros de primeira ordem (Figuras 8.1 e 8.4)

Rede RC ($R_1$, $C$) na entrada não inversora, $R_2$ da entrada inversora ao terra e $R_3$ na realimentação. No passa-baixa $R_1$ está em série e $C$ vai ao terra; no passa-alta as posições se invertem.

$$K=1+\frac{R_3}{R_2}\qquad R_2=\frac{K}{K-1}R_1\qquad R_3=K R_1\qquad C\approx\frac{10}{f_c}\ \mu\text{F}$$

$$R_{1,PB}=\frac{1}{b\,\omega_c C}\ \text{(8-3)}\qquad R_{1,PA}=\frac{b}{\omega_c C}\ \text{(8-18)}$$

$$H_{PB}(s)=\frac{K}{1+sR_1C}\qquad H_{PA}(s)=K\,\frac{sR_1C}{1+sR_1C}$$

Em filtro de 1ª ordem isolado, ou Butterworth, $b=1$ e as duas expressões de $R_1$ coincidem. $R_2$ e $R_3$ fazem $R_1=R_2\parallel R_3$ (mínimo offset). No corte o ganho cai 3 dB e a fase é ±45°; fora da banda a atenuação é de 20 dB/déc.

### 2.2 Filtro de segunda ordem (Figura 8.3)

$R_1$ e $R_2$ em série até a entrada não inversora, $C_1$ dessa entrada ao terra, $C_2$ do nó entre os resistores à saída, $R_3$ e $R_4$ no ganho.

$$K=1+\frac{R_4}{R_3}\qquad R_1=\frac{2}{\left[aC_2+\sqrt{\left[a^2+4b(K-1)\right]C_2^2-4bC_1C_2}\,\right]\omega_c}\qquad R_2=\frac{1}{bC_1C_2R_1\omega_c^2}$$

$$R_3=\frac{K(R_1+R_2)}{K-1}\qquad R_4=K(R_1+R_2)\qquad C_1\le\frac{\left[a^2+4b(K-1)\right]C_2}{4b}\qquad C_2\approx\frac{10}{f_c}\ \mu\text{F}$$

$$H(s)=\frac{K}{s^2R_1R_2C_1C_2+s\left[C_1(R_1+R_2)+R_1C_2(1-K)\right]+1}$$

### 2.3 Filtros de ordem superior (seção 8.4)

Associação em cascata de estágios de 2ª ordem e, se a ordem for ímpar, um de 1ª ordem, colocado por último. Os parâmetros $a$ e $b$ de cada estágio vêm da Tabela 8.1 (Butterworth, reproduzida no Anexo A) e o ganho é distribuído igualmente:

$$K=\sqrt[m]{K_T}$$

Para $n=5$: $a=1{,}618$ e $a=0{,}618$ ($b=1$) nos estágios de 2ª ordem. Cada polo contribui com -20 dB/déc e -45° no corte: o filtro completo tem -100 dB/déc e -225° no corte.

### 2.4 Influência do amplificador

Com um polo dominante, o amplificador não inversor de ganho $K$ tem banda $GBW/K$ (Atividade 02). Valores usados: GBW = 3 MHz (TL082) e 1 MHz (LM324). Esse polo limita a banda do passa-alta e soma -20 dB/déc e até -90° à resposta do passa-baixa.

## 3. Projeto

Em todos os estágios, depois de arredondar $R_2$ (ou $R_3$ no 2ª ordem) para valor comercial, o resistor de realimentação foi ajustado para manter $K$.

### 3.1 Itens 1 e 2: passa-alta, 230 Hz (Quadro-Projeto 4)

$C$ = 10/230 = 0,043 µF → 47 nF. $R_1$ = 1/(2π · 230 · 47 nF) = 14,7 kΩ → 15 kΩ, $f_c$ = 226 Hz.

| Item | K | $R_2$ calc. | $R_2$ | $R_3$ calc. | $R_3$ | K obtido |
|:---:|---:|---:|---:|---:|---|---:|
| 1 | 3 | 22,1 kΩ | 22 kΩ | 44,2 kΩ | 44 kΩ (22 k + 22 k) | 3,00 |
| 2 | 30 | 15,2 kΩ | 15 kΩ | 442 kΩ | 435 kΩ (430 k + 5,1 k) | 30,0 |

### 3.2 Item 3: passa-baixa, 10 kHz (Quadro-Projeto 1)

$C$ = 10/10 000 = 1 nF.

| Componente | Calculado | Usado |
|---|---:|---|
| $R_1$ | 15,9 kΩ | 16 kΩ |
| $R_2$ | 17,7 kΩ | 18 kΩ |
| $R_3$ | 159 kΩ | 162 kΩ (150 k + 12 k) |

$f_c$ = 9,95 kHz e $K$ = 1 + 162/18 = 10,0.

### 3.3 Item 4: passa-baixa Butterworth de 5ª ordem, 1 kHz, ganho 10 (Quadro-Projeto 3 e 1)

$K=\sqrt[3]{10}=2{,}154$ por estágio. Parâmetros da Tabela 8.1 para $n=5$ (Anexo A): $a$ = 1,618034 (estágio 1), $a$ = 0,618034 (estágio 2) e $b$ = 1 em todos, inclusive no estágio de 1ª ordem. $C_2$ = 10/1000 = 10 nF. A condição de $C_1$ admite até 18,1 nF (estágio 1) e 12,5 nF (estágio 2); foi usado 10 nF em todos os capacitores.

| Estágio | | $R_1$ | $R_2$ | $R_3$ | $R_4$ |
|---|---|---:|---:|---:|---:|
| 1 (2ª ordem, a = 1,618) | calculado | 9,32 kΩ | 27,2 kΩ | 68,1 kΩ | 78,7 kΩ |
| | usado | 9,1 kΩ | 27 kΩ | 68 kΩ | 78,6 kΩ (75 k + 3,6 k) |
| 2 (2ª ordem, a = 0,618) | calculado | 19,7 kΩ | 12,9 kΩ | 60,7 kΩ | 70,1 kΩ |
| | usado | 20 kΩ | 13 kΩ | 62 kΩ | 71,6 kΩ (68 k + 3,6 k) |
| 3 (1ª ordem) | calculado | 15,9 kΩ | 29,7 kΩ | 34,3 kΩ | |
| | usado | 16 kΩ | 30 kΩ | 34,6 kΩ (33 k + 1,6 k) | |

Ganho total: 2,156 × 2,155 × 2,153 = 10,0 V/V (20,0 dB). São usados dois TL082; o quarto amplificador fica como seguidor com a entrada no terra. Na montagem, cada componente recebe o número do estágio antes do índice do livro (R21 = $R_1$ do estágio 2).

## 4. Resultados: teoria e simulação

**Teoria:** funções de transferência da seção 2 com os valores comerciais e amplificador de um polo (seção 2.4).

**Simulação:** Proteus, gerador senoidal de 1 V, alimentação de ±15 V, análise FREQUENCY de 1 Hz a 200 MHz (100 pontos por década), modelos SPICE `TL082` e `LM324/NS`, pontas no nó RC e nas saídas. Os valores foram lidos nos dados exportados (Export Graph Data): patamar da banda passante, frequência em que o ganho cai 3 dB, ganho e fase nesse ponto e taxa de atenuação = diferença de ganho entre dois pontos do trecho linear da queda dividida pelo número de décadas entre eles ($\Delta G/\log(f_2/f_1)$). Os pontos usados estão marcados nos gráficos de comparação.

Nos gráficos de comparação a fase do Proteus é mostrada contínua. Nas figuras do Proteus ela aparece entre -180° e +180°, com saltos de 360° (seção 4.2).

### 4.1 Itens 1 e 2: passa-alta

![Bode teórico dos itens 1 e 2](imgs/geradas/bode_teorico_itens_1_2.svg){width=100%}

*Gráfico 1 - Passa-alta, teórico: nó RC, saída com K = 3 e saída com K = 30.*

:::: {.lado}
![Circuito dos itens 1 e 2 no Proteus](imgs/simulacao/circuito_itens_1_2.png){width=37%} ![Gráfico FREQUENCY do Proteus, itens 1 e 2](imgs/simulacao/bode_proteus_itens_1_2.png){width=60%}
::::

*Figura 1 (esquerda) - Circuito no Proteus: U1 com K = 3 e U2 com K = 30 no mesmo nó RC. Figura 2 (direita) - Resposta no Proteus. Ganho: K = 3 em verde, K = 30 em vermelho, nó RC em azul. Fase: K = 3 em amarelo, K = 30 em magenta, nó RC em ciano.*

![Itens 1 e 2: Proteus e teórico](imgs/geradas/bode_sim_x_teoria_itens_1_2.svg){width=92%}

*Gráfico 2 - Passa-alta: Proteus (contínuo) e teoria (tracejado). Quadrados: pontos usados na taxa de atenuação, no trecho linear (2,26 e 22,6 Hz). Pontos cheios: valores do Proteus no corte inferior e nos cortes superiores.*

| Curva (teoria / Proteus) | Ganho na banda | Corte inferior | Ganho no corte | Fase no corte | Taxa, 2,26 a 22,6 Hz | Corte superior |
|---|---:|---:|---:|---:|---:|---:|
| Nó RC | 0 / 0,00 dB | 226 / 226 Hz | -3,0 / -3,01 dB | +45 / +45,0° | 20 / 20,0 dB/déc | não há |
| K = 3 | 9,54 / 9,54 dB | 226 / 226 Hz | 6,53 / 6,53 dB | +45 / +45,0° | 20 / 20,0 dB/déc | 1 / 1,38 MHz |
| K = 30 | 29,5 / 29,52 dB | 225 / 225 Hz | 26,5 / 26,51 dB | +45 / +45,0° | 20 / 20,0 dB/déc | 100 / 117 kHz |

- **Antes e depois da parte ativa:** a saída é a curva do RC deslocada de 20 log K, com o mesmo corte, a mesma inclinação e a mesma fase até cerca de 10 kHz.
- **Ganho:** o corte superior é o polo do amplificador, em $GBW/K$. Com K dez vezes maior, a banda cai cerca de uma década (1,38 MHz → 117 kHz).
- **Amplificador:** o modelo do Proteus tem GBW de 3,45 MHz e um segundo polo em 6,5 MHz (seção 4.2), por isso os cortes superiores simulados ficam acima dos teóricos e a fase chega a -178° em 200 MHz.

### 4.2 Item 3: passa-baixa, TL082 e LM324

![Bode teórico do item 3](imgs/geradas/bode_teorico_item_3.svg){width=100%}

*Gráfico 3 - Passa-baixa, teórico: nó RC, saída com TL082 e saída com LM324.*

:::: {.lado}
![Circuito do item 3 no Proteus](imgs/simulacao/circuito_item_3.png){width=37%} ![Gráfico FREQUENCY do Proteus, item 3](imgs/simulacao/bode_proteus_item_3.png){width=60%}
::::

*Figura 3 (esquerda) - Circuito no Proteus: U1 (TL082) e U2 (LM324) com os mesmos resistores. Figura 4 (direita) - Resposta no Proteus. Ganho: TL082 em verde, LM324 em vermelho, nó RC em azul. Fase: TL082 em amarelo, LM324 em magenta, nó RC em ciano.*

![Item 3: Proteus e teórico](imgs/geradas/bode_sim_x_teoria_item_3.svg){width=92%}

*Gráfico 4 - Passa-baixa: Proteus (contínuo) e teoria (tracejado). Quadrados: pontos usados na taxa de atenuação (100 kHz e 1 MHz). Pontos cheios: ganho e fase no corte.*

| Curva (teoria / Proteus) | Ganho na banda | Corte | Ganho no corte | Fase no corte | Taxa, 100 kHz a 1 MHz |
|---|---:|---:|---:|---:|---:|
| Nó RC | 0 / 0,00 dB | 9,95 / 9,91 kHz | -3,0 / -3,01 dB | -45,0 / -45,0° | -20 / -19,9 dB/déc |
| TL082 | 20,0 / 20,00 dB | 9,94 / 9,90 kHz | 17,0 / 16,99 dB | -46,9 / -46,6° | -30 / -29,0 dB/déc |
| LM324 | 20,0 / 20,00 dB | 9,85 / 9,78 kHz | 17,0 / 16,99 dB | -50,3 / -51,9° | -37 / -41,3 dB/déc |

- **Antes e depois da parte ativa:** até o corte, a saída é a curva do RC deslocada de 20 dB. Acima dele, o RC tende a -20 dB/déc e -90°; as saídas somam o polo do amplificador e tendem a -40 dB/déc e -180°.
- **TL082 × LM324:** mesmo módulo até o corte. O polo do LM324 ($GBW/K$ ≈ 85 kHz no Proteus) fica uma década acima do corte e já atrasa a fase em 5° em relação ao TL082 (≈ 360 kHz). Em 1 MHz a diferença é de 16 dB e 75° (-29,5 dB e -169° no TL082; -45,3 dB e -244° no LM324).

**Fase na Figura 4.** O Proteus desenha a fase entre -180° e +180°: a saída do LM324 cruza -180° em 260 kHz e a do TL082 em 1,5 MHz, e nesses pontos a curva salta 360°. Desfeitos os saltos (Gráfico 4), a fase é contínua. Além disso, a fase passa de -180° porque os modelos SPICE têm mais de um polo. Ajustando a resposta do amplificador (saída dividida pelo nó RC):

| Modelo | GBW | Polos adicionais |
|---|---:|---:|
| TL082 | 3,45 MHz | 6,5 MHz |
| LM324 | 0,76 MHz | 1,1 MHz e 2,3 MHz |

Com esses polos, a fase teórica coincide com a simulada com erro menor que 1° até 1 MHz (LM324 em 1 MHz: -244,0° na teoria e -244,4° no Proteus, contra -173,7° com um polo). O corte, o ganho e a fase no corte não dependem desses polos.

### 4.3 Item 4: quinta ordem

![Bode teórico do item 4](imgs/geradas/bode_teorico_item_4.svg){width=100%}

*Gráfico 5 - Quinta ordem, teórico: saída de cada estágio.*

:::: {.lado}
![Circuito do item 4 no Proteus](imgs/simulacao/circuito_item_4.png){width=33%} ![Gráfico FREQUENCY do Proteus, item 4](imgs/simulacao/bode_proteus_item_4.png){width=64%}
::::

*Figura 5 (esquerda) - Circuito no Proteus. O sinal entra em R9 e passa por U2 (estágio 1, a = 1,618), U3 (estágio 2, a = 0,618) e U1 (estágio 3, 1ª ordem). Figura 6 (direita) - Resposta no Proteus. Ganho: saída do filtro, U1, em verde; estágio 1, U2, em vermelho; estágio 2, U3, em azul. Fase: U1 em amarelo, U2 em magenta, U3 em ciano. Abaixo de -150 dB a saída sai da área do gráfico.*

![Item 4: Proteus e teórico](imgs/geradas/bode_sim_x_teoria_item_4.svg){width=92%}

*Gráfico 6 - Quinta ordem: Proteus (contínuo) e teoria (tracejado). Quadrados: pontos usados na taxa de atenuação (2 e 4 kHz). Pontos cheios: ganho e fase no corte.*

| Ponto (teoria / Proteus) | Ganho na banda | Corte | Ganho no corte | Fase no corte | Taxa, 2 a 4 kHz |
|---|---:|---:|---:|---:|---:|
| Estágio 1 | 6,67 / 6,67 dB | 863 / 863 Hz | 3,66 / 3,66 dB | -78,7 / -78,7° | -37,6 / -37,6 dB/déc |
| Estágio 2 | 13,34 / 13,34 dB | 1,13 / 1,13 kHz | 10,33 / 10,33 dB | -211,8 / -211,7° | -82,1 / -82,1 dB/déc |
| Saída do filtro | 20,00 / 20,00 dB | 998 / 998 Hz | 16,99 / 16,99 dB | -226,4 / -226,3° | -99,7 / -99,7 dB/déc |

- **Resposta Butterworth:** banda plana (máximo de 20,05 dB), corte em 998 Hz, -225° no corte e -100 dB/déc, como previsto na seção 2.3.
- **Estágios:** isolados, não são planos. O estágio 1 cai 3 dB em 863 Hz e o estágio 2 tem pico de 15,2 dB perto do corte; só o conjunto é plano.
- **Amplificador:** não afeta a banda passante nem a transição. Acima de 60 kHz, nos estágios de 2ª ordem, o sinal passa por $C_2$ quando o ganho de malha acaba, e o ganho para de cair (patamares de -35 dB e -78 dB). O estágio de 1ª ordem no fim mantém a saída do filtro abaixo de -140 dB acima de 50 kHz (0,1 µV para 1 Vpp na entrada).

## 5. Implementação prática

> **Pendente.** Montagem e medidas ainda não feitas.

![Esquemático de bancada do filtro de quinta ordem](imgs/protoboard/esquematico_bancada_relatorio.svg){width=100%}

*Figura 7 - Esquemático de montagem. Números em vermelho: pinos do TL082 (pino 8 em +15 V, pino 4 em -15 V). Rxy = resistor $R_y$ do livro no estágio x.*

**Procedimento** (material e ligações em `guia_bancada.md`):

1. Com 1 Vpp em 100 Hz na entrada, conferir a saída de cada estágio.
2. CH1 na entrada e CH2 na saída, pontas em x10.
3. Em cada frequência, medir $V_e$, $V_s$ e o atraso $\Delta t$ da saída em relação à entrada. Ganho = $20\log(V_s/V_e)$; fase = $-360°\cdot f\cdot\Delta t$. Acima de 800 Hz a fase lida na tela deve ser corrigida em -360°.
4. Corte: frequência em que $V_s$ = 0,707 × $V_s$(100 Hz).

**Conferência dos estágios (100 Hz, 1 Vpp):**

| Ponto | Previsto | Medido |
|---|---:|---:|
| Saída do estágio 1 (U1, pino 1) | 2,2 Vpp | |
| Saída do estágio 2 (U1, pino 7) | 4,6 Vpp | |
| Saída do filtro (U2, pino 1) | 10,0 Vpp | |

**Resposta em frequência (1 Vpp na entrada):**

| Frequência | Ganho previsto | Saída prevista | Fase prevista | Fase na tela | Entrada medida | Saída medida | Ganho medido | Fase medida |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 100 Hz | 20,0 dB | 10,0 Vpp | -19° | -19° | | | | |
| 200 Hz | 20,0 dB | 10,0 Vpp | -37° | -37° | | | | |
| 500 Hz | 20,0 dB | 10,0 Vpp | -96° | -96° | | | | |
| 800 Hz | 19,7 dB | 9,63 Vpp | -168° | -168° | | | | |
| 1 kHz | 17,0 dB | 7,04 Vpp | -227° | +133° | | | | |
| 1,2 kHz | 11,2 dB | 3,65 Vpp | -275° | +85° | | | | |
| 1,5 kHz | 2,1 dB | 1,28 Vpp | -317° | +43° | | | | |
| 2 kHz | -10,2 dB | 308 mVpp | -354° | +6° | | | | |
| 3 kHz | -27,8 dB | 41 mVpp | -387° | -27° | | | | |

**Corte e atenuação:**

| Grandeza | Previsto | Medido |
|---|---:|---:|
| Frequência de corte | 998 Hz | |
| Saída no corte | 7,07 Vpp | |
| Fase no corte | -226° (+134° na tela) | |
| Taxa de 2 a 3 kHz | -100 dB/déc | |

Saturação e slew rate não aparecem na análise AC. A saída máxima de 10 Vpp cabe em ±15 V, e com SR = 13 V/µs o TL082 só distorce essa amplitude acima de $SR/(\pi V_{pp})\approx 410$ kHz.

## 6. Conclusão

> **Parcial.** Falta a comparação com a bancada.

- Os quatro filtros projetados pelo capítulo 8 do Pertence atendem ao especificado na simulação: 226 Hz (itens 1 e 2), 9,90 kHz (item 3) e 998 Hz com 20,0 dB, -226° no corte e -100 dB/déc (item 4). As diferenças em relação a 230 Hz, 10 kHz e 1 kHz vêm dos valores comerciais.
- Nos filtros de 1ª ordem, a parte ativa soma 20 log K à rede RC sem alterar o corte nem a inclinação, e acrescenta o polo do amplificador em $GBW/K$, que limita a banda do passa-alta (1,38 MHz com K = 3; 117 kHz com K = 30).
- No passa-baixa de 10 kHz, TL082 e LM324 têm o mesmo módulo até o corte; o LM324, de menor GBW, atrasa mais a fase e atenua mais acima do corte.
- A teoria com amplificador de um polo prevê ganho, corte e fase no corte com erro < 0,1 dB e 2°; com os polos adicionais dos modelos SPICE, reproduz a fase simulada com erro < 1° até 1 MHz.

## Anexo A - Tabela 8.1 do Pertence Jr.

Parâmetros $a$ e $b$ para filtros Butterworth até a oitava ordem (Pertence Jr., cap. 8, seção 8.10). Cada linha é um estágio; "—" indica o estágio de 1ª ordem. Em destaque, os valores usados no item 4.

| n | a | b | Uso no item 4 |
|:---:|---:|---:|---|
| 2 | 1,414214 | 1 | |
| 3 | 1,000000 | 1 | |
| | — | 1 | |
| 4 | 0,765367 | 1 | |
| | 1,847759 | 1 | |
| **5** | **0,618034** | **1** | **estágio 2 (2ª ordem)** |
| | **1,618034** | **1** | **estágio 1 (2ª ordem)** |
| | **—** | **1** | **estágio 3 (1ª ordem)** |
| 6 | 0,517638 | 1 | |
| | 1,414214 | 1 | |
| | 1,931852 | 1 | |
| 7 | 0,445042 | 1 | |
| | 1,246980 | 1 | |
| | 1,801938 | 1 | |
| | — | 1 | |
| 8 | 0,390181 | 1 | |
| | 1,111140 | 1 | |
| | 1,662939 | 1 | |
| | 1,961571 | 1 | |

Para $n=5$, os três estágios formam o polinômio de Butterworth normalizado:

$$D(s)=(s+1)(s^2+0{,}618\,s+1)(s^2+1{,}618\,s+1)$$