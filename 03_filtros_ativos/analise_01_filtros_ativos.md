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

Em cada filtro foram levantados módulo e fase de 1 Hz a 200 MHz, com ganho na banda passante, início da atenuação, frequência de corte, ganho e fase no corte e taxa de atenuação. O enunciado cita "ganhos 3 e 29" na comparação dos itens 1 e 2; foi adotado ganho 30, e 29 é a razão $R_3/R_2$ correspondente.

## 2. Fundamentação teórica

Referência: Pertence Jr., *Amplificadores Operacionais e Filtros Ativos*, capítulo 8. As equações têm a numeração do livro. Todos os filtros usam a estrutura VCVS (Sallen-Key), não inversora.

### 2.1 Passa-baixa de primeira ordem (Figura 8.1, Quadro-Projeto 1)

$R_1$ em série com a entrada não inversora, $C$ dessa entrada ao terra, $R_2$ da entrada inversora ao terra e $R_3$ na realimentação.

$$K=1+\frac{R_3}{R_2}\qquad\text{(8-1)}$$

$$R_1=\frac{R_2R_3}{R_2+R_3}\qquad\text{(8-2)}$$

$$R_1=\frac{1}{b\,\omega_c C}\qquad\text{(8-3)}$$

$$R_2=\frac{K}{K-1}R_1\qquad\text{(8-4)}$$

$$R_3=K R_1\qquad\text{(8-5)}$$

A Equação 8-2 é a condição de mínimo offset. $C$ é escolhido próximo de $10/f_c$ ($f_c$ em Hz, $C$ em µF). Em filtro de primeira ordem isolado, $b=1$.

### 2.2 Passa-alta de primeira ordem (Figura 8.4, Quadro-Projeto 4)

Mesma estrutura, com $R_1$ e $C$ trocados de posição (transformação RC → CR).

$$K=1+\frac{R_3}{R_2}\qquad\text{(8-17)}$$

$$R_1=\frac{b}{\omega_c C}\qquad\text{(8-18)}$$

$$R_2=\frac{K}{K-1}R_1\qquad\text{(8-19)}$$

$$R_3=K R_1\qquad\text{(8-20)}$$

No passa-alta de primeira ordem, $b=1$ sempre.

### 2.3 Passa-baixa de segunda ordem (Figura 8.3, Quadro-Projeto 3)

$R_1$ e $R_2$ em série até a entrada não inversora, $C_1$ dessa entrada ao terra, $C_2$ do nó entre os resistores à saída, $R_3$ da entrada inversora ao terra e $R_4$ na realimentação.

$$K=1+\frac{R_4}{R_3}\qquad\text{(8-11)}$$

$$R_1=\frac{2}{\left[aC_2+\sqrt{\left[a^2+4b(K-1)\right]C_2^2-4bC_1C_2}\,\right]\omega_c}\qquad\text{(8-12)}$$

$$R_2=\frac{1}{bC_1C_2R_1\omega_c^2}\qquad\text{(8-13)}$$

$$R_3=\frac{K(R_1+R_2)}{K-1}\qquad\text{(8-14)}$$

$$R_4=K(R_1+R_2)\qquad\text{(8-15)}$$

$$C_1\le\frac{\left[a^2+4b(K-1)\right]C_2}{4b}\qquad\text{(8-16)}$$

$C_2$ é escolhido próximo de $10/f_c$. Os parâmetros $a$ e $b$ vêm da Tabela 8.1 (Butterworth).

### 2.4 Filtros de ordem superior à segunda (seção 8.4)

Associação em cascata de estágios de segunda ordem e, se a ordem for ímpar, um estágio de primeira ordem, que deve ser o último. Cada estágio é projetado como um estágio independente, com os parâmetros $a$ e $b$ da tabela para a ordem do filtro completo (Tabela 8.1, reproduzida no Anexo A). O ganho total $K_T$ é dividido igualmente entre os $m$ estágios:

$$K=\sqrt[m]{K_T}\qquad\text{(8-29)}$$

## 3. Projeto

Cada valor calculado é seguido do valor comercial usado (→). As Figuras 1 a 3 são os circuitos montados no Proteus.

### 3.1 Itens 1 e 2: passa-alta, 230 Hz (Quadro-Projeto 4)

Capacitor, pela regra $C\approx 10/f_c$:

$$C=\frac{10}{230}=0{,}043\ \mu\text{F}\ \rightarrow\ 47\ \text{nF}$$

Resistor da rede RC, com $b=1$:

$$R_1=\frac{b}{\omega_c C}=\frac{1}{2\pi\cdot 230\cdot 47\times10^{-9}}=14{,}7\ \text{k}\Omega\ \rightarrow\ 15\ \text{k}\Omega\qquad\text{(8-18)}$$

Item 1, $K=3$:

$$R_2=\frac{K}{K-1}R_1=\frac{3}{2}\cdot 14{,}7\ \text{k}\Omega=22{,}1\ \text{k}\Omega\ \rightarrow\ 22\ \text{k}\Omega\qquad\text{(8-19)}$$

