# Projetos do Proteus

Os três arquivos em `proteus/` já estão com o projeto pelo capítulo 8 do Pertence (seção 2 do relatório), simulados e com os dados exportados em `dados/`. As tabelas abaixo registram o que foi alterado em relação à versão anterior do projeto, para conferir ou refazer.

Em todos:

- **Amplificadores:** símbolo LM741 com o modelo SPICE trocado em Edit Component (campos Part Value, SPICE Model e SPICE Library). Isso já está certo e não muda.
- **Entrada:** gerador senoidal `VIN`, 1 V de amplitude. É a referência do gráfico.
- **Alimentação:** +15 V e -15 V.
- **Gráfico:** FREQUENCY, Start `1`, Stop `200M`, 100 pontos por década, três traços de ganho no eixo esquerdo e os mesmos três de fase no direito.
- **Simular:** com o mouse sobre o gráfico, barra de espaço.
- **Exportar os dados:** botão direito na barra de título do gráfico, **Export Graph Data**, salvando em `dados/` com o nome indicado.
- **Exportar imagens:** **File > Export Graphics > Export Bitmap**, 256 cores, Output To File. Escopo Current Sheet a 200 DPI para o esquemático e Current Graph a 300 DPI para o gráfico.

Para alterar um valor: duplo clique no componente, campo Resistance ou Capacitance.

## 1. `itens_1_2_passa_alta.pdsprj` → `dados/PASSA_ALTA.DAT`

Só troca de valores. O desenho não muda.

| Componente | Função (símbolo do livro) | Valor anterior | Valor atual |
|---|---|---:|---:|
| C1 | capacitor do filtro (C) | 100 nF | 47 nF |
| R5 | resistor do filtro ($R_1$) | 6,8 kΩ | 15 kΩ |
| R2 | U1, entrada - ao terra ($R_2$) | 10 kΩ | 22 kΩ |
| R1 | U1, realimentação ($R_3$) | 20 kΩ | 44 kΩ |
| R4 | U2, entrada - ao terra ($R_2$) | 1 kΩ | 15 kΩ |
| R3 | U2, realimentação ($R_3$) | 29 kΩ | 435 kΩ |

U1 é o item 1 (ganho 3) e U2 é o item 2 (ganho 30). Colunas exportadas: `U1(OP)`, `U2(OP)`, `RC`, depois as três fases na mesma ordem.

## 2. `item_3_passa_baixa.pdsprj` → `dados/PASSA_BAIXA.DAT`

Só troca de valores.

| Componente | Função (símbolo do livro) | Valor anterior | Valor atual |
|---|---|---:|---:|
| R5 | resistor do filtro ($R_1$) | 1,6 kΩ | 16 kΩ |
| C2 | capacitor do filtro (C) | 10 nF | 1 nF |
| R2 | U1 (TL082), entrada - ao terra ($R_2$) | 1 kΩ | 18 kΩ |
| R1 | U1 (TL082), realimentação ($R_3$) | 9 kΩ | 162 kΩ |
| R4 | U2 (LM324), entrada - ao terra ($R_2$) | 1 kΩ | 18 kΩ |
| R3 | U2 (LM324), realimentação ($R_3$) | 9 kΩ | 162 kΩ |

Colunas exportadas: `U1(OP)` (TL082), `U2(OP)` (LM324), `RC`, depois as três fases.

## 3. `item_4_quinta_ordem.pdsprj` → `dados/QUINTA_ORDEM.DAT`

Aqui mudou também a ligação: o estágio de primeira ordem (U1), que era o primeiro, passou a ser o último. O desenho foi mantido e só a ordem do sinal mudou:

1. Apagar o fio do gerador `VIN` até R7 e o fio da saída de U1 até R9.
2. Ligar `VIN` em R9 (entrada do estágio de U2).
3. Ligar a saída de U3 em R7 (entrada do estágio de U1).
4. A saída do filtro passa a ser a saída de U1.

O sinal então percorre U2 → U3 → U1. Valores:

| Componente | Estágio e símbolo do relatório | Valor anterior | Valor atual |
|---|---|---:|---:|
| R9 | estágio 1, R11 | 16 kΩ | 9,1 kΩ |
| R8 | estágio 1, R12 | 16 kΩ | 27 kΩ |
| C2 | estágio 1, C11 (ao terra) | 10 nF | 10 nF |
| C3 | estágio 1, C12 (realimentação) | 10 nF | 10 nF |
| R4 | estágio 1, R13 | 10 kΩ | 68 kΩ |
| R3 | estágio 1, R14 | 3,9 kΩ | 78,6 kΩ |
| R11 | estágio 2, R21 | 16 kΩ | 20 kΩ |
| R10 | estágio 2, R22 | 16 kΩ | 13 kΩ |
| C4 | estágio 2, C21 (ao terra) | 10 nF | 10 nF |
| C5 | estágio 2, C22 (realimentação) | 10 nF | 10 nF |
| R6 | estágio 2, R23 | 10 kΩ | 62 kΩ |
| R5 | estágio 2, R24 | 13,8 kΩ | 71,6 kΩ |
| R7 | estágio 3, R31 | 16 kΩ | 16 kΩ |
| C1 | estágio 3, C31 | 10 nF | 10 nF |
| R2 | estágio 3, R32 | 10 kΩ | 30 kΩ |
| R1 | estágio 3, R33 | 20 kΩ | 34,6 kΩ |

Com essa ligação, as pontas ficam: `U2(OP)` = saída do estágio 1, `U3(OP)` = saída do estágio 2 e `U1(OP)` = saída do filtro. A ordem das colunas no arquivo exportado continua `U1(OP)`, `U2(OP)`, `U3(OP)`, então o mapa em `scripts/colunas_dat.ps1` precisa apontar e1 para a coluna 2, e2 para a 3 e e3 para a 1 (e as fases para 5, 6 e 4).

Se preferir, os componentes podem ser renomeados no campo Part Reference para os nomes do relatório (R11, R12, ...).

## Depois de exportar

1. Conferir em `scripts/colunas_dat.ps1` se a ordem das colunas bate com o cabeçalho de cada `.DAT`.
2. Rodar, a partir da pasta `03_filtros_ativos`:

```
powershell -ExecutionPolicy Bypass -File scripts/gerar_graficos.ps1
```

O script lê os três `.DAT`, imprime a tabela "Proteus" com ganho, corte, fase e taxa de atenuação de cada curva e gera os gráficos `bode_sim_x_teoria_*.svg` em `imgs/geradas/`.
