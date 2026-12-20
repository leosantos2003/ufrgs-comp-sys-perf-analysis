# Uso de IA no projeto

Este arquivo explica, de forma simples e factual, como a IA foi usada. IA ajuda a planejar, escrever e revisar, mas o grupo continua responsável por entender, testar e aceitar cada resultado.

## Registro do agente — 2026-12-10: slides da Etapa 3

| Campo | Registro |
|---|---|
| Ferramenta | GitHub Copilot usando Copilot SDK no VS Code. |
| Como foi usada | Organização da apresentação em recap, metodologia, resultados, discussão, dificuldades e melhorias, com duração-alvo de dez minutos. |
| Dados fornecidos | README, configuração do experimento, plano da Etapa 2, caderno da Etapa 3, relatório processado, figuras existentes e documentos do laboratório. |
| O que ajudou a produzir | `slides/slides-etapa-3.tex`, atualização de `scripts/build_slides.sh`, referência ao alvo no README, índice e registro em `docs/labbook/`. |
| Como a saída foi avaliada | Conferir fatos contra o caderno Etapa 3, manter os limites estatísticos, compilar o Beamer e extrair o texto do PDF. A aceitação final depende de ensaio e revisão humana da apresentação. |
| Verificação automática | `make slides` foi tentado, mas bloqueado pela ausência de `pdflatex`; `git diff --check` foi executado separadamente. A leitura de `pdftotext` permanece pendente. |

## Revisão humana do registro de 2026-12-10

| Campo | Registro |
|---|---|
| Pessoas que revisaram | Felipe |
| O que foi revisado | Roteiro, figuras, texto estatístico, duração e melhorias. |
| Como foi conferido | Inspeção dos slides para etapa 3 |
| Comandos e resultado | não se aplica |
| Decisão | Corrigido |

## Como registrar um uso de IA

Para cada uso relevante, informe: qual ferramenta foi usada, como ela foi usada, quais dados recebeu, o que ela produziu, como o grupo escolheu aceitar, editar ou rejeitar a saída e como uma pessoa verificou o resultado. Escreva apenas fatos; não atribua à IA uma decisão que foi do grupo.

## Registro inicial — plano e estrutura

| Campo | Registro |
|---|---|
| Ferramenta | Codex, assistente de programação. |
| Como foi usada | Conversa iterativa, a pedido do grupo. O grupo decide o que será aproveitado. |
| Dados fornecidos | Enunciado, slides da Etapa 1 e materiais da disciplina disponíveis no diretório. |
| O que ajudou a produzir | Plano de implementação, README, `config/experiment.yaml` e modelos em `docs/`. |
| Como a saída foi avaliada | O grupo deve comparar as sugestões com o enunciado e com as decisões do trabalho antes de usá-las. |
| Verificação humana | Use o modelo ao final deste arquivo para registrar quem revisou, o que foi revisado e a decisão. |

## Revisão humana do registro inicial — pendente

| Campo | Registro |
|---|---|
| Pessoas que revisaram | Pendente. |
| O que foi revisado | Plano e estrutura inicial. |
| Como foi conferido | Pendente. |
| Comandos e resultado | Não se aplica enquanto a revisão não for realizada. |
| Decisão | Pendente. |
| Pendências ou limitações | Registrar a revisão antes de considerar este uso aceito. |

## Registro do agente — 2026-11-03: validação e documentação

| Campo | Registro |
|---|---|
| Ferramenta | Codex, assistente de programação. |
| Como foi usada | O grupo pediu alterações passo a passo; o agente propôs e aplicou mudanças, e os resultados foram verificados com comandos locais. |
| Dados fornecidos | Código-fonte, plano de implementação, README, enunciado e documentos do repositório. |
| O que ajudou a produzir | Referência simples e testes adicionais; mudanças em `src/ga.hpp`, `src/ga.cpp`, `src/tests.cpp`, `scripts/build.sh`, `README.md`, `AGENTS.md` e `docs/`. |
| Como a saída foi avaliada | Foram aceitas apenas mudanças que compilaram, passaram em `make test`, não apresentaram erro em `git diff --check` e foram revisadas pelo grupo. Uma referência com desempate incorreto foi corrigida antes de ser aceita. |
| Verificação automática | `make test`, `make run`, comparação de checksum entre `baseline` e `phases` e `git diff --check`. |
| Verificação humana | O solicitante informou que a revisão está de acordo. Registre os detalhes no modelo abaixo antes do commit. |

## Revisão humana do registro de 2026-11-03

**Data da revisão:** 2026-11-04

| Campo | Registro |
|---|---|
| Pessoas que revisaram | Leonardo |
| O que foi revisado | Implementação do AG |
| Como foi conferido | Leitura dos códigos e execução dos testes |
| Comandos e resultado | `make test` — passou, `./build/ag_bench --population 32 --length 16 --generations 10   --seed 20261022 --crossover 0.90 --mutation 0.01 --mode baseline` — 32,16,10,20261022,0.90000000000000002,0.01,baseline,171575,0,0,0,0,0,16,2855997894351129235, `./build/ag_bench --population 32 --length 16 --generations 10   --seed 20261022 --crossover 0.90 --mutation 0.01 --mode phases` — 32,16,10,20261022,0.90000000000000002,0.01,phases,193523,6904,30353,38655,113657,513,16,2855997894351129235 |
| Decisão | aceito |
| Pendências ou limitações | nenhuma |

## Registro do agente — 2026-11-04: inventário de ambiente e pré-condições