$$R_3=K R_1=3\cdot 14{,}7\ \text{k}\Omega=44{,}2\ \text{k}\Omega\ \rightarrow\ 44\ \text{k}\Omega\ (22\ \text{k}+22\ \text{k})\qquad\text{(8-20)}$$

Item 2, $K=30$:

$$R_2=\frac{K}{K-1}R_1=\frac{30}{29}\cdot 14{,}7\ \text{k}\Omega=15{,}2\ \text{k}\Omega\ \rightarrow\ 15\ \text{k}\Omega\qquad\text{(8-19)}$$

$$R_3=K R_1=30\cdot 14{,}7\ \text{k}\Omega=442\ \text{k}\Omega\ \rightarrow\ 435\ \text{k}\Omega\ (430\ \text{k}+5{,}1\ \text{k})\qquad\text{(8-20)}$$

Conferência com os valores usados:

$$f_c=\frac{1}{2\pi R_1 C}=\frac{1}{2\pi\cdot 15\ \text{k}\Omega\cdot 47\ \text{nF}}=226\ \text{Hz}\qquad\text{(8-18)}$$

$$K_1=1+\frac{44}{22}=3{,}00\qquad K_2=1+\frac{435}{15}=30{,}0\qquad\text{(8-17)}$$

| Componente | Calculado | Usado |
|---|---:|---|
| $C$ | 43 nF | 47 nF |
| $R_1$ | 14,7 kΩ | 15 kΩ |
| $R_2$, item 1 | 22,1 kΩ | 22 kΩ |
| $R_3$, item 1 | 44,2 kΩ | 44 kΩ (22 k + 22 k) |
| $R_2$, item 2 | 15,2 kΩ | 15 kΩ |
| $R_3$, item 2 | 442 kΩ | 435 kΩ (430 k + 5,1 k) |

![Circuito dos itens 1 e 2 no Proteus](imgs/simulacao/circuito_itens_1_2.png){width=36%}

*Figura 1 - Itens 1 e 2 no Proteus. C1 e R5 formam a rede RC ($C$ e $R_1$ do livro), comum aos dois amplificadores. U1: K = 3 (R2 e R1 são $R_2$ e $R_3$ do livro). U2: K = 30 (R4 e R3).*

### 3.2 Item 3: passa-baixa, 10 kHz (Quadro-Projeto 1)

$$C=\frac{10}{10\,000}=0{,}001\ \mu\text{F}=1\ \text{nF}$$

Com $b=1$ e $K=10$:

$$R_1=\frac{1}{b\,\omega_c C}=\frac{1}{2\pi\cdot 10\,000\cdot 1\times10^{-9}}=15{,}9\ \text{k}\Omega\ \rightarrow\ 16\ \text{k}\Omega\qquad\text{(8-3)}$$

$$R_2=\frac{K}{K-1}R_1=\frac{10}{9}\cdot 15{,}9\ \text{k}\Omega=17{,}7\ \text{k}\Omega\ \rightarrow\ 18\ \text{k}\Omega\qquad\text{(8-4)}$$

$$R_3=K R_1=10\cdot 15{,}9\ \text{k}\Omega=159\ \text{k}\Omega\ \rightarrow\ 162\ \text{k}\Omega\ (150\ \text{k}+12\ \text{k})\qquad\text{(8-5)}$$

Conferência com os valores usados:

$$f_c=\frac{1}{2\pi R_1 C}=\frac{1}{2\pi\cdot 16\ \text{k}\Omega\cdot 1\ \text{nF}}=9{,}95\ \text{kHz}\qquad\text{(8-3)}$$

$$K=1+\frac{162}{18}=10{,}0\qquad\text{(8-1)}$$

| Componente | Calculado | Usado |
|---|---:|---|
| $C$ | 1 nF | 1 nF |
| $R_1$ | 15,9 kΩ | 16 kΩ |
| $R_2$ | 17,7 kΩ | 18 kΩ |
| $R_3$ | 159 kΩ | 162 kΩ (150 k + 12 k) |

![Circuito do item 3 no Proteus](imgs/simulacao/circuito_item_3.png){width=36%}

*Figura 2 - Item 3 no Proteus. R5 e C2 formam a rede RC ($R_1$ e $C$ do livro), comum aos dois amplificadores. U1: TL082. U2: LM324. Os dois usam os mesmos resistores de ganho.*

### 3.3 Item 4: passa-baixa Butterworth de 5ª ordem, 1 kHz, ganho 10 (Quadros-Projeto 3 e 1)

Dois estágios de segunda ordem e um de primeira ordem, por último ($m=3$). Ganho de cada estágio:

$$K=\sqrt[m]{K_T}=\sqrt[3]{10}=2{,}154\qquad\text{(8-29)}$$

Parâmetros da Tabela 8.1 para $n=5$ (Anexo A):

| Estágio | Tipo | a | b |
|:---:|---|---:|---:|
| 1 | 2ª ordem | 1,618034 | 1 |
| 2 | 2ª ordem | 0,618034 | 1 |
| 3 | 1ª ordem | — | 1 |

