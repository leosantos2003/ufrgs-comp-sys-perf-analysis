# Avaliação de desempenho de um algoritmo genético

**UFRGS — INF01146 — Avaliação de Desempenho — 2026/1**

Alunos: Leonardo Rocha dos Santos e Felipe Avencourt Soares

Projeto de avaliação de desempenho com implementação, medições e análises de um algoritmo genético (AG) sequencial para **OneMax**.

> Como o tamanho da população (`N`) e o comprimento do cromossomo (`L`) afetam o custo computacional do AG?

O estudo avalia desempenho computacional, não qualidade de otimização. `N` e `L` são os fatores; os demais controles estão em [config/experiment.yaml](config/experiment.yaml).

## Algoritmo

Cada indivíduo é um cromossomo de `L` bits; seu fitness é a quantidade de bits iguais a 1. Por exemplo, `10110` tem fitness 3. A população tem `N` indivíduos e evolui por exatamente `G` gerações, sem parada antecipada:

```mermaid
flowchart TD
    A["Inicializar população de N cromossomos"] --> B["Avaliar fitness: contar bits 1"]
    B --> C["Selecionar pais por torneio de tamanho 2"]
    C --> D["Aplicar crossover de um ponto"]
    D --> E["Aplicar mutação bit-flip"]
    E --> F["Substituir população"]
    F --> G{"Completou G gerações?"}
    G -- Não --> B
    G -- Sim --> H["Informar melhor fitness e checksum"]
```

O crossover e a mutação usam probabilidades fixas; as sementes são registradas. A inicialização, o checksum e a escrita da saída ficam fora da região cronometrada. Alterar os controles do AG exige nova validação e um novo bloco de medições.

## Experimento e reprodutibilidade

O desenho fatorial combina níveis de `N` e `L`, com ordem aleatorizada e réplicas. O modo `baseline` fornece os tempos principais; `phases` mede as etapas internas; `perf` coleta grupos de contadores de hardware. Um lote `B` agrega execuções completas com `G` fixo.

```mermaid
flowchart LR
    A["Código e controles"] --> B["Desenho experimental"]
    B --> C["Campanhas: baseline, phases e perf"]
    A --> C
    C --> D["Dados brutos"]
    C --> E["Metadados do ambiente"]
    D --> F["Validação e dados tratados"]
    E --> F
    B --> F
    F --> G["Cadernos de análise"]
    G --> H["Tabelas, figuras e relatórios"]
```

As campanhas exigem afinidade de CPU, aquecimento, réplicas e registro do ambiente. Falhas e medições inválidas são preservadas. Os detalhes dos modos, controles e cuidados estão no [guia de reprodução](docs/guia-reproducao.md).

## Começar

Para compilar e testar são necessários GNU Make e um compilador C++20:

```bash
make test         # compila e executa os testes determinísticos
make run          # demonstração; não é uma medição de desempenho
make check-design # verifica o desenho sem regravá-lo
make check-data   # valida as campanhas sem gerar derivados
make help         # lista todos os alvos
```

Para reconstruir as análises, consulte os requisitos e comandos do [guia de reprodução](docs/guia-reproducao.md). Os cadernos fontes são [Etapa 2](analysis/etapa2.qmd) e [Etapa 3](analysis/etapa3.qmd); as saídas HTML ficam em `results/`.

## Onde encontrar

| Caminho | Conteúdo |
|---|---|
| `src/`, `tests/` | Implementação do AG e testes |
| `scripts/`, `config/` | Automação, controles e desenho experimental |
| `data/raw/`, `data/metadata/` | Dados originais e inventários do ambiente |
| `data/processed/`, `figures/`, `results/` | Dados tratados, figuras e relatórios reconstruíveis |
| `analysis/`, `slides/` | Cadernos executáveis e apresentações |
| [docs/](docs/) | Guia, ambiente, dificuldades, uso de IA e caderno de laboratório |

O [caderno de laboratório](docs/labbook.md) registra decisões, evidências e limitações de cada estado; [environment.md](docs/environment.md) descreve a plataforma e [difficulties.md](docs/difficulties.md) preserva as dificuldades encontradas.

## License

Distributed under the MIT License. See `LICENSE.txt` for more information.