| Campo | Registro |
|---|---|
| Ferramenta | Codex, assistente de programação. |
| Como foi usada | O grupo solicitou a implementação do item 3 do roteiro; o agente inspecionou o repositório e o ambiente local, propôs o script de captura, aplicou as alterações e executou as verificações locais. |
| Dados fornecidos | Plano de implementação, configuração da campanha, código C++, documentação e saídas locais de `lscpu`, `taskset`, `perf` e sysfs. |
| O que ajudou a produzir | `scripts/capture_environment.sh`, alvo `make environment`, registro de `core_id` no CSV do executável, inventários em `data/metadata/`, resumo em `docs/environment.md`, documentação associada e a organização sequencial deste registro de uso de IA. Após a configuração persistente feita pelo proprietário, também ajudou a resolver os aliases da PMU para `cpu_core/*` e a detectar multiplexação. |
| Como a saída foi avaliada | A seleção do CPU 0 foi baseada na topologia SMT observada e mantida explícita na configuração. A indisponibilidade inicial de `perf` foi preservada como limitação; depois de o proprietário configurar `perf_event_paranoid=0`, o agente confirmou a coleta e rejeitou os contadores do pré-teste por multiplexação, sem atribuir causalidade ao `nmi_watchdog` nem modificá-lo. |
| Verificação automática | `bash -n scripts/capture_environment.sh`, `make test`, `make run`, `make environment` e `git diff --check`. A primeira tentativa de alteração foi recusada por `sudo` ao exigir senha; posteriormente, o proprietário configurou a regra persistente e o agente confirmou `perf_event_paranoid=0`, afinidade válida e multiplexação no pré-teste. |
| Verificação humana | Aceita pelo proprietário na seção de revisão humana abaixo. A afinidade e a regra persistente de `perf` foram verificadas; a inferência de P-core, a alimentação AC e a multiplexação seguem registradas como limites para campanhas futuras. |

## Revisão humana do registro de 2026-11-04

| Campo | Registro |
|---|---|
| Pessoas que revisaram | Proprietário da máquina (nome não registrado). |
| O que foi revisado | Inventário de ambiente, afinidade de CPU, limitação de `perf` e documentação associada. |
| Como foi conferido | Ler .sh e arquivos gerados, rodar comandos, ler environment.md, liberar permissão do perf |
| Comandos e resultado | `make test` e `make run` — passaram, `make environment` — taskset=passed, `sudo tee /etc/sysctl.d/99-ag-perf.conf >/dev/null <<'EOF'` -> `kernel.perf_event_paranoid = 0` -> `EOF` -> `sudo sysctl -p /etc/sysctl.d/99-ag-perf.conf` -> `cat /proc/sys/kernel/perf_event_paranoid` |
| Decisão | aceito |
| Pendências ou limitações | A decisão de acesso ao `perf` foi concluída: `/etc/sysctl.d/99-ag-perf.conf` mantém `kernel.perf_event_paranoid = 0`. A inferência de P-core deve ser revalidada se plataforma, firmware ou kernel mudar. A campanha deve aguardar energia AC e não pode usar os contadores enquanto a cadeia atual estiver multiplexada. |

## Registro do agente — 2026-11-04: correção da associação de commit

| Campo | Registro |
|---|---|
| Ferramenta | Codex, assistente de programação. |
| Como foi usada | A pedido do grupo, o agente conferiu o histórico Git e registrou a associação omitida entre o estado de validação independente e seu commit. |
| Dados fornecidos | O arquivo `docs/labbook/2026-11-03-validacao-independente.md`, o protocolo do labbook e o histórico local do Git. |
| O que ajudou a produzir | Registro complementar `docs/labbook/2026-11-04-correcao-associacao-validacao.md` e link correspondente no índice do labbook. |
| Como a saída foi avaliada | A associação foi conferida com `git show --stat --oneline 7de2a3e`, que inclui o registro de 2026-11-03 no commit `test: fortalece validação independente do AG`. |
| Verificação automática | `git diff --check` e inspeção do commit `7de2a3e`. |
| Verificação humana | Pendente: o grupo deve confirmar que a correção documental descreve o commit pretendido. |

## Revisão humana do registro de 2026-11-04 — correção da associação

| Campo | Registro |
|---|---|
| Pessoas que revisaram | Pendente. |
| O que foi revisado | Associação entre a validação independente de 2026-11-03 e o commit `7de2a3e`. |
| Como foi conferido | Pendente. |
| Comandos e resultado | Pendente. |
| Decisão | Pendente. |
| Pendências ou limitações | Registrar a confirmação humana antes do próximo commit. |

## Registro do agente — 2026-11-04: DOE piloto

| Campo | Registro |
|---|---|
| Ferramenta | Codex, assistente de programação. |
| Como foi usada | O grupo solicitou a implementação do item 4 do roteiro. O agente leu a configuração e o plano, implementou o gerador determinístico e seus alvos de validação, materializou o CSV e executou verificações locais. |
| Dados fornecidos | `plano-implementacao-etapa-2.md`, `config/experiment.yaml`, README, Makefile, documentos de ambiente e a estrutura existente do repositório. |
| O que ajudou a produzir | `scripts/generate_design.py`, `config/design.csv`, a seção `design.initial_design` da configuração, alvos `make design` e `make check-design`, documentação estável no README e registro deste estado no labbook. |
| Como a saída foi avaliada | O grupo deve conferir que os níveis, réplicas, `B=1`, CPU alvo e a intenção de `perf` representam o piloto desejado. O CSV foi aceito pelo verificador determinístico somente quando coincidiu exatamente com os valores derivados da configuração. |
| Verificação automática | `make design`, `make check-design`, inspeção programática de contagens, tratamentos, sementes, ordens e identificadores, `make test` e `git diff --check`. |
| Verificação humana | Pendente: o grupo deve revisar o script, `config/design.csv`, os limites de `B` e `perf`, e registrar a decisão abaixo antes do commit. |