Capacitores, com $\omega_c=2\pi\cdot 1000=6283\ \text{rad/s}$:

$$C_2=\frac{10}{1000}=0{,}01\ \mu\text{F}=10\ \text{nF}$$

Foi usado $C_1=C_2=10$ nF em todos os estágios, como no exemplo da seção 8.4 do livro. A Equação 8-16 é atendida nos dois estágios de segunda ordem.

**Estágio 1** ($a=1{,}618034$, $b=1$):

$$C_1\le\frac{\left[a^2+4b(K-1)\right]C_2}{4b}=\frac{\left[2{,}618+4{,}618\right]\cdot 10\ \text{nF}}{4}=18{,}1\ \text{nF}\qquad\text{(8-16)}$$

$$R_1=\frac{2}{\left[1{,}618+\sqrt{7{,}236-4}\,\right]\cdot 10\times10^{-9}\cdot 6283}=9{,}32\ \text{k}\Omega\ \rightarrow\ 9{,}1\ \text{k}\Omega\qquad\text{(8-12)}$$

$$R_2=\frac{1}{bC_1C_2R_1\omega_c^2}=\frac{1}{(10\times10^{-9})^2\cdot 9316\cdot 6283^2}=27{,}2\ \text{k}\Omega\ \rightarrow\ 27\ \text{k}\Omega\qquad\text{(8-13)}$$

$$R_3=\frac{K(R_1+R_2)}{K-1}=\frac{2{,}154\cdot 36{,}5\ \text{k}\Omega}{1{,}154}=68{,}1\ \text{k}\Omega\ \rightarrow\ 68\ \text{k}\Omega\qquad\text{(8-14)}$$

$$R_4=K(R_1+R_2)=2{,}154\cdot 36{,}5\ \text{k}\Omega=78{,}7\ \text{k}\Omega\ \rightarrow\ 78{,}6\ \text{k}\Omega\ (75\ \text{k}+3{,}6\ \text{k})\qquad\text{(8-15)}$$

**Estágio 2** ($a=0{,}618034$, $b=1$):

$$C_1\le\frac{\left[0{,}382+4{,}618\right]\cdot 10\ \text{nF}}{4}=12{,}5\ \text{nF}\qquad\text{(8-16)}$$

$$R_1=\frac{2}{\left[0{,}618+\sqrt{5{,}000-4}\,\right]\cdot 10\times10^{-9}\cdot 6283}=19{,}7\ \text{k}\Omega\ \rightarrow\ 20\ \text{k}\Omega\qquad\text{(8-12)}$$

$$R_2=\frac{1}{(10\times10^{-9})^2\cdot 19\,674\cdot 6283^2}=12{,}9\ \text{k}\Omega\ \rightarrow\ 13\ \text{k}\Omega\qquad\text{(8-13)}$$

$$R_3=\frac{2{,}154\cdot 32{,}5\ \text{k}\Omega}{1{,}154}=60{,}7\ \text{k}\Omega\ \rightarrow\ 62\ \text{k}\Omega\qquad\text{(8-14)}$$

$$R_4=2{,}154\cdot 32{,}5\ \text{k}\Omega=70{,}1\ \text{k}\Omega\ \rightarrow\ 71{,}6\ \text{k}\Omega\ (68\ \text{k}+3{,}6\ \text{k})\qquad\text{(8-15)}$$

**Estágio 3** (primeira ordem, $b=1$):

$$R_1=\frac{1}{b\,\omega_c C}=\frac{1}{6283\cdot 10\times10^{-9}}=15{,}9\ \text{k}\Omega\ \rightarrow\ 16\ \text{k}\Omega\qquad\text{(8-3)}$$

$$R_2=\frac{K}{K-1}R_1=\frac{2{,}154}{1{,}154}\cdot 15{,}9\ \text{k}\Omega=29{,}7\ \text{k}\Omega\ \rightarrow\ 30\ \text{k}\Omega\qquad\text{(8-4)}$$

$$R_3=K R_1=2{,}154\cdot 15{,}9\ \text{k}\Omega=34{,}3\ \text{k}\Omega\ \rightarrow\ 34{,}6\ \text{k}\Omega\ (33\ \text{k}+1{,}6\ \text{k})\qquad\text{(8-5)}$$

Nos três estágios, o resistor de realimentação usado ($R_4$ ou $R_3$) foi recalculado a partir do outro resistor de ganho já arredondado, para manter $K$. Ganho de cada estágio com os valores usados, e ganho total:

$$K_1=1+\frac{78{,}6}{68}=2{,}156\qquad K_2=1+\frac{71{,}6}{62}=2{,}155\qquad K_3=1+\frac{34{,}6}{30}=2{,}153$$

$$K_T=2{,}156\cdot 2{,}155\cdot 2{,}153=10{,}0\ \text{V/V}\ (20{,}0\ \text{dB})$$

