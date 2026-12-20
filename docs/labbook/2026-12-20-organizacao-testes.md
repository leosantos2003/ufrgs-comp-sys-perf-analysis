# Organização dos testes — 2026-12-20

## Contexto do projeto neste estado

O projeto investiga como o tamanho da população (`N`) e o comprimento do cromossomo (`L`) afetam o custo computacional de um algoritmo genético sequencial para OneMax. Já existiam implementação, suíte determinística, build, campanhas preservadas e análises. A suíte estava em `src/`, junto ao código do executável.

## Significados

AG é algoritmo genético. `src/` contém a implementação e a interface do executável; `tests/` contém os testes de correção. O executável `ag_bench` é usado nas medições, enquanto `ag_tests` executa a suíte funcional. DOE é o desenho de experimentos.

## Como testar ou reproduzir este estado

Na raiz do repositório, execute:

```sh
make test
bash -n scripts/build.sh
make check-design
make check-data
git diff --check
```

Espera-se que os testes do AG passem, que o DOE tenha 225 execuções planejadas e que as campanhas validadas tenham 90 observações baseline, 45 phases e 90 perf. Essas verificações não constituem novas medições de desempenho nem substituem a revisão humana.

## Mudanças e decisões

`src/tests.cpp` foi movido sem mudanças de conteúdo para `tests/tests.cpp`. `scripts/build.sh` compila a suíte no novo caminho e inclui `src/` no caminho de cabeçalhos somente para o binário de testes. O README descreve a separação. Os registros históricos e o plano local foram preservados com os caminhos de seus respectivos estados.

O log gerado `slides-etapa-3.log` na raiz foi retirado do índice do Git e adicionado ao `.gitignore`; a cópia local permanece disponível. A remoção do repositório será efetivada no próximo commit que incluir essa alteração.

O README foi condensado com diagramas Mermaid do fluxo do AG e da cadeia experimental. As instruções detalhadas de execução, requisitos, validação e análise foram transferidas para `docs/guia-reproducao.md`; os caminhos dos links relativos foram ajustados. A descrição de `make design` foi corrigida para refletir o desenho definido na configuração, em vez de chamá-lo de piloto.

Por solicitação do usuário, `LICENSE.txt` recebeu o texto da licença MIT, com ano de 2026 e os nomes dos autores apresentados nos slides do projeto.

O plano local `plano-implementacao-etapa-2.md` foi retirado do índice do Git a pedido do usuário; a regra de ignore já existia e a cópia local permanece. A instrução em `AGENTS.md` passou a exigir sua leitura quando disponível, pois clones futuros não o receberão após o commit da remoção. Os registros históricos continuam preservados.

## Evidência e impacto

`make test`, `bash -n scripts/build.sh`, `make check-design` e `make check-data` passaram. O blob Git dos testes antes e depois é `5d03460b823762c9c6085949eb0654e766225077`; o SHA-256 local de `build/ag_bench` antes e depois é `1b91ea0c9d2ec1b436cc6210030ad6ef64f2f853bffa1af79feac5d2ae4eeb3e`. A comparação vale para este ambiente de build. Dados brutos, controles, desenho e interface do executável não foram modificados, nem foi iniciada nova campanha.

`git check-ignore -v slides-etapa-3.log` confirma a regra, `git ls-files -- slides-etapa-3.log` não lista o arquivo e `test -f slides-etapa-3.log` confirma sua presença local. A primeira tentativa de removê-lo do índice encontrou `.git` somente para leitura; a operação foi repetida com permissão para atualizar o índice.

Os links locais do README e do guia foram verificados por script; `make check-design`, `make check-data` e `git diff --check` passaram após a revisão documental. O README passou de 173 linhas no estado versionado para 72 linhas. Os diagramas foram conferidos contra `src/ga.cpp`, a configuração e o fluxo de validação, mas não foram renderizados nesta sessão.

Para o plano local, `git ls-files -- plano-implementacao-etapa-2.md` não lista o arquivo, `git check-ignore -v plano-implementacao-etapa-2.md` confirma a regra existente e `test -f plano-implementacao-etapa-2.md` verifica a cópia local.

## Limitações e próximo passo

O plano local e registros anteriores mantêm o caminho histórico `src/tests.cpp`; o README informa a organização atual. O grupo deve revisar a mudança, a renderização dos diagramas no GitHub e a documentação antes de aceitá-las. Os testes cobrem as instâncias documentadas, não todas as entradas possíveis.