## Revisão humana do registro de 2026-11-04 — DOE piloto

| Campo | Registro |
|---|---|
| Pessoas que revisaram | Leonardo |
| O que foi revisado | Gerador de DOE, `config/design.csv`, metadados iniciais de desenho e documentação associada. |
| Como foi conferido | Ler config/experiment.yaml, scripts/generate_design.py, executar comandos, conferir config/design.csv |
| Comandos e resultado | `make check-design` — DOE válido: ... (320 execuções planejadas), `Todos os testes do AG passaram.` — Todos os testes do AG passaram., `git diff --check`, 'baseline': 160, 'phases': 80, 'perf': 80, Tratamentos: 16 |
| Decisão | aceito |
| Pendências ou limitações | `B=1` ainda, linhas `perf` não são contadores válidos enquanto houver multiplexação |

## Registro do agente — 2026-11-05: piloto e calibração de lote

| Campo | Registro |
|---|---|
| Ferramenta | Codex, assistente de programação. |
| Como foi usada | O grupo solicitou a implementação do item 5 do roteiro. O agente leu o plano, a configuração, o código e o protocolo documental; implementou a interface de lote, a automação do piloto e executou a coleta somente após confirmar AC e afinidade. |
| Dados fornecidos | `plano-implementacao-etapa-2.md`, `config/experiment.yaml`, código C++, Makefile, README, inventário de ambiente e registros anteriores do laboratório. |
| O que ajudou a produzir | `--batch` em `ag_bench`, testes do lote, `scripts/calibrate_batch.py`, configuração dos três pontos, alvos `make pilot` e `make check-pilot`, documentação e o registro de laboratório deste estado, incluindo a explicação acessível de tempo bruto, `B` e conversão para tempo por AG. |
| Como a saída foi avaliada | A implementação preserva `G` e os fatores `N` e `L`; o piloto propõe `B` por configuração a partir de saídas brutas e exige AC/afinidade. O primeiro extremo excedeu o protocolo e levou à redução prévia da grade; o piloto revisado ficou na faixa. |
| Verificação automática | `make test`, `make run`, smoke test direto com `--batch 3`, `make design`, `make check-design`, `make check-pilot`, `git diff --check`, dois inventários com AC e pilotos em três pontos. O primeiro piloto completo rejeitou a grade `4 × 4`; o segundo confirmou `G=100`, a grade `3 × 3` e os três pontos dentro da faixa. |
| Verificação humana | Pendente: o grupo deve revisar a semântica de lote, a redução da grade, os três pontos revisados e os diretórios brutos antes de aceitar a campanha principal. |

## Revisão humana do registro de 2026-11-05 — piloto e calibração de lote

| Campo | Registro |
|---|---|
| Pessoas que revisaram | Leonardo e Felipe |
| O que foi revisado | Interface `--batch`, `scripts/calibrate_batch.py`, três pontos, limites de duração e documentação associada. |
| Como foi conferido | Ler códigos gerados, ler explicações e rodar comandos, ler arquivos em `data/raw` (`manifest.txt`, `summary.csv`, `observations.csv`, `recommendation.md`) |
| Comandos e resultado | `make test` — todos os testes passam, `make run` — faz uma linha CSV, `./build/ag_bench --header --population 16 --length 16 --generations 5 \ --batch 3 --seed 20261105 --crossover 0.90 --mutation 0.01 --mode baseline` — linha CSV com batch == 3, `make check-design` — confirma DOE com 180 execuções planejadas, `make check-pilot`, `git diff --check` |
| Decisão | aceito |
| Pendências ou limitações | Calibrar B nas seis combinações que restam, gerar DOE definitivo, não usar perf enquanto houver multiplexação |

## Registro do agente — 2026-11-07: calibração completa e congelamento do DOE

| Campo | Registro |
|---|---|
| Ferramenta | Codex, assistente de programação. |
| Como foi usada | Após a revisão humana do piloto, o grupo pediu a calibração das seis combinações restantes, o congelamento explícito de `B=92` para `128 × 64`, a geração do DOE definitivo e a documentação das novas coletas. |
| Dados fornecidos | Configuração, código, resultados brutos dos pilotos de 2026-11-05 e 2026-11-07, e a decisão explícita do grupo de manter `B=92` no ponto pequeno. |
| O que ajudou a produzir | Opção `--remaining-grid` em `scripts/calibrate_batch.py`, alvos de Make, mapa `frozen_batches` na configuração, DOE de 180 linhas com lote por tratamento, calibração bruta das seis combinações, inventário de ambiente e este registro de laboratório. |
| Como a saída foi avaliada | O script exigiu AC e afinidade, preservou 25 observações e verificou o núcleo efetivo. O gerador recusaria mapa de lotes incompleto ou tratamento fora da grade; o valor 92 foi escolhido pelo grupo, não inferido pelo agente a partir da repetição mais recente. |
| Verificação automática | `python3 -m py_compile scripts/generate_design.py scripts/calibrate_batch.py`, `make test`, `make run`, smoke test com `--batch 3`, `make environment`, `make calibrate-remaining`, `make design`, `make check-design`, `make check-pilot` e `make check-calibrate-remaining`. |
| Verificação humana | Pendente: o grupo deve conferir os seis valores adicionais, o mapa congelado, o novo DOE e este registro antes de aceitar este estado para commit. |