| Estágio | | $R_1$ | $R_2$ | $R_3$ | $R_4$ |
|--------------|---|---:|---:|---:|---:|
| 1 (2ª ordem) | calculado | 9,32 kΩ | 27,2 kΩ | 68,1 kΩ | 78,7 kΩ |
| | usado | 9,1 kΩ | 27 kΩ | 68 kΩ | 78,6 kΩ (75 k + 3,6 k) |
| 2 (2ª ordem) | calculado | 19,7 kΩ | 12,9 kΩ | 60,7 kΩ | 70,1 kΩ |
| | usado | 20 kΩ | 13 kΩ | 62 kΩ | 71,6 kΩ (68 k + 3,6 k) |
| 3 (1ª ordem) | calculado | 15,9 kΩ | 29,7 kΩ | 34,3 kΩ | |
| | usado | 16 kΩ | 30 kΩ | 34,6 kΩ (33 k + 1,6 k) | |

![Circuito do item 4 no Proteus](imgs/simulacao/circuito_item_4.png){width=40%}

*Figura 3 - Item 4 no Proteus. O sinal entra em R9 e passa por U2 (estágio 1), U3 (estágio 2) e U1 (estágio 3, de 1ª ordem). Saída do filtro em U1.*

## 4. Resultados: teoria e simulação

**Curvas teóricas:** resposta em frequência dos circuitos das Figuras 8.1, 8.3 e 8.4 do livro, calculada com os valores comerciais da seção 3. Para o amplificador foi usado o produto ganho-banda (GBW) da folha de dados, 3 MHz no TL082 e 1 MHz no LM324, que limita a banda do estágio de ganho $K$ em $GBW/K$ (Atividade 02).

**Simulação:** Proteus, gerador senoidal de 1 V, alimentação de ±15 V, análise FREQUENCY de 1 Hz a 200 MHz (100 pontos por década), modelos SPICE `TL082` e `LM324/NS`, pontas no nó RC e nas saídas.

Os valores das colunas "Proteus" foram lidos nos arquivos exportados da simulação (`dados/PASSA_ALTA.DAT`, `dados/PASSA_BAIXA.DAT` e `dados/QUINTA_ORDEM.DAT`), por interpolação entre os pontos simulados. As colunas "teoria" vêm do cálculo com os mesmos valores comerciais; por isso as duas coincidem enquanto o amplificador se comporta como ideal e só se afastam em alta frequência, onde o modelo SPICE do amplificador pesa.

**Grandezas lidas** nos dados exportados do Proteus (Export Graph Data):

- **Ganho na banda passante:** patamar da curva de ganho.
- **Início da atenuação:** frequência em que o ganho fica 1 dB abaixo do patamar. É o ponto em que o filtro deixa de ser plano.
- **Frequência de corte $f_c$:** frequência em que o ganho fica 3 dB abaixo do patamar.
- **Taxa de atenuação:** diferença de ganho entre dois pontos do trecho linear da banda de rejeição, dividida pelo número de décadas entre eles. É medida no sentido em que o ganho cai. No passa-alta esse sentido é o das frequências decrescentes, por isso a taxa também é negativa (-20 dB/déc). Os dois pontos estão marcados com quadrados nos gráficos de comparação.


O Proteus desenha a fase entre -180° e +180°, com saltos de 360° quando ela passa desses limites. Nos gráficos de comparação os saltos foram desfeitos e a fase é contínua.

### 4.1 Itens 1 e 2: passa-alta

![Bode teórico dos itens 1 e 2](imgs/geradas/bode_teorico_itens_1_2.svg){width=100%}

*Figura 4 - Passa-alta, teórico: antes do amplificador (nó RC) e depois dele (saídas com K = 3 e K = 30).*

![Gráfico FREQUENCY do Proteus, itens 1 e 2](imgs/simulacao/bode_proteus_itens_1_2.png){width=66%}

*Figura 5 - Passa-alta no Proteus. Ganho: K = 3 em verde, K = 30 em vermelho, nó RC em azul. Fase: K = 3 em amarelo, K = 30 em magenta, nó RC em ciano.*

![Itens 1 e 2: Proteus e teórico](imgs/geradas/bode_sim_x_teoria_itens_1_2.svg){width=92%}

*Figura 6 - Passa-alta: Proteus (contínuo) e teoria (tracejado). Quadrados: pontos da taxa de atenuação (22,6 e 2,26 Hz). Círculo vazado: início da atenuação. Pontos cheios: corte inferior e cortes superiores.*

**Tabela 1 - Passa-alta: ganho na banda, início da atenuação e corte.**

| Curva | Ganho na banda (dB)<br>teoria | Ganho na banda (dB)<br>Proteus | Início, -1 dB (Hz)<br>teoria | Início, -1 dB (Hz)<br>Proteus | Corte, -3 dB (Hz)<br>teoria | Corte, -3 dB (Hz)<br>Proteus |
|--------------|---:|---:|---:|---:|---:|---:|
| Antes do amplificador (RC) | 0,00 | 0,00 | 444 | 444 | 226 | 226 |
| Depois, K = 3 | 9,54 | 9,54 | 443 | 443 | 226 | 226 |
| Depois, K = 30 | 29,52 | 29,52 | 439 | 440 | 225 | 225 |

