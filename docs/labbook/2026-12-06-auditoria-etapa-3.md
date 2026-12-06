# Auditoria inicial da Etapa 3 — 2026-12-06

## Contexto do projeto neste estado

A pergunta é como a população `N` e o comprimento `L` afetam o custo computacional de um algoritmo genético sequencial para OneMax. O escopo é desempenho, não qualidade das soluções. Já existiam implementação, DOE, campanhas, validador e análise da Etapa 2. Este estado audita esses insumos, as notas informadas no plano e os requisitos finais; não altera código, controles ou dados e não produz novas medições.

## Significados

DOE é o projeto de experimentos; `G` é o número de gerações e `B` é o número de execuções completas agregadas, com a mesma semente, em uma observação. `baseline` mede o tempo do laço geracional; `phases` instrumenta suas fases e `perf` coleta contadores em campanhas distintas. `IPC` é instruções por ciclo. Uma réplica planejada, e não cada repetição de `B`, é a unidade de observação. SHA-256 identifica bytes, não comprova por si só a correção da medição.

## Como testar ou reproduzir este estado

Na raiz do repositório, com GNU Make, Python 3 e compilador C++20 disponíveis:

```sh
make test
make check-design
make check-archive-inputs
make check-data
sha256sum config/experiment.yaml config/design.csv
```

Em 2026-12-06 os quatro alvos passaram: testes do AG, 225 linhas do DOE atual, dois pares de snapshots históricos e dados válidos com 90 `baseline`, 45 `phases` e 90 `perf`. O último comando identifica a configuração e o DOE atuais na tabela abaixo. `check-data` não gera derivados: confere as campanhas selecionadas contra seus próprios snapshots, chaves, controles registrados, status, CPU, fases e grupos de contadores. Essas verificações não provam independência estatística, ausência de deriva, correção geral do algoritmo ou validade em outras máquinas. As demais evidências abaixo podem ser conferidas nos `manifest.txt`, `summary.csv`, `observations.csv` e inventários citados; os documentos originais locais podem ser lidos com `pdftotext -layout Projeto.pdf -`.

## Mudanças e decisões

**Decisão para a pergunta atual:** reutilizar as campanhas válidas existentes, sem nova coleta por enquanto. Há cobertura completa dos nove tratamentos e réplicas planejadas; uma nova campanha não corrigiria, por si só, a falta de generalização entre plataformas nem a separação temporal dos modos. Esta decisão é condicionada à análise e à revisão do grupo: se os diagnósticos mostrarem precisão insuficiente, dependência que impeça a inferência pretendida, ou se for necessário testar uma otimização ou outra plataforma, definir hipótese, unidade, tratamentos, precisão/custo, réplicas, ordem e regras de validade antes de medir em novo bloco. Não atribuir ganho a uma otimização não medida.

## Evidência e impacto

### Cobertura, ordem e identidade

Os resumos das campanhas mostram, em cada um dos nove pares de `N={128,512,2048}` e `L={64,256,1024}`, dez sucessos `baseline`, cinco `phases`, cinco `ipc_user` e cinco `cache_user`, sem falhas ou inválidos nas campanhas selecionadas. As 225 linhas têm `status=success`, `core_id=0` e motivo de exclusão vazio. São 90 + 45 + 45 + 45 observações, não 225 réplicas de uma mesma métrica. `G=100`, crossover 0,90 e mutação por gene 0,01 foram conferidos pelo validador contra os snapshots. Os valores `B` variam por tratamento conforme a calibração congelada.

O gerador embaralha o DOE com `design_random_seed=20261014`; `make check-design` reproduziu a ordem atual. As linhas de cada campanha estão em ordem crescente de `order`, preservando a ordem relativa aleatorizada do seu DOE histórico. Não houve intercalação temporal global dos três modos: eles foram coletados separadamente. As dez sementes de réplica são reutilizadas entre tratamentos `baseline`; as 45 linhas `phases` encontram par `baseline` com `N`, `L`, `G`, `B`, réplica e semente iguais. Isso não demonstra correlação útil nem independência dos pares; examinar essas hipóteses e a ordem temporal na análise. O novo DOE `perf` reutiliza identificadores `run_id` do DOE anterior: associar linhas ao bloco/campanha, modo e grupo, e nunca unir campanhas pelo `run_id` isolado.

| Campanhas selecionadas | SHA-256 da configuração | SHA-256 do DOE |
|---|---|---|
| `baseline-2026-11-07T17_08_32-03_00` e `phases-2026-11-08T00_39_18-03_00` | `3e175a6a92b0d8f69f260c1ed0e83d43ca7d2624fab01dd839282891ee297f72` | `81593a104456e999ec3d795bfd68ea8e738e217d4e5765c799f3be09417cf17f` |
| `perf-2026-11-08T01_45_16-03_00` e arquivos atuais | `d65bdb53b2d13c06a55230aa995dba5716d0793de597f79dcdd3ff3fe2336d52` | `89128e881270e75444e3048bc9e88179d8d3a4349d53102deaaf98e6bb4cfb15` |