## Revisão humana do registro de 2026-11-07 — calibração completa e DOE

| Campo | Registro |
|---|---|
| Pessoas que revisaram | Leonardo e Felipe |
| O que foi revisado | Calibração complementar, escolha de `B=92`, mapa `frozen_batches`, `config/design.csv` e documentação associada. |
| Como foi conferido | Ler configuração, scrpits, labbook e CSVs, executar comandos |
| Comandos e resultado | `make test`, `make check-design`, `make check-pilot`, `make check-calibrate-remaining`, `git diff --check`, tudo certo |
| Decisão | aceito |
| Pendências ou limitações | `perf` continua inválido por multiplexação, a campanha principal ainda não foi executada. |

## Registro do agente — 2026-11-07: campanha baseline completa

| Campo | Registro |
|---|---|
| Ferramenta | Codex, assistente de programação. |
| Como foi usada | O grupo pediu a implementação do item 6 do roteiro e, antes de commit, pediu uma revisão do labbook em linguagem mais acessível. O agente leu o plano, a configuração, o DOE e os registros anteriores; implementou o executor, executou a coleta somente após as pré-condições automatizadas, auditou os artefatos e revisou o registro pendente sem alterar os dados. |
| Dados fornecidos | `plano-implementacao-etapa-2.md`, `config/experiment.yaml`, `config/design.csv`, código C++, scripts de calibração e ambiente, README e documentação de laboratório existente. |
| O que ajudou a produzir | `scripts/run_experiments.py`, os alvos `make baseline` e `make check-baseline`, documentação de uso, inventário pré-campanha, 90 observações brutas `baseline` com seus artefatos por execução, o registro de dificuldades e o labbook deste estado, incluindo um resumo e explicações em linguagem mais acessível. |
| Como a saída foi avaliada | O executor só aceita o DOE derivado literalmente da configuração congelada, exige AC e afinidade, valida cada resultado e não repete falhas. A campanha concluída foi conferida contra o DOE: 90 identificadores e ordens únicos, nove tratamentos com dez sucessos cada, `core_id=0`, tempos/RSS positivos e fases zeradas. |
| Verificação automática | `python3 -m py_compile scripts/run_experiments.py scripts/generate_design.py scripts/calibrate_batch.py`, `make check-design`, `make check-baseline`, `make test`, `make baseline`, auditoria pós-coleta de `observations.csv`/arquivos de status e `git diff --check`. |
| Verificação humana | Pendente: o grupo deve revisar o executor, o novo inventário, `data/raw/baseline-2026-11-07T17_08_32-03_00/`, as limitações de ambiente e este registro antes de aceitar o estado. |

## Revisão humana do registro de 2026-11-07 — campanha baseline completa

| Campo | Registro |
|---|---|
| Pessoas que revisaram | Leonardo e Felipe |
| O que foi revisado | Executor `scripts/run_experiments.py`, alvos de Make, inventário pré-campanha, 90 observações `baseline` e documentação associada. |
| Como foi conferido | Ler `run_experiments.py`, `summary.csv`, `observations.csv` |
| Comandos e resultado | `make test`, `make check-design`, `make check-baseline` e `git diff --check` — passaram, e `summary.csv` confirmou 90 sucessos |
| Decisão | aceito |
| Pendências ou limitações | `phases` ainda não executado, perf continua com multiplexação |

## Registro do agente — 2026-11-08: campanhas `phases` e `perf`

| Campo | Registro |
|---|---|
| Ferramenta | Codex, assistente de programação. |
| Como foi usada | O grupo pediu a implementação do item 7 do roteiro e, depois, determinou que os contadores de hardware eram essenciais. O agente leu o plano, configuração, DOE, executor e registros prévios; generalizou o executor, atualizou os alvos/documentação, executou `phases`, preservou a primeira recusa de `perf`, testou alternativas de agrupamento e afinidade, e executou a nova campanha somente após validar os grupos sem multiplexação. |
| Dados fornecidos | Código e documentação do repositório, `config/experiment.yaml`, `config/design.csv`, a campanha baseline preservada e saídas locais de `taskset`, energia, `perf stat` e inventário. |
| O que ajudou a produzir | Modos `phases` e `perf` em `scripts/run_experiments.py`; alvos de Make; grupos `ipc_user` e `cache_user` na configuração; afinidade que envolve o próprio `perf`; documentação de uso; comparação pareada de overhead; a campanha bruta `phases-2026-11-08T00_39_18-03_00`; a tentativa `perf-2026-11-08T00_40_14-03_00`; a campanha válida `perf-2026-11-08T01_45_16-03_00`; inventários associados; e o registro de laboratório/dificuldade revisado em linguagem acessível, com a analogia dos mostradores da CPU e a separação entre duas "fotos" de uma execução. |
| Como a saída foi avaliada | O executor exige DOE literal, AC, afinidade, parâmetros congelados, aquecimento e saída válida por linha. Para `phases`, exige soma de fases não maior que o total e pares baseline de mesma semente. Para `perf`, testa cada grupo no CPU selecionado antes do aquecimento e exige 100% de tempo ativo para todos os eventos. IPC e taxa de faltas são calculáveis apenas dentro de suas respectivas linhas/grupos. |
| Verificação automática | `python3 -m py_compile scripts/run_experiments.py scripts/generate_design.py scripts/calibrate_batch.py`; `bash -n scripts/capture_environment.sh`; `make design`, `make check-design`, `make check-baseline`, `make check-phases`, `make check-perf`, `make test`, `make run`, `make environment`, `make perf`, auditoria CSV de 90 observações e `git diff --check`. A primeira tentativa all-in-one registrou 91,00%; os dois grupos com `perf` preso ao CPU 0 passaram no inventário e a campanha registrou 45 sucessos `ipc_user` e 45 `cache_user`, todos sem multiplexação. |
| Verificação humana | Pendente: o grupo deve revisar o executor, os CSVs de fases e overhead, a tentativa recusada, a campanha válida de `perf`, os inventários de 08/11 e o labbook antes de aceitar este estado. |