**Tabela 2 - Passa-alta: ganho e fase no corte, taxa de atenuação e corte superior.**

| Curva | Ganho no corte (dB)<br>teoria | Ganho no corte (dB)<br>Proteus | Fase no corte<br>teoria | Fase no corte<br>Proteus | Taxa (dB/déc)<br>teoria | Taxa (dB/déc)<br>Proteus | Corte superior<br>teoria | Corte superior<br>Proteus |
|--------------|---:|---:|---:|---:|---:|---:|---:|---:|
| Antes do amplificador (RC) | -3,01 | -3,01 | +45,0° | +45,0° | -20,0 | -20,0 | não há | não há |
| Depois, K = 3 | 6,53 | 6,53 | +45,0° | +45,0° | -20,0 | -20,0 | 1,00 MHz | 1,38 MHz |
| Depois, K = 30 | 26,51 | 26,51 | +45,0° | +45,0° | -20,0 | -20,0 | 100 kHz | 117 kHz |

**Tabela 3 - Passa-alta, antes e depois do amplificador (Proteus): ganho em dB.**

| Frequência | Antes (RC) | Depois, K = 3 | Diferença | Depois, K = 30 | Diferença |
|---:|---:|---:|---:|---:|---:|
| 22,6 Hz | -20,03 | -10,49 | 9,54 | 9,51 | 29,54 |
| 226 Hz | -3,01 | 6,54 | 9,54 | 26,54 | 29,54 |
| 2,26 kHz | -0,04 | 9,50 | 9,54 | 29,50 | 29,54 |
| 10 kHz | 0,00 | 9,54 | 9,54 | 29,51 | 29,51 |
| 100 kHz | 0,00 | 9,52 | 9,52 | 27,16 | 27,16 |
| 1 MHz | 0,00 | 7,76 | 7,76 | 10,74 | 10,74 |

**Tabela 4 - Passa-alta, antes e depois do amplificador (Proteus): fase.**

| Frequência | Antes (RC) | Depois, K = 3 | Diferença | Depois, K = 30 | Diferença |
|---:|---:|---:|---:|---:|---:|
| 22,6 Hz | +84,3° | +84,3° | 0,0° | +84,3° | 0,0° |
| 226 Hz | +45,0° | +45,0° | 0,0° | +44,9° | -0,1° |
| 2,26 kHz | +5,7° | +5,6° | -0,1° | +4,6° | -1,1° |
| 10 kHz | +1,3° | +0,8° | -0,5° | -3,7° | -5,0° |
| 100 kHz | +0,1° | -4,9° | -5,0° | -41,3° | -41,4° |
| 1 MHz | 0,0° | -45,2° | -45,3° | -92,3° | -92,3° |

- **Antes e depois do amplificador:** até 2,26 kHz a saída é a curva do RC somada de 20 log K (9,54 dB e 29,54 dB), com diferença de fase menor que 1,1°. O amplificador não altera o corte, o início da atenuação nem a taxa de -20 dB/déc.
- **Influência do ganho:** o corte superior é a banda do amplificador, $GBW/K$. Com K dez vezes maior, ela cai cerca de uma década (1,38 MHz → 117 kHz) e a fase começa a atrasar uma década antes.
- **Influência do amplificador:** o corte superior simulado fica acima do teórico (1,38 MHz contra 1,00 MHz) porque o modelo `TL082` do Proteus tem GBW maior que o valor de 3 MHz da folha de dados.

### 4.2 Item 3: passa-baixa, TL082 e LM324

![Bode teórico do item 3](imgs/geradas/bode_teorico_item_3.svg){width=100%}

*Figura 7 - Passa-baixa, teórico: antes do amplificador (nó RC) e depois dele (saídas com TL082 e com LM324).*

![Gráfico FREQUENCY do Proteus, item 3](imgs/simulacao/bode_proteus_item_3.png){width=66%}

*Figura 8 - Passa-baixa no Proteus. Ganho: TL082 em verde, LM324 em vermelho, nó RC em azul. Fase: TL082 em amarelo, LM324 em magenta, nó RC em ciano. Os traços verticais da fase são os saltos de 360°.*

![Item 3: Proteus e teórico](imgs/geradas/bode_sim_x_teoria_item_3.svg){width=92%}

*Figura 9 - Passa-baixa: Proteus (contínuo) e teoria (tracejado). Quadrados: pontos da taxa de atenuação (100 kHz e 1 MHz). Círculo vazado: início da atenuação. Pontos cheios: ganho e fase no corte.*

**Tabela 5 - Passa-baixa: ganho na banda, início da atenuação e corte.**

