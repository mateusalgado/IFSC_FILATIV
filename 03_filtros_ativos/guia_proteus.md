# Projetos do Proteus

Arquivos em `proteus/`, com os valores da seção 3 do relatório.

**Configuração comum**

- Amplificadores: símbolo LM741 com modelo SPICE `TL082` (biblioteca TEX301) ou `LM324/NS` (NATOA), em Edit Component.
- Entrada: gerador senoidal `VIN`, 1 V, referência do gráfico. Alimentação ±15 V.
- Gráfico FREQUENCY: 1 Hz a 200 MHz, 100 pontos/década, três traços de ganho (eixo esquerdo) e três de fase (eixo direito). Simular: barra de espaço com o cursor sobre o gráfico.
- Dados: botão direito no título do gráfico > Export Graph Data, em `dados/`.
- Imagens: File > Export Graphics > Export Bitmap, 256 cores. Esquemático: Current Sheet, 200 DPI. Gráfico: reduzido à metade na folha, Current Sheet a 600 DPI e recortado (a fonte do Proteus não escala com o gráfico).

## `itens_1_2_passa_alta.pdsprj` → `dados/PASSA_ALTA.DAT`

| Componente | Função | Valor |
|---|---|---:|
| C1 | C | 47 nF |
| R5 | $R_1$ | 15 kΩ |
| R2 / R1 | U1 (K = 3): $R_2$ / $R_3$ | 22 kΩ / 44 kΩ |
| R4 / R3 | U2 (K = 30): $R_2$ / $R_3$ | 15 kΩ / 435 kΩ |

Colunas: `U1(OP)`, `U2(OP)`, `RC` e as fases na mesma ordem.

## `item_3_passa_baixa.pdsprj` → `dados/PASSA_BAIXA.DAT`

| Componente | Função | Valor |
|---|---|---:|
| R5 | $R_1$ | 16 kΩ |
| C2 | C | 1 nF |
| R2 / R1 | U1 (TL082): $R_2$ / $R_3$ | 18 kΩ / 162 kΩ |
| R4 / R3 | U2 (LM324): $R_2$ / $R_3$ | 18 kΩ / 162 kΩ |

Colunas: `U1(OP)` (TL082), `U2(OP)` (LM324), `RC` e as fases.

## `item_4_quinta_ordem.pdsprj` → `dados/QUINTA_ORDEM.DAT`

Sinal: `VIN` → R9 → U2 (estágio 1) → R11 → U3 (estágio 2) → R7 → U1 (estágio 3). Saída do filtro em U1.

| Estágio | Componentes no Proteus (nome no relatório) | Valores |
|---|---|---|
| 1, a = 1,618 (U2) | R9 (R11), R8 (R12), C2 (C11), C3 (C12), R4 (R13), R3 (R14) | 9,1 k; 27 k; 10 n; 10 n; 68 k; 78,6 k |
| 2, a = 0,618 (U3) | R11 (R21), R10 (R22), C4 (C21), C5 (C22), R6 (R23), R5 (R24) | 20 k; 13 k; 10 n; 10 n; 62 k; 71,6 k |
| 3, 1ª ordem (U1) | R7 (R31), C1 (C31), R2 (R32), R1 (R33) | 16 k; 10 n; 30 k; 34,6 k |

Colunas: `U1(OP)` (saída), `U2(OP)` (estágio 1), `U3(OP)` (estágio 2) e as fases. O mapa em `scripts/colunas_dat.ps1` já considera essa ordem.

## Gráficos

A partir de `03_filtros_ativos`:

```
powershell -ExecutionPolicy Bypass -File scripts/gerar_graficos.ps1
```

Gera os gráficos teóricos e de comparação em `imgs/geradas/` e imprime as tabelas de teoria e Proteus.