## Revisão humana do registro de 2026-11-08 — campanhas `phases` e `perf`

| Campo | Registro |
|---|---|
| Pessoas que revisaram | Leonardo e Felipe |
| O que foi revisado | Executor dos modos `phases`/`perf`, alvos de Make, grupos de contadores e afinidade do `perf`, 45 observações de fases, 90 observações de `perf`, comparação de overhead, inventários e documentação. |
| Como foi conferido | Ler configuração, scripts, documentação, `summary.csv` e `observations.csv`, executar as verificações locais |
| Comandos e resultado | `make test` — passou, `make check-perf` — plano válido com 90 linhas, `git diff --check` — sem erros. |
| Decisão | aceito |
| Pendências ou limitações | Calcular IPC somente nas linhas ipc_user e taxa de faltas somente nas linhas cache_user, interpretar o overhead de phases como diagnóstico |

## Registro do agente — 2026-11-08: validação e análise renderizada

| Campo | Registro |
|---|---|
| Ferramenta | Codex, assistente de programação. |
| Como foi usada | O grupo solicitou a implementação do item 8. O agente leu o plano, a configuração, os manifestos das campanhas, o README e o protocolo documental; implementou o validador, o caderno-fonte, o executor de renderização e os alvos de Make, depois executou as verificações locais. Em pedido posterior, leu o material didático em `graphics-material/`, avaliou as figuras contra suas orientações e revisou somente o gerador reproduzível dos gráficos. |
| Dados fornecidos | Arquivos de configuração/DOE, campanhas brutas `baseline`, `phases` e `perf`, inventários de ambiente, scripts existentes, plano, documentação do repositório e os PDFs locais de `graphics-material/`. |
| O que ajudou a produzir | `scripts/validate_data.py`, `scripts/render_analysis.py`, `analysis/etapa2.qmd`, `analysis/requirements.txt`, alvos de Make, CSVs tratados, figuras SVG, `results/etapa2.html`, documentação e o registro de laboratório deste estado. A revisão visual aperfeiçoou títulos, escalas, paleta, rotulagem direta, composição e gráficos diagnósticos, sem alterar as medições ou seus cálculos. |
| Como a saída foi avaliada | O validador compara cada campanha ao par YAML/DOE identificado pelos hashes de seu manifesto, preservando a ordem histórica. A análise calcula métricas somente de réplicas válidas e mantém IPC/cache dentro de seus grupos. O HTML foi conferido quanto às seções, tabelas, referências a todas as figuras e recursos do Quarto; os SVGs revisados também foram rasterizados localmente e inspecionados quanto a legibilidade, escala, rótulos e sobreposição. |
| Verificação automática | `python3 -m py_compile scripts/validate_data.py scripts/render_analysis.py`, `make test`, `make check-data`, `make analyse`, `make all`, inspeção estrutural dos SVG/HTML, rasterização local por navegador e `git diff --check`. |
| Verificação humana | Pendente: o grupo deve revisar o código, `data/processed/`, figuras, o HTML e as interpretações antes de aceitar este estado para commit. |

## Revisão humana do registro de 2026-11-08 — validação e análise

| Campo | Registro |
|---|---|
| Pessoas que revisaram | Leonardo e Felipe |
| O que foi revisado | Relatório HTML, gráficos, dados tratados e código da análise |
| Como foi conferido | Executar `make all` e abrir o HTML e comparar os gráficos com as tabelas |
| Comandos e resultado | `make all` — passou, `git diff --check` — sem erros |
| Decisão | aceito |
| Pendências ou limitações | Cache e tempo foram coletados em campanhas distintas, interpretação permanece descritiva |

## Registro do agente — 2026-11-08: slides e auditoria final