| Curva | Ganho na banda (dB)<br>teoria | Ganho na banda (dB)<br>Proteus | Início, -1 dB (kHz)<br>teoria | Início, -1 dB (kHz)<br>Proteus | Corte, -3 dB (kHz)<br>teoria | Corte, -3 dB (kHz)<br>Proteus |
|--------------|---:|---:|---:|---:|---:|---:|
| Antes do amplificador (RC) | 0,00 | 0,00 | 5,06 | 5,04 | 9,95 | 9,91 |
| Depois, TL082 | 20,00 | 20,00 | 5,06 | 5,04 | 9,94 | 9,90 |
| Depois, LM324 | 20,00 | 20,00 | 5,03 | 5,00 | 9,85 | 9,78 |

**Tabela 6 - Passa-baixa: ganho e fase no corte e taxa de atenuação (100 kHz a 1 MHz).**

| Curva | Ganho no corte (dB)<br>teoria | Ganho no corte (dB)<br>Proteus | Fase no corte<br>teoria | Fase no corte<br>Proteus | Taxa (dB/déc)<br>teoria | Taxa (dB/déc)<br>Proteus |
|--------------|---:|---:|---:|---:|---:|---:|
| Antes do amplificador (RC) | -3,01 | -3,01 | -45,0° | -45,0° | -20,0 | -19,9 |
| Depois, TL082 | 16,99 | 16,99 | -46,9° | -46,6° | -30,3 | -29,0 |
| Depois, LM324 | 16,99 | 16,99 | -50,3° | -51,9° | -37,0 | -41,3 |

**Tabela 7 - Passa-baixa, antes e depois do amplificador (Proteus): ganho em dB.**

| Frequência | Antes (RC) | Depois, TL082 | Diferença | Depois, LM324 | Diferença |
|---:|---:|---:|---:|---:|---:|
| 100 Hz | 0,00 | 20,00 | 20,00 | 20,00 | 20,00 |
| 1 kHz | -0,04 | 19,96 | 20,00 | 19,95 | 20,00 |
| 9,9 kHz | -3,01 | 16,99 | 20,00 | 16,93 | 19,94 |
| 100 kHz | -20,10 | -0,42 | 19,68 | -3,90 | 16,21 |
| 1 MHz | -40,05 | -29,46 | 10,59 | -45,26 | -5,22 |

**Tabela 8 - Passa-baixa, antes e depois do amplificador (Proteus): fase.**

| Frequência | Antes (RC) | Depois, TL082 | Diferença | Depois, LM324 | Diferença |
|---:|---:|---:|---:|---:|---:|
| 100 Hz | -0,6° | -0,6° | 0,0° | -0,7° | -0,1° |
| 1 kHz | -5,8° | -5,9° | -0,2° | -6,5° | -0,8° |
| 9,9 kHz | -45,0° | -46,6° | -1,6° | -52,4° | -7,4° |
| 100 kHz | -84,2° | -100,5° | -16,3° | -142,0° | -57,8° |
| 1 MHz | -89,4° | -168,7° | -79,3° | -244,4° | -154,9° |

- **Antes e depois do amplificador:** até o corte, a saída é a curva do RC somada de 20 dB. Acima dele, o RC mantém -20 dB/déc e tende a -90°; as saídas somam a queda do amplificador e passam de -20 dB/déc e de -90°.
- **TL082 × LM324:** mesmo ganho, mesmo início da atenuação e mesmo corte. O LM324, de menor GBW, atrasa mais a fase já no corte (-51,9° contra -46,6°) e atenua mais acima dele: em 1 MHz a diferença é de 16 dB e 76°.
- **Fase além de -180°:** com um RC e um amplificador de um polo a fase iria até -180°. No Proteus ela passa desse valor (-244° no LM324 em 1 MHz) porque os modelos SPICE têm mais de um polo. O ganho na banda, o início da atenuação e o corte não são afetados.

### 4.3 Item 4: quinta ordem

![Bode teórico do item 4](imgs/geradas/bode_teorico_item_4.svg){width=100%}

*Figura 10 - Quinta ordem, teórico: saída de cada estágio.*

![Gráfico FREQUENCY do Proteus, item 4](imgs/simulacao/bode_proteus_item_4.png){width=66%}

*Figura 11 - Quinta ordem no Proteus. Ganho: saída do filtro (U1) em verde, estágio 1 (U2) em vermelho, estágio 2 (U3) em azul. Fase: U1 em amarelo, U2 em magenta, U3 em ciano. Abaixo de -150 dB a saída sai da área do gráfico.*

![Item 4: Proteus e teórico](imgs/geradas/bode_sim_x_teoria_item_4.svg){width=92%}

*Figura 12 - Quinta ordem: Proteus (contínuo) e teoria (tracejado). Quadrados: pontos da taxa de atenuação (2 e 4 kHz). Círculo vazado: início da atenuação. Pontos cheios: ganho e fase no corte.*

**Tabela 9 - Quinta ordem: ganho na banda, início da atenuação e corte.**

