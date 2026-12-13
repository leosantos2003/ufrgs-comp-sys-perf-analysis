# Slides de conclusão da Etapa 3 — 2026-12-13

## Contexto do projeto neste estado

A pergunta de pesquisa continua sendo como `N` e `L` afetam o custo computacional do AG sequencial OneMax. A apresentação da Etapa 3 já tinha recap, metodologia e resultados; neste estado foram preenchidos os dois slides finais solicitados: um com o modelo de regressão linear em R e outro com os principais aspectos da disciplina.

## Significados

`N` é o tamanho da população, `L` o comprimento do cromossomo e `Tg` o tempo por geração. No modelo log-log, uma elasticidade próxima de 1 indica crescimento aproximadamente proporcional. `R² ajustado` resume o ajuste condicionado aos dados observados e não substitui os diagnósticos dos resíduos.

## Como testar ou reproduzir este estado

Na raiz do repositório:

```sh
make analyse-etapa3
make slides
pdftotext -layout slides/slides-etapa-3.pdf -
git diff --check
```

O comando principal gera `figures/regressao-linear.svg` pelo ajuste R de `Tg` em `N` e `L`; espera-se `R² ajustado` próximo de 1 e elasticidades próximas de 1 para `N` e 0,96 para `L`. `make slides` deve compilar o Beamer e `pdftotext` deve mostrar os dois novos títulos finais. A compilação depende de TeX, Inkscape e pacotes SVG/Português instalados.

## Mudanças e decisões

Foi criada `figures/regressao-linear.svg` com R a partir das 90 observações baseline. O ajuste aditivo log-log usa `log10(Tg) ~ log10(N) + log10(L)`. Os dois últimos frames da apresentação mostram, respectivamente, a curva ajustada com elasticidades e uma síntese dos aspectos metodológicos da disciplina.

## Evidência e impacto

O ajuste aditivo produzido neste estado apresentou `R² ajustado` próximo de 1, elasticidade de `N` próxima de 1,002 e elasticidade de `L` próxima de 0,965. Os limites estatísticos, a campanha única e a dependência temporal registrada no caderno permanecem no slide. Nenhum dado bruto, configuração, desenho ou campanha foi alterado.

Validação executada nesta sessão: o gráfico foi criado em R via base R como `figures/regressao-linear.svg`; `git diff --check` passou; `make slides` compilou o Beamer e produziu `slides/slides-etapa-3.pdf` com 12 páginas. A extração por `pdftotext` confirmou os títulos dos dois slides finais e mostrou o texto na página 11 e na página 12.

## Limitações e próximo passo

O gráfico não demonstra causalidade nem deve ser usado para extrapolação além da grade 3 x 3. O ajuste muito próximo de 1 não resolve possíveis resíduos, influência ou deriva temporal. Revisar visualmente os dois slides finais após a compilação local e ensaiar o tempo da apresentação.