| Campo | Registro |
|---|---|
| Ferramenta | Codex, assistente de programação. |
| Como foi usada | O grupo solicitou a implementação do item 9 do roteiro. O agente leu o plano, a configuração, o README, o caderno de laboratório, o enunciado em PDF e os slides/template da Etapa 1; organizou um deck da Etapa 2, um alvo de compilação e a documentação da auditoria. |
| Dados fornecidos | Repositório completo, `Projeto.pdf`, `slides/slides-etapa-1.pdf`, `slides/slides-etapa-1.tex`, `slides/template.tex`, resultados gerados, figuras SVG e documentos do experimento. |
| O que ajudou a produzir | `slides/slides-etapa-2.tex`, `scripts/build_slides.sh`, o alvo `make slides`, `scripts/archive_frozen_inputs.py`, snapshots históricos em `data/metadata/frozen-inputs/`, validação de caminhos relocados, instruções estáveis no README, este registro, o registro de dificuldades e o novo estado do labbook. O conteúdo do deck foi redigido a partir das tabelas e figuras já geradas; não foram produzidas nem alteradas medições. |
| Como a saída foi avaliada | A fonte foi comparada ao estilo e à narrativa da Etapa 1 e cobre ambiente, DOE, reprodutibilidade, resultados, fases, contadores, dificuldades, validação e transparência sobre IA. Os snapshots foram aceitos somente quando seus hashes coincidiam com os manifestos. Uma cópia sem `.git` e fora do caminho original executou a cadeia inteira, provando que o validador usa os artefatos preservados, não o local histórico. O log de compilação identificou a ausência de `brazil.ldf` e, depois, a reinterpretação indevida dos rótulos SVG pelo Inkscape. O build agora verifica a dependência de idioma, mantém o texto vetorial produzido pelo caderno e gerou o PDF de 14 páginas. As páginas foram rasterizadas e inspecionadas quanto a texto cortado e sobreposição. |
| Verificação automática | Inspeção dos documentos de referência, `bash -n scripts/build_slides.sh`, `make slides` com diagnóstico de dependência ausente e, depois, com sucesso, `pdfinfo`, rasterização das 14 páginas, `python3 -m py_compile scripts/validate_data.py scripts/archive_frozen_inputs.py`, `make archive-inputs`, `make check-data`, `make test`, auditoria em cópia limpa sem `.git` com `make all` e `git diff --check`. |
| Verificação humana | Pendente: o grupo deve abrir o PDF, conferir que as conclusões verbais refletem o HTML/tabelas e aceitar ou corrigir o registro abaixo antes do commit. |

## Revisão humana do registro de 2026-11-08 — slides e auditoria final

| Campo | Registro |
|---|---|
| Pessoas que revisaram | Leonardo e Felipe |
| O que foi revisado | PDF dos slides da Etapa 2, relatório HTML, roteiro de auditoria e registros de dificuldades e uso de IA |
| Como foi conferido | Executar `make all` e `make slides`, abrir o PDF e o HTML, comparar números, gráficos, limitações e a descrição do uso de IA |
| Comandos e resultado | `make all` — passou; `make slides` — gerou o PDF, comparação visual e numérica — aprovada |
| Decisão | aceito |
| Pendências ou limitações | A recompilação local do PDF requer `pdflatex` com os pacotes `svg`/`brazil` e Inkscape, os resultados permanecem específicos da plataforma, e a interpretação de cache é descritiva, pois as campanhas ocorreram separadamente |

## Registro do agente — 2026-11-08: revisão de clareza da apresentação

| Campo | Registro |
|---|---|
| Ferramenta | Codex, assistente de programação. |
| Como foi usada | O grupo pediu uma revisão da apresentação para simplificar a linguagem, explicar o algoritmo e o projeto experimental, ampliar gráficos e cobrir explicitamente os critérios da Etapa 2. O agente leu o plano, a configuração, o README, o labbook, o deck atual, a análise e os documentos de ambiente e dificuldades. |
| Dados fornecidos | Repositório completo, `slides/slides-etapa-2.tex`, PDF atual, figuras SVG geradas pelo caderno, `data/processed/analysis-report.md`, configuração e documentos do protocolo. |
| O que ajudou a produzir | A reorganização de `slides/slides-etapa-2.tex`, o PDF recompilado, o registro deste estado no labbook e esta declaração. O agente criou diagramas explicativos, textos em linguagem mais direta, um slide por gráfico e slides de cobertura dos critérios. Após feedback do grupo, também definiu em cada gráfico de vazão, overhead, IPC, cache e variabilidade o tipo, os eixos, o cálculo do ponto, o significado da barra e o uso da métrica. Por solicitação do grupo, centralizou os dois nomes em linhas separadas na capa e reuniu a afiliação e o semestre abaixo deles. Nenhuma medição, figura-fonte ou cálculo foi alterado. |
| Como a saída foi avaliada | Cada afirmação numérica e cada limite do deck foi comparado ao relatório de análise, ao ambiente e ao registro de dificuldades. A fonte compilou com `make slides`; o PDF de 23 páginas foi rasterizado e inspecionado para conferir legibilidade dos gráficos, texto e ausência de corte ou sobreposição. A segunda inspeção verificou especificamente as chaves de leitura dos slides 13, 15, 16, 17 e 18 e a hierarquia centralizada da capa. |
| Verificação automática | `make slides`, `pdfinfo slides/slides-etapa-2.pdf`, rasterização das páginas com `pdftoppm` e `git diff --check`. |
| Verificação humana | Pendente: Leonardo e Felipe devem revisar a narrativa em modo de apresentação, confirmar que 23 slides cabem no tempo disponível, conferir os resultados contra o HTML e aceitar ou corrigir este registro antes do commit. |

## Revisão humana do registro de 2026-11-08 — revisão de clareza da apresentação

| Campo | Registro |
|---|---|
| Pessoas que revisaram | Leonardo e Felipe |
| O que foi revisado | PDF dos slides, narrativa, tamanho dos gráficos, cobertura dos critérios e coerência com o relatório HTML. |
| Como foi conferido | ler os slides e verificar coerência |
| Comandos e resultado | `make slides` |
| Decisão | aceito |
| Pendências ou limitações | A apresentação mantém resultados específicos da plataforma e interpretação descritiva dos contadores. |

