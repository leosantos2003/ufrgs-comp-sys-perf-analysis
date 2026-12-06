# Ambiente R e análise literal da Etapa 3 — 2026-12-06

## Contexto do projeto neste estado

A pergunta é como o tamanho da população `N` e o comprimento do cromossomo `L` afetam o custo computacional do AG sequencial para OneMax. O escopo é desempenho, não qualidade de otimização. A Etapa 2 já possuía campanhas, dados brutos e inventários preservados, validador, caderno Python e auditoria inicial da Etapa 3. Este estado implementa o item 2 da sequência da Etapa 3: ambiente R fixado e caderno literal sobre os dados validados, com conferência frente à Etapa 2. Não cria medições nem altera controles, DOE ou dados brutos.

## Significados

`G` é o número de gerações e `B` agrega execuções com a mesma semente, sem criar réplicas independentes. `baseline` mede tempo, `phases` mede fases e `perf` mede contadores em campanhas separadas. `T_g = T/(B G)` é o tempo por geração e `Q = B N L G/T` a vazão de genes por segundo; `T` está em segundos para `Q`. IPC é instruções por ciclo na mesma linha `ipc_user`; a taxa de faltas usa faltas e referências na mesma linha `cache_user`. `renv.lock` registra versões de R, pacotes diretos e transitivos; Quarto é ferramenta externa fixada separadamente.

## Como testar ou reproduzir este estado

Requisitos: R 4.3.3, `renv` 1.0.3, Quarto 1.10.18, Python 3, GNU Make e dependências de compilação/sistema dos pacotes. Com acesso ao repositório de pacotes e permissões adequadas, a partir da raiz:

```sh
Rscript -e 'renv::restore(prompt = FALSE)'
make analyse-etapa3
make test
git diff --check
```

O primeiro comando restaura a biblioteca local a partir de `renv.lock`; a restauração em ambiente limpo ainda precisa ser auditada. O alvo valida os snapshots e dados brutos, executa as células Python da Etapa 2 para reconstruir tabelas de referência, confere R/pacotes/Quarto e renderiza `results/etapa3.html`. Define-se `QUARTO=/caminho/para/quarto` se necessário. São esperadas 225 observações e comparações concordantes: 81 valores baseline, 117 de fases e 90 de perf, com tolerância relativa `1e-10` e piso absoluto `1e-10`. Uma dependência ausente ou divergência interrompe o processo. `make test` valida o AG nas instâncias cobertas, sem medir desempenho. `make all` continua referente à Etapa 2.

Neste ambiente restrito, a renderização passou com caches redirecionados para diretórios graváveis:

```sh
XDG_CACHE_HOME=/tmp/etapa3-cache XDG_CONFIG_HOME=/tmp/etapa3-config XDG_DATA_HOME=/tmp/etapa3-data make analyse-etapa3
```

O Quarto do RStudio foi localizado automaticamente. Um aviso de conexão ao barramento foi emitido durante `sessionInfo()`, sem impedir a renderização. A verificação usou pacotes já instalados com versões correspondentes ao lockfile, não uma restauração isolada. Os comandos não demonstram independência temporal, generalização para outras máquinas ou aceitação da interpretação.

## Mudanças e decisões

`analysis/etapa3.qmd` intercala questões, código R visível, tabelas, gráfico, explicação e limites. Usa `readr`, `dplyr`, `tidyr` e `ggplot2` para importação, tratamento, transformação e visualização. Sementes, checksums e identificadores são texto; são verificados parsing, chaves compostas, cobertura de cada tratamento, estado e associação muitos-para-um aos ambientes. `phases` é pareado por tratamento, lote, réplica e semente, nunca por `run_id` isolado. As estatísticas incluem contagem, média, mediana, desvio-padrão, CV e quartis; a figura mostra observações e escala. Razões de perf são calculadas por execução, com eventos do mesmo grupo; há checagem de multiplexação.

O lockfile fixa a árvore necessária ao caderno, e o executor exige suas versões e Quarto 1.10.18, aceita `renv::restore()` e gera HTML independente. O alvo reconstrói as tabelas da Etapa 2 antes da comparação, sem confiar em derivados antigos. Bootstrap da Etapa 2 não é comparado por amostragem, pois os geradores e sementes de Python e R são diferentes; ainda não há bootstrap na Etapa 3. O jitter do gráfico usa semente 20261206, apenas para posição visual.

## Evidência e impacto

`make test` passou. `make analyse-etapa3` passou com os caches XDG acima: 90 baseline, 45 phases e 90 perf; as 288 comparações de estatísticas e contagens concordaram. `python3 -m py_compile scripts/render_etapa3.py` passou. Os dados brutos, configurações e DOE não foram alterados; tabelas derivadas são reconstruídas por código. O HTML contém saídas e `sessionInfo()` e precisa ser revisado pelo grupo. A execução não é uma campanha de desempenho.

## Limitações e próximo passo

Não foram feitos contrastes, intervalos de confiança, ajuste de multiplicidade, modelos nem diagnósticos inferenciais: são a entrega 3. A interpretação dos textos e do gráfico aguarda revisão humana. O executor exige versões exatas e restauração pode precisar de rede e bibliotecas nativas; uma restauração em extração limpa não foi testada neste estado e integra a auditoria final. As campanhas em tempos diferentes não provam causalidade e uma máquina não representa variabilidade entre máquinas. Não foi criado commit.
