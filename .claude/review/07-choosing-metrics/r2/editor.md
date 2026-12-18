# 07-choosing-metrics: passe de forma, round 2 (quant-editor)

Arquivo editado: `book/07-choosing-metrics.qmd`. Nada renderizado. O `purl` do qmd parseia sem erro. `book/downloads/07-choosing-metrics.R` precisa ser regenerado (`make_downloads.R`), pois chunks e legendas mudaram.

## 1. Edições aplicadas

**Figuras**
- `fig-choosing-redundancy`: a legenda agora descreve cada painel. A: escala de cor, 17 colunas, 621 seleções, as quatro estratégias. B: PCA, setas = cargas, pontos = seleções coloridas por estratégia. C: 399 seleções numa banda estreita de coancestria, alelos retidos (de 12.000) contra N_e,par. Tudo lido da imagem em cache (`book/figs/metric_redundancy.png`) e do texto do capítulo.
- `fig-choosing-de-convergence`: a legenda agora diz o que são o painel A (uma curva em degraus por semente, 3 sementes por configuração) e o painel B (pontos = 3 sementes, ponto grande = média, tracejado = limites impostos). Lido da imagem em cache.

**Tabelas**
- `tbl-choosing-identity` (07-N1): o `names(worst)` vazava como primeira coluna sem rótulo (os nomes `max_...` apareciam no HTML publicado). Acrescentei `row.names = FALSE` à chamada `kable`. Mudança de forma, sem efeito sobre números.
- `tbl-choosing-accuracy`: o mesmo vazamento, com os números de linha embaralhados pelo `order()` (13, 9, 5...) como primeira coluna sem rótulo. Envolvi a última linha em `knitr::kable(..., row.names = FALSE)`. É a mesma forma de `tbl-choosing-de`. Os valores não mudam.
- `tbl-choosing-recommendation`: acrescentei `#| tbl-colwidths: [12, 34, 17, 37]`. As colunas "Role" e "Where it runs" estavam sendo comprimidas pelas células longas de Metric e Cost no Typst.
- Legenda de `tbl-choosing-identity`: "a sum of about 50 count ratios" virou "a ratio of two sums of line-use counts with a value of about 50", porque N_e,par é uma razão de somas e não uma soma de razões (nota do it1-audit, 07-N1).

**Equações**
- Removi `\;` em torno de `=` em `@eq-collapse-f` e `@eq-collapse-theta` (espaço duplo no Typst, pois as relações já recebem espaçamento). Não há `\!` no capítulo. Os `\,` restantes são finos e legítimos.

**Callouts**: nenhuma mudança. Os três callouts (warning, note, warning) têm título e tipo coerentes com a função.

**Texto, siglas e citações**
- Bug de lista-exemplo: no item 1 de "Inside the optimiser", a linha de continuação começava com `(@eq-catalogue-alpha)`. Dentro de um item de lista o Pandoc lê isso como marcador de lista de exemplos. Reflui a linha. Três outras linhas começam com `(@...)` (106, 736, 1278), mas estão em parágrafos de nível superior, fora de lista, e não disparam o bug. Não mexi.
- Grupos "(@chave; @sec)" renderizariam com parênteses aninhados. Os três casos viraram narrativa com "after": `(@eq-catalogue-theta, after @caballero2002)`, `(@sec-ns, after @lindgren1997)`, `(@sec-catalogue, after @nei1973)`.
- Siglas na primeira ocorrência: A-NE/E-NE (expansões conforme `06-metric-catalogue.qmd`:401), BLUP em "genomic best linear unbiased prediction (GBLUP)", CV1/CV2 ("cross-validation scheme", com `@tbl-genpred-cv`), SIMD no callout.
- "the benchmark below" virou "the benchmark of @sec-choosing-cost". "drop-in code below" virou `@sec-choosing-dropin`. Para isso o cabeçalho `## Drop-in code` ganhou o rótulo `{#sec-choosing-dropin}`.

## 2. Achados passados ao quant-writer (não aplicados)

- **07-E1** `07:~1011` (`tbl-choosing-kinds`): os nomes de linha (r_real, alpha, max_line, realised) são legítimos, mas aparecem como primeira coluna sem cabeçalho. Para rotulá-la é preciso mudar o código do chunk (`as.data.frame` + coluna `quantity`). Isso é de quant-Rwrite/writer, fora do meu escopo.
- **07-E2** `tbl-redundancy-residual` e `fig-ne-par-at-fixed-theta` não seguem o prefixo `-choosing-`. Renomear exige trocar as referências em `02-subdivided.qmd` e `06-metric-catalogue.qmd` (outros capítulos, não toquei). Para a figura, renomear também órfã o PNG. Decidir se vale a pena.
- **07-E3** Texto: "us" para microssegundos (prosa e cabeçalhos `us per evaluation`) no lugar de "µs". É convenção do livro inteiro; trocar só aqui criaria inconsistência. Decisão de livro.
- **07-E4** "Finding 1" a "Finding 5" são citados em texto simples, em dezenas de lugares, sem `@sec-`. Há rótulos (`sec-collapse`, `sec-choosing-cost`, `sec-choosing-redundancy`, `sec-choosing-search`, `sec-choosing-error`). Troca em massa que o writer deve decidir. `sec-choosing-error` não é citado dentro do capítulo, só por outros.
- **07-E5** Figuras em cache: no painel A de `metric_redundancy.png` (matriz 17x17 com números) e no painel B (rótulos de setas sobrepostos), o texto fica pequeno na largura de 6,5 in do Typst. Não dá para regenerar aqui. Além disso, o título do painel B diz "allelic richness the one real second axis", o que a legenda já contradiz. Os títulos internos de `de_convergence.png` também. Só uma figura nova resolve.
- **07-E6** O cabeçalho `### What the GD/ANE contrast of @sec-catalogue means...` leva uma referência cruzada no título e usa "ANE" sem hífen (o capítulo usa "A-NE"). Reescrever o título (sem `@`, com "A-NE") muda o texto do título e o âncora `sec-choosing-ane` continua valendo, mas é decisão de redação.
- **07-E7** `tbl-choosing-accuracy` tem 9 colunas. No Typst a 8,8 pt deve caber, mas só uma renderização confirma. Se quebrar, dividir a tabela é decisão do writer.

## 3. Arquivos órfãos
Nenhum. Não renomeei rótulos de chunk de figura; os novos rótulos (`sec-choosing-dropin`) são só de seção. Pendente: regenerar `book/downloads/07-choosing-metrics.R` e rerrodar o render, porque `_freeze/07-choosing-metrics/` e `docs/` estão defasados em relação às legendas e tabelas editadas.