## Registro do agente — 2026-11-08: exclusão do template de slides

| Campo | Registro |
|---|---|
| Ferramenta | Codex, assistente de programação. |
| Como foi usada | O grupo pediu que `slides/template.tex` deixasse de integrar o repositório. O agente verificou que ele não participa do build atual, adicionou uma regra de ignore e executou a remoção somente do índice após autorização explícita. |
| Dados fornecidos | Estado local do Git, `.gitignore`, fontes dos slides e documentação do projeto. |
| O que ajudou a produzir | A regra `slides/template.tex` em `.gitignore`, a remoção preparada do índice com `git rm --cached` e este registro. A cópia local do arquivo não foi apagada. |
| Como a saída foi avaliada | A verificação de ignore confirmou que a nova regra se aplica ao arquivo. A cópia local foi preservada e o PDF dos slides foi recompilado para confirmar que a fonte da Etapa 2 não precisa do template. |
| Verificação automática | `git check-ignore -v slides/template.tex`, `test -f slides/template.tex`, `make slides` e `git diff --check`. |
| Verificação humana | Pendente: o grupo deve conferir o conjunto de alterações antes de criar o commit, em especial a remoção preparada de `slides/template.tex`. |

## Revisão humana do registro de 2026-11-08 — exclusão do template de slides

| Campo | Registro |
|---|---|
| Pessoas que revisaram | [preencher] |
| O que foi revisado | Regra de ignore, cópia local do template, fonte/PDF dos slides e remoção preparada do índice. |
| Como foi conferido | [preencher] |
| Comandos e resultado | [preencher] |
| Decisão | pendente |
| Pendências ou limitações | O template continua disponível localmente, mas clones novos não o receberão depois do commit. |

## Registro do agente — 2026-12-06: auditoria inicial da Etapa 3

| Campo | Registro |
|---|---|
| Ferramenta | Codex, assistente de programação, com autonomia para leitura, verificação e redação solicitadas. |
| Como foi usada | O agente confrontou plano, enunciado local, configuração, DOE, manifestos, inventários, dados brutos e validador; executou verificações existentes e documentou uma decisão provisória sobre novas medições. |
| Dados fornecidos | Repositório local, planos das Etapas 2 e 3, `Projeto.pdf`, campanhas brutas, snapshots históricos e inventários. |
| O que ajudou a produzir | `docs/labbook/2026-12-06-auditoria-etapa-3.md`, seu link no índice, um registro de dificuldade e esta declaração. Nenhum dado bruto ou controle do AG foi alterado. |
| Como a saída foi avaliada | Contagens, pares históricos, status, controles, identidades, sementes e limites foram confrontados com as evidências preservadas. As notas permanecem atribuídas ao plano, pois não foi encontrada fonte independente. |
| Verificação automática | `make test`, `make check-design`, `make check-archive-inputs`, `make check-data`, `sha256sum`, leitura de CSVs e manifestos, `git check-ignore` e `git diff --check`. |
| Verificação humana | Pendente: o grupo deve conferir evidências, notas, requisitos, limites e decisão sobre coleta antes de aceitar este estado. |

## Revisão humana do registro de 2026-12-06 — auditoria inicial da Etapa 3

| Campo | Registro |
|---|---|
| Pessoas que revisaram | Leonardo e Felipe |
| O que foi revisado | Auditoria de dados, DOE, controles, requisitos e decisão sobre novas medições. |
| Como foi conferido | Leitura da auditoria e comparação com manifestos, inventários, configuração, DOE e enunciado. |
| Comandos e resultado | `make test`, `make check-design`, `make check-archive-inputs`, `make check-data` e `git diff --check` — passaram. |
| Decisão | aceito |
| Pendências ou limitações | Nenhuma |


## Registro do agente — 2026-12-06: ambiente R e análise literal

| Campo | Registro |
|---|---|
| Ferramenta | Codex, assistente de programação, com autonomia para implementar e testar o item 2. |
| Como foi usada | Leitura dos planos, configuração, auditoria e análise existente; criação do caderno R, verificação de dados e ambiente, comparação com a Etapa 2 e documentação. |
| Dados fornecidos | Repositório local, campanhas selecionadas, inventários, tabelas reconstruídas e instruções do grupo. |
| O que ajudou a produzir | `analysis/etapa3.qmd`, `renv.lock`, scripts e alvo de renderização, `results/etapa3.html`, README e registros do labbook e dificuldades. Não foram alterados dados brutos ou controles. |
| Como a saída foi avaliada | O validador conferiu campanhas; as chaves, cardinalidade, modos e cobertura são verificadas em R; 288 valores de contagem e estatísticas concordaram com a Etapa 2 na tolerância documentada. |
| Verificação automática | `make test`, `python3 -m py_compile scripts/render_etapa3.py`, `make analyse-etapa3` com caches XDG em `/tmp` e `git diff --check`. |
| Verificação humana | Pendente: grupo deve conferir código, métodos, gráficos, resultados, redação e limites; restauração em ambiente limpo não foi testada. |

## Revisão humana do registro de 2026-12-06 — análise literal R

| Campo | Registro |
|---|---|
| Pessoas que revisaram | Leonardo e Felipe |
| O que foi revisado | Caderno R, cálculos, comparação com a Etapa 2, gráfico e documentação. |
| Como foi conferido | Leitura do código e do HTML e comparação das saídas com as tabelas da Etapa 2. |
| Comandos e resultado | `make analyse-etapa3`, `make test` e `git diff --check` — passaram. |
| Decisão | aceito |
| Pendências ou limitações | Restauração em ambiente limpo ainda não testada; contrastes, modelos e diagnósticos serão feitos em seguida. |