Os pares estão em `data/metadata/frozen-inputs/` e seus hashes conferem com os manifestos. A diferença de configuração revisou a organização e o escopo dos contadores `perf`; os controles do AG permaneceram iguais. O hash do binário registrado em todas as observações, manifestos e inventários é `1b91ea0c9d2ec1b436cc6210030ad6ef64f2f853bffa1af79feac5d2ae4eeb3e`; compilador registrado `g++ 13.3.0`, com `-std=c++20 -O3 -DNDEBUG -Wall -Wextra -Wpedantic`. Os inventários registram árvores Git com alterações não commitadas durante a coleta: os hashes do binário e snapshots identificam os artefatos, mas o hash de commit registrado isoladamente não identifica todo o estado das fontes de coleta.

### Ambiente, falhas e limites

Os manifestos e inventários correspondentes sob `data/metadata/environment-{baseline,phases,perf}-<timestamp>/` registram energia AC, um aquecimento por modo, teste de afinidade aprovado no CPU lógico 0 e o mesmo binário. A máquina é um Intel Core i7-1355U; CPU 0 compartilha núcleo com CPU 1. Nos três inventários, governor `powersave`, preferência `balance_performance`, `intel_pstate_no_turbo=0` e `nmi_watchdog=1` foram observados; a frequência instantânea do CPU 0 variou entre capturas. As médias de carga de um minuto eram 0,89, 1,01 e 1,12, respectivamente. São instantâneos, não prova de frequência constante ou ausência de concorrência durante cada execução; afinidade não isola o irmão SMT. O inventário registra condições, não as força.

O pré-teste `perf` aceito confirmou ambos os grupos sem multiplexação; nas 90 observações cada evento tem 100% de tempo ativo registrado, com zero migrações e 1.142 trocas de contexto somadas. `cycles` e `instructions` pertencem à mesma linha `ipc_user`, e referências e faltas à mesma linha `cache_user`. Esses contadores abrangem o processo no espaço de usuário, não exatamente apenas a região cronometrada. Eventos genéricos de cache não devem ser chamados de L1 sem evidência. Fases e contadores não são simultâneos ao baseline e não demonstram causalidade.

A tentativa `data/raw/perf-2026-11-08T00_40_14-03_00/` foi recusada antes do aquecimento por multiplexação no pré-teste; o manifesto e o inventário estão preservados, sem observações dessa tentativa na análise. Pilotos e tentativas anteriores também permanecem brutos; não foram incluídos na contagem das campanhas principais. `check-data` falha diante de uma linha inválida, em vez de descartá-la silenciosamente. Nenhum extremo foi excluído nesta auditoria.

### Notas e requisitos

O plano da Etapa 3 registra nota geral 7,9/10, DSBOX 4/10, PRES 6/10, LITERAL 7/10, REPRO/BOAS/OPIN 8/10 e DESC/RESULTS/DIFF/DOE 10/10. Não foi encontrada no diretório uma fonte independente dessas notas ou justificativas individuais; tratá-las como informação fornecida ao plano, a confirmar pelo grupo, e não atribuir causas ao professor. O uso de R é uma escolha do plano para a próxima entrega, não exigência explícita do enunciado.

O `Projeto.pdf` local, seções 4–6, confirma peso 70, análise completa e discussão de resultados, limitações e recomendações; a matriz de 17 critérios e pesos do plano soma 70 e corresponde à seção 4.1. Exige relatório no Primary Article Template LaTeX 2.14 com `sample-acmsmall.tex`, reprodutibilidade auditável, declaração de IA no relatório e apresentação com validação humana, e entrega integral em `.tgz`. O cronograma e duração da apresentação devem ser confirmados pelo grupo. O PDF, o plano da Etapa 3 e `material/` estão disponíveis localmente, mas são ignorados pelo Git; não presumir que um clone ou pacote os contenha. A disponibilidade e os direitos/necessidade de inclusão dos materiais devem ser resolvidos na preparação da entrega.

## Limitações e próximo passo

Este é um exame dos insumos existentes, não a análise estatística final nem aprovação humana. A análise R deverá validar contagens, preservar sementes e identificadores como texto, comparar resultados com a Etapa 2 e investigar dispersão, pareamento, deriva e diagnóstico dos modelos antes de fazer inferências. A confirmação externa das notas, do cronograma e a revisão humana deste registro continuam pendentes. Não foi criado commit.
