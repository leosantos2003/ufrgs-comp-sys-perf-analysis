# Relatório ACM da Etapa 3 — 2026-12-06

## Contexto do projeto neste estado

A pesquisa pergunta como população `N` e comprimento `L` afetam o custo de um AG sequencial OneMax. O escopo é desempenho na plataforma medida. Já existiam campanhas preservadas, validação, caderno R com contrastes e modelos, e revisão humana do estado estatístico. Este estado prepara o item 4 do plano: fonte e PDF do artigo; não muda AG, controles, DOE ou medições.

## Significados

`T_g` é tempo por geração, `Q` é vazão de genes por segundo, e `B` agrega execuções com a mesma semente, sem criar réplicas. `baseline` mede tempo; `phases` instrumenta fases; `perf` coleta grupos de contadores separados. IC é intervalo de confiança; os ICs dos contrastes são individuais. ACM `acmsmall` é o formato solicitado; `nonacm` indica trabalho sem publicação ACM.

## Como testar ou reproduzir este estado

Com R 4.3.3, pacotes de `renv.lock`, Quarto 1.10.18, Python 3, LaTeX com `latex`, `pdflatex`, pacote de idioma `brazil`, fontes Latin Modern e Cairo no R:

```sh
XDG_CACHE_HOME=/tmp/etapa3-cache XDG_CONFIG_HOME=/tmp/etapa3-config XDG_DATA_HOME=/tmp/etapa3-data make report-etapa3
make test
git diff --check
```

O primeiro alvo valida as campanhas, compara a análise R com a Etapa 2, renderiza `results/etapa3.html` e recompila `report/relatorio-etapa3.pdf`; os arquivos da classe são gerados temporariamente. Esperam-se 90 baseline, 45 phases e 90 perf válidos, 288 comparações concordantes e um PDF de 13 páginas. Compilação e testes não verificam hipóteses estatísticas nem substituem revisão humana. Em mudanças futuras dos dados, conferir também os números e afirmações escritos no artigo. A restauração em ambiente limpo continua pendente.

## Mudanças e decisões

`report/relatorio.tex` apresenta contexto, objeto, ambiente, método, validação, resultados, modelos, limites, recomendações e declaração de IA. `scripts/report_figures.R` gera dez figuras vetoriais de tempo, vazão, custo nominal, interação, contrastes, fases, diferença entre campanhas, contadores e diagnósticos, incluindo Q-Q dos dois modelos a partir das observações validadas e verifica cobertura e pareamento; `scripts/build_report.py` gera a tabela dos sumários, compila em diretório temporário e publica o PDF. O alvo `make report-etapa3` depende da análise R completa. Após observação do usuário de que a linguagem dificultava compreender a contribuição de cada fator, o texto foi reescrito com definições e exemplos numéricos. Em seguida, por solicitação do usuário, o relatório foi reorganizado conforme a narrativa acordada: pergunta, preparação e campanha, perguntas respondidas pelas figuras, modelos, diagnósticos, conclusões e recomendações. Os Q-Q dos modelos foram incluídos para sustentar a discussão dos desvios; os demais diagnósticos permanecem no caderno. O artigo inclui ICs t individuais e referência proporcional 4, distingue campanhas e não atribui ganho medido à otimização. As referências bibliográficas foram conferidas nas páginas da MIT Press e do autor Raj Jain.

A pedido do usuário, o artigo e `analysis/etapa3.qmd` passaram a responder explicitamente às quatro perguntas: estabilidade do custo por unidade nominal `N × L`, mudança de regime, relação com hardware e fase dominante. Para `N=512`, as medianas de custo são 6,98, 6,45 e 6,31 ns por gene nominal; a queda de 9,7% entre os extremos é descritiva. Razões pareadas para o custo e ICs individuais foram incluídos: para N=512, 0,919 [0,907; 0,931] entre L=64 e 256 e 0,985 [0,966; 1,004] entre L=256 e 1024. São ICs individuais, sem comparação direta das duas reduções. A grade não permite localizar ou descartar uma transição entre níveis; as campanhas e regiões medidas diferem, portanto não identificam causa de hardware. A recomendação de investigar mutação continua sem ganho medido.

A seção de modelos recebeu tabelas geradas com AIC, R² ajustado, graus de liberdade, elasticidades condicionais e razões de razões com ICs. A figura de médias é identificada como dados observados, sem afirmar que mostra ajustes. O ambiente agora inclui memória e caches agregadas, política de frequência registrada e irmão SMT, distinguindo captura de controle. O escopo de `perf` é o processo em espaço de usuário, inclusive trabalho fora da região cronometrada. O estudo de Chicano et al. contextualiza OneMax e o de Mytkowicz et al. aborda vieses de medição, sem transferir suas conclusões quantitativas para esta implementação.

`report/environment-evidence.sha256` identifica 27 arquivos de ambiente usados para as descrições históricas; o build rejeita mudanças. O script R gera macros dos resultados, custo normalizado, tabelas e figuras a partir das medições validadas, compara medianas com o sumário da Etapa 2 e verifica as condições qualitativas citadas. Os números de controles e ambiente continuam sujeitos aos controles e às evidências congeladas; outros aspectos da narrativa e a inferência exigem revisão humana. Testes em cópias temporárias alteraram uma mediana derivada e uma evidência de ambiente: ambas as divergências foram rejeitadas. Em outra cópia, dobramos tempos baseline e atualizamos o resumo correspondente; as macros de tempo e custo foram recalculadas como esperado. Nenhum dado do projeto foi modificado.

O endereço ACM indicado retornou HTTP 403; preservamos fontes da revisão de 30/05/2025 do repositório do mantenedor, que identifica `acmart` 2.14, e o exemplo `sample-acmsmall.tex` gerado da mesma revisão. Procedência, hashes, licença e limite da equivalência com o pacote de produção estão em `report/vendor/acmart-2.14/PROVENIENCIA.md`. O artigo usa `acmsmall,nonacm` por ser trabalho de disciplina.

## Evidência e impacto

`make test` passou: todos os testes do AG. Os testes negativos em cópias temporárias detectaram divergência numérica e alteração de evidência; `python3 -m py_compile scripts/build_report.py` e `sha256sum -c report/environment-evidence.sha256` passaram. `make report-etapa3` com caches XDG em `/tmp` concluiu a validação, a comparação com a Etapa 2, a análise R e a compilação. O Quarto exibiu aviso de barramento do sistema, sem interromper. `pdfinfo` identifica `acmart` 2.14 e 13 páginas; o texto e imagens rasterizadas de todas as páginas foram inspecionados, inclusive as dez figuras e referências. O PDF e as figuras são gerados por código, sem editar dados ou gráficos derivados manualmente. A verificação de whitespace está registrada na conclusão deste estado.

## Limitações e próximo passo

O pacote da ACM não pôde ser comparado byte a byte com a fonte do mantenedor. O grupo deve conferir o template com o pacote especificado quando disponível e revisar contexto, números, figuras, referências, pressupostos, recomendações, declaração de IA e autoria antes de aceitar o artigo. A resposta sobre regime é exploratória e não houve teste formal de ponto de mudança; relações causais de hardware requerem desenho apropriado e novas medições. Essa revisão não foi realizada neste estado. A auditoria em extração limpa pertence ao item 6; slides e ensaio são o item 5.