## Registro do agente — 2026-12-06: estatística, modelos e figuras

| Campo | Registro |
|---|---|
| Ferramenta | Codex, assistente de programação, com autonomia para implementar o item 3. |
| Como foi usada | Leitura do plano e caderno, implementação de contrastes, modelos, diagnósticos, sensibilidades e figuras; renderização, inspeção visual e posterior explicação dos métodos e gráficos no labbook e, a pedido do usuário, integração de interpretações, comparação direta com proporcionalidade e análises de sensibilidade no caderno; revisão geral, simplificação moderada da linguagem, correção da exibição das tabelas e auditoria em cópia separada. |
| Dados fornecidos | Repositório, planos, campanhas validadas, DOE e inventários existentes. |
| O que ajudou a produzir | `analysis/etapa3.qmd`, `scripts/render_etapa3.py`, `results/etapa3.html`, labbook, dificuldades e esta declaração. Sem alterações nos dados brutos ou controles. |
| Como a saída foi avaliada | Verificações de cobertura, sementes, cardinalidade e posto; comparação com Etapa 2, execução dos modelos e inspeção das figuras renderizadas. A explicação adicional no labbook foi conferida contra o código do caderno; a discussão foi confrontada com as tabelas geradas e o código da mutação, com verificações das afirmações numéricas no caderno. |
| Verificação automática | `make test check-design check-archive-inputs check-data`, `make analyse-etapa3` com caches XDG em `/tmp`, `python3 -m py_compile scripts/render_etapa3.py`, conferência do HTML, reconstrução em cópia sem `.git` e sem derivados usando pacotes instalados, e `git diff --check`. |
| Verificação humana | Pendente: o grupo deve conferir métodos, pressupostos, valores, diagnósticos, figuras e interpretação; aceitar ou corrigir este registro. |

## Revisão humana do registro de 2026-12-06 — estatística, modelos e figuras

| Campo | Registro |
|---|---|
| Pessoas que revisaram | Leonardo e Felipe |
| O que foi revisado | Os 12 contrastes, pareamento por semente, ICs, ajuste de Holm, modelos, diagnósticos, sensibilidades, figuras e limitações. |
| Como foi conferido | Leitura do código e do HTML, comparação das tabelas e gráficos |
| Comandos e resultado | `make analyse-etapa3`, `git diff --check` — passaram |
| Decisão | aceito |
| Pendências ou limitações | Dependência temporal não resolvida, inferência condicionada à plataforma, restauração em ambiente limpo ainda pendente para a auditoria final |

## Registro do agente — 2026-12-20: organização dos testes

| Campo | Registro |
|---|---|
| Ferramenta | Codex, assistente de programação. |
| Como foi usada | O agente examinou a estrutura e as referências, moveu a suíte determinística para um diretório próprio, ajustou o build e, a pedido do usuário, condensou o README com diagramas Mermaid, transferiu instruções detalhadas para um guia e preencheu a licença MIT. |
| Dados fornecidos | Repositório local, instruções do projeto, plano, configuração e documentação existente. |
| O que ajudou a produzir | `tests/tests.cpp`, `scripts/build.sh`, README, `docs/guia-reproducao.md`, `LICENSE.txt`, `AGENTS.md`, novo estado e índice do labbook, registro de dificuldade e esta declaração. A pedido do usuário, adicionou uma regra ao `.gitignore` e retirou `slides-etapa-3.log` e `plano-implementacao-etapa-2.md` do índice, preservando as cópias locais. Não alterou medições ou controles. |
| Como a saída foi avaliada | Comparação do conteúdo dos testes com a versão anterior e do hash do executável antes e depois; verificação do build, desenho e dados preservados. |
| Verificação automática | `make test`, `bash -n scripts/build.sh`, `make check-design`, `make check-data`, comparação de hashes, `git check-ignore`, `git ls-files`, `test -f`, verificação dos links locais e `git diff --check`. |
| Verificação humana | Pendente: o grupo deve revisar a organização, o build, a documentação e a renderização dos diagramas Mermaid antes de aceitar o estado. |

## Revisão humana do registro de 2026-12-20 — organização dos testes

| Campo | Registro |
|---|---|
| Pessoas que revisaram | [preencher] |
| O que foi revisado | Estrutura, build, resultados das verificações e documentação. |
| Como foi conferido | [preencher] |
| Comandos e resultado | [preencher] |
| Decisão | pendente |
| Pendências ou limitações | Revisão do grupo ainda necessária. |

## Modelo para o próximo par de registros

Para cada novo uso, acrescente primeiro o registro do agente e, imediatamente abaixo, a revisão humana correspondente. Copie e preencha o bloco de revisão abaixo.

### AAAA-MM-DD — revisão humana do registro de AAAA-MM-DD

| Campo | Preencher |
|---|---|
| Pessoas que revisaram | [nome(s)] |
| O que foi revisado | [artefatos e escopo] |
| Como foi conferido | [leitura, execução ou outro método] |
| Comandos e resultado | [comandos e resultado observado] |
| Decisão | [aceito, rejeitado ou pendente] |
| Pendências ou limitações | [itens restantes] |

Uma revisão só deve ser marcada como aceita depois que as pessoas responsáveis entenderem o resultado e concordarem que ele está correto para o projeto.