| Ponto | Ganho na banda (dB)<br>teoria | Ganho na banda (dB)<br>Proteus | Início, -1 dB (Hz)<br>teoria | Início, -1 dB (Hz)<br>Proteus | Corte, -3 dB (Hz)<br>teoria | Corte, -3 dB (Hz)<br>Proteus |
|--------------|---:|---:|---:|---:|---:|---:|
| Saída do estágio 1 | 6,67 | 6,67 | 533 | 533 | 863 | 863 |
| Saída do estágio 2 | 13,34 | 13,34 | 1050 | 1050 | 1130 | 1130 |
| Saída do filtro | 20,00 | 20,00 | 881 | 881 | 998 | 998 |

**Tabela 10 - Quinta ordem: ganho e fase no corte e taxa de atenuação (2 a 4 kHz).**

| Ponto | Ganho no corte (dB)<br>teoria | Ganho no corte (dB)<br>Proteus | Fase no corte<br>teoria | Fase no corte<br>Proteus | Taxa (dB/déc)<br>teoria | Taxa (dB/déc)<br>Proteus |
|--------------|---:|---:|---:|---:|---:|---:|
| Saída do estágio 1 | 3,66 | 3,66 | -78,7° | -78,7° | -37,6 | -37,6 |
| Saída do estágio 2 | 10,33 | 10,33 | -211,8° | -211,7° | -82,1 | -82,1 |
| Saída do filtro | 16,99 | 16,99 | -226,4° | -226,3° | -99,7 | -99,7 |

- **Resposta do filtro:** banda plana em 20,0 dB, início da atenuação em 881 Hz, corte em 998 Hz e -99,7 dB/déc, como esperado para $n=5$ (5 × 20 dB/déc).
- **Estágios:** a saída do estágio 1 já atenua 1 dB em 533 Hz; a do estágio 2 tem um pico de 15,2 dB perto do corte, que compensa essa queda. Só o conjunto é plano, por isso cada estágio usa os parâmetros $a$ e $b$ da ordem do filtro completo.
- **Antes e depois do amplificador:** nos estágios de segunda ordem, $C_2$ liga a rede RC à saída do amplificador. A rede fica dentro da realimentação e não há um nó "só com o filtro" para medir; a comparação é feita entre as saídas dos estágios.
- **Influência do amplificador:** não afeta a banda passante nem a região do corte. Acima de 60 kHz o ganho dos estágios de segunda ordem para de cair no Proteus (patamares de -35 dB e -78 dB), porque o amplificador já não tem ganho para manter a realimentação por $C_2$. O estágio de primeira ordem no fim mantém a saída do filtro abaixo de -140 dB.

### 4.4 Comparação entre os circuitos

Em filtros de ordem $n$, a taxa esperada é de $n$ × 20 dB/déc. A Tabela 11 compara esse valor com o obtido em cada circuito, e a Tabela 12 reúne as demais medidas do Proteus.

**Tabela 11 - Taxa de atenuação: esperada, teórica e simulada.**

| Circuito | Ordem $n$ | Esperada, $n$ × 20 (dB/déc) | Teoria (dB/déc) | Proteus (dB/déc) |
|--------------|:---:|---:|---:|---:|
| Item 1: passa-alta, K = 3 | 1 | -20 | -20,0 | -20,0 |
| Item 2: passa-alta, K = 30 | 1 | -20 | -20,0 | -20,0 |
| Item 3: passa-baixa, antes do amplificador (RC) | 1 | -20 | -20,0 | -19,9 |
| Item 3: passa-baixa, saída com TL082 | 1 | -20 | -30,3 | -29,0 |
| Item 3: passa-baixa, saída com LM324 | 1 | -20 | -37,0 | -41,3 |
| Item 4: saída do estágio 1 | 2 | -40 | -37,6 | -37,6 |
| Item 4: saída do estágio 2 | 4 | -80 | -82,1 | -82,1 |
| Item 4: saída do filtro | 5 | -100 | -99,7 | -99,7 |

**Tabela 12 - Especificado e medido no Proteus, na saída de cada circuito.**

| Circuito | Ganho especificado (dB) | Ganho no Proteus (dB) | Corte especificado | Corte no Proteus, -3 dB | Início da atenuação, -1 dB | Início / corte | Fase no corte |
|--------------|---:|---:|---:|---:|---:|---:|---:|
| Item 1: passa-alta, K = 3 | 9,54 | 9,54 | 230 Hz | 226 Hz | 443 Hz | 1,96 | +45,0° |
| Item 2: passa-alta, K = 30 | 29,54 | 29,52 | 230 Hz | 225 Hz | 440 Hz | 1,96 | +45,0° |
| Item 3: passa-baixa, TL082 | 20,00 | 20,00 | 10 kHz | 9,90 kHz | 5,04 kHz | 0,51 | -46,6° |
| Item 3: passa-baixa, LM324 | 20,00 | 20,00 | 10 kHz | 9,78 kHz | 5,00 kHz | 0,51 | -51,9° |
| Item 4: quinta ordem | 20,00 | 20,00 | 1 kHz | 998 Hz | 881 Hz | 0,88 | -226,3° |

