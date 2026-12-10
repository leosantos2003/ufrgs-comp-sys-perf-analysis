# Slides da apresentação da Etapa 3 — 2026-12-10

## Contexto do projeto neste estado

A pergunta de pesquisa é como `N` e `L` afetam o custo computacional do AG sequencial OneMax. A implementação, o DOE, as campanhas, o validador e a análise estatística da Etapa 3 já existiam. Este estado cria uma apresentação curta com recap, metodologia, resultados, discussão, dificuldades e melhorias, sem alterar dados ou controles experimentais.

## Significados

`N` é a população, `L` o comprimento do cromossomo, `G` o número de gerações e `B` o lote congelado por tratamento. `T_g` é o tempo por geração e `Q` é a vazão de genes por segundo. IC é intervalo de confiança. `baseline`, `phases` e `perf` são modos de medição distintos.

## Como testar ou reproduzir este estado

Na raiz do repositório:

```sh
make slides
pdftotext -layout slides/slides-etapa-3.pdf -
git diff --check
```

Espera-se um PDF Beamer da Etapa 3 com cerca de dez minutos de apresentação. A conversão precisa encontrar todas as figuras SVG usadas pelo LaTeX e o texto deve estar legível na extração por `pdftotext`.

## Mudanças e decisões

Foi substituído o rascunho da Etapa 3 por uma apresentação com título, recap da pergunta e do desenho, metodologia de dados e estatística, resultados principais, discussão dos limites, dificuldades e melhorias. Os achados usam os dados validados da análise R: 90 baseline, 45 phases e 90 perf. O alvo `make slides` e o README passaram a apontar para `slides-etapa-3.tex`.

## Evidência e impacto

As afirmações foram alinhadas às campanhas e à síntese do caderno: crescimento de `T_g`, cerca de 85% a 96% da composição em mutação, razões adjacentes próximas de quatro ao variar `N`, menor crescimento em parte da grade ao variar `L`, 12 contrastes acima de razão 1 e limites de causalidade e independência temporal. Não foram alteradas figuras, dados, configuração ou resultados.

Na validação desta sessão, `make slides` falhou antes da compilação porque `pdflatex` não está disponível no ambiente. O resultado visual e a extração por `pdftotext` permanecem pendentes; `git diff --check` foi executado separadamente.

## Limitações e próximo passo

O conteúdo precisa ser ensaiado para confirmar a duração de dez minutos e revisado pelo grupo antes da apresentação. A versão final pode exigir ajuste visual das figuras ou do volume de texto após a compilação. Nenhuma inferência da apresentação substitui os limites registrados no caderno Etapa 3.