- **Taxa de atenuação:** os filtros de primeira ordem dão -20 dB/déc e o de quinta ordem dá -99,7 dB/déc, como esperado. Nas saídas do item 3 a taxa passa de -20 dB/déc porque o trecho medido (100 kHz a 1 MHz) já inclui a queda do próprio amplificador; no nó RC, sem o amplificador, ela é de -19,9 dB/déc.
- **Estágios do item 4:** as taxas de -37,6 e -82,1 dB/déc ficam perto de -40 e -80 dB/déc. A diferença vem do trecho medido (2 a 4 kHz), que ainda está próximo do corte.
- **Início da atenuação:** nos filtros de primeira ordem a atenuação começa a uma oitava do corte (razão de 1,96 no passa-alta e de 0,51 no passa-baixa). No de quinta ordem ela começa em 0,88 do corte: a banda fica plana até mais perto de $f_c$ e a queda depois dele é cinco vezes mais rápida.
- **Fase no corte:** ±45° nos filtros de primeira ordem e -226° no de quinta ordem, cinco vezes maior.

## 5. Implementação prática

> **Pendente.** Montagem e medidas ainda não feitas.

Só o filtro de quinta ordem é montado, com dois TL082 (um amplificador sobra). O circuito é o da Figura 3; a correspondência com a montagem está abaixo e a lista de ligações está em `guia_bancada.md`.

| Estágio | Na Figura 3 | Na bancada | Pinos do TL082 (entrada +, entrada -, saída) |
|:---:|:---:|:---:|:---:|
| 1 | U2 | U1, amplificador A | 3, 2, 1 |
| 2 | U3 | U1, amplificador B | 5, 6, 7 |
| 3 | U1 | U2, amplificador A | 3, 2, 1 |

Alimentação: pino 8 em +15 V e pino 4 em -15 V. Os números de pino da Figura 3 são do símbolo usado no Proteus, não do TL082.

![Montagem do filtro de quinta ordem na protoboard](imgs/protoboard/f5_montagem.jpeg){width=45%}

*Figura 13 - Montagem do filtro de quinta ordem na protoboard, com as pontas do osciloscópio na entrada (CH1) e na saída (CH2).*

**Procedimento:**

1. Com 1 Vpp em 100 Hz na entrada, conferir a saída de cada estágio.
2. CH1 na entrada e CH2 na saída, pontas em x10.
3. Em cada frequência, medir $V_e$, $V_s$ e o atraso $\Delta t$ da saída em relação à entrada. Ganho = $20\log(V_s/V_e)$; fase = $-360°\cdot f\cdot\Delta t$. Acima de 800 Hz a fase lida na tela deve ser corrigida em -360°.
4. Início da atenuação: frequência em que $V_s$ = 0,891 × $V_s$(100 Hz), ou seja, -1 dB.
5. Corte: frequência em que $V_s$ = 0,707 × $V_s$(100 Hz), ou seja, -3 dB.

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

**Início da atenuação, corte e taxa:**

| Grandeza | Previsto | Medido |
|---|---:|---:|
| Início da atenuação (-1 dB) | 881 Hz, com 8,91 Vpp na saída | |
| Frequência de corte (-3 dB) | 998 Hz, com 7,07 Vpp na saída | |
| Fase no corte | -226° (+134° na tela) | |
| Taxa de atenuação, de 2 a 3 kHz | -100 dB/déc | |

## 6. Conclusão

> **Parcial.** Falta a comparação com a bancada.

- Os quatro filtros, projetados pelas equações do capítulo 8 do Pertence, atendem ao especificado na simulação: corte em 226 Hz (itens 1 e 2), 9,90 kHz (item 3) e 998 Hz (item 4), com os ganhos de 3, 30, 10 e 10. As diferenças em relação a 230 Hz, 10 kHz e 1 kHz vêm dos valores comerciais.
- A atenuação começa antes do corte de -3 dB: em 443 Hz no passa-alta, em 5,04 kHz no passa-baixa de primeira ordem e em 881 Hz no de quinta ordem. O filtro de quinta ordem é o que tem a banda plana mais próxima do corte.
- A taxa de atenuação foi de -20 dB/déc nos filtros de primeira ordem e de -99,7 dB/déc no de quinta ordem.
- Nos filtros de primeira ordem, o amplificador soma 20 log K à resposta do RC sem alterar o início da atenuação, o corte nem a taxa. Em alta frequência ele limita a banda: 1,38 MHz com K = 3 e 117 kHz com K = 30.
- No passa-baixa de 10 kHz, TL082 e LM324 têm o mesmo ganho e o mesmo corte; o LM324, de menor GBW, atrasa mais a fase e atenua mais acima do corte.
- Teoria e Proteus coincidem no ganho, no início da atenuação, no corte e na fase no corte, com diferença menor que 0,1 dB, 1 % e 2°.

## Anexo A - Tabela 8.1 do Pertence Jr.

Parâmetros $a$ e $b$ para filtros Butterworth até a oitava ordem (Pertence Jr., capítulo 8, seção 8.10). Cada linha é um estágio; "—" indica o estágio de primeira ordem. Em destaque, os valores usados no item 4.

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
