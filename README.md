# Sistema de Recomendação de Músicas com Neo4j

Sistema de recomendação de músicas que usa um **grafo** no Neo4j para identificar padrões de escuta e sugerir novas faixas aos usuários.

> Todos os dados deste repositório são **fictícios**, criados apenas para demonstração.

![Grafo no Neo4j Bloom](imagens/grafo.png)

## Desafio

- Representar usuários, músicas, artistas e gêneros como **nós** em um grafo.
- Representar interações (escutar, curtir, seguir) como **arestas com propriedades**.
- Usar consultas **Cypher** para gerar recomendações personalizadas com base nas conexões do grafo.

## Modelo do grafo

### Nós

| Rótulo | Propriedades | Quantidade |
|---|---|---|
| `User` | usuario_id, nome, idade | 10 |
| `Artist` | artista_id, nome, pais | 8 |
| `Music` | musica_id, titulo, ano_lancamento | 20 |
| `Gener` | genero_id, nome | 6 |
| `Composer` | compositor_id, nome | 6 |

### Relacionamentos

| Relacionamento | Direção | Propriedades | Quantidade |
|---|---|---|---|
| `OUVIU` | User → Music | nota, data_audicao | 40 |
| `GOSTA` | User → Artist | — | 20 |
| `SEGUE` | User → Artist | data_inicio | 16 |
| `CANTADA` | Music → Artist | — | 20 |
| `PERTENCE` | Music → Gener | — | 20 |
| `ESCRITA_POR` | Music → Composer | — | 20 |
| `ESCREVEU_PARA` | Composer → Artist | — | 8 |
| `ESTILO` | Composer → Gener | — | 6 |
| `SIMILAR` | Artist → Artist | similaridade | 5 |

## Estrutura do repositório

```
.
├── README.md
├── dados/      # CSVs tratados (UTF-8 sem BOM)
├── cypher/     # scripts, na ordem numérica
└── imagens/    # print do grafo
```

## Como executar

1. Crie uma instância no Neo4j (Aura ou Desktop) e abra o **Query**.
2. Importe os CSVs de `dados/` pela ferramenta de importação, usando os IDs como chave de cada nó (`NODE KEY`) e criando os relacionamentos da tabela acima. **Não importe** `artistas_semelhantes.csv` por ela: o script 05 cria esse relacionamento corretamente.
3. Execute, **um bloco por vez**, os scripts de `cypher/` na ordem:

| Script | O que faz |
|---|---|
| `02_propriedades.cypher` | Completa nome, título, nota, data e demais propriedades dos nós e do `OUVIU` |
| `03_seguir.cypher` | Cria o relacionamento `SEGUE` |
| `04_generos.cypher` | Dá nome aos gêneros |
| `05_similar_artistas.cypher` | Cria o `SIMILAR` entre artistas |
| `06_recomendacao.cypher` | Gera as recomendações |

## Tratamento dos dados

Os CSVs originais estavam em UTF-8 **com BOM**, um caractere invisível no início do arquivo. O Neo4j lia o cabeçalho como `\ufeffmusica_id`, e a constraint de chave falhava dizendo que o nó não tinha a propriedade `musica_id`. Os arquivos de `dados/` já estão corrigidos: UTF-8 sem BOM, vírgula como separador, IDs únicos e sem referências quebradas.

## Como a recomendação funciona

A consulta final (`06_recomendacao.cypher`) combina três sinais em uma única pontuação, para um usuário escolhido:

| Sinal | Lógica | Peso |
|---|---|---|
| **Gênero** | Gêneros que o usuário ouviu com nota 4 ou mais; recomenda músicas desses gêneros que ele ainda não ouviu | 1 por ocorrência |
| **Artistas parecidos** | Artistas semelhantes aos que ele curte ou segue | 3 × similaridade |
| **Usuários parecidos** | Outros usuários que deram nota alta às mesmas músicas | 1 por música em comum |

Músicas já ouvidas pelo usuário são sempre excluídas. O resultado traz as 5 melhores, com a pontuação e o motivo de cada uma. Os pesos são uma escolha de projeto e podem ser ajustados.

### Resultado esperado (usuário 1)

| musica | pontuacao | motivos |
|---|---|---|
| 14 | 4.64 | artistas, genero |
| 16 | 3.95 | artistas, usuarios |
| 9 | 3.28 | artistas, genero |
| 13 | 2.64 | artistas |
| 10 | 2.28 | artistas |

## Possíveis melhorias

- Padronizar rótulos (por exemplo, renomear `Gener` para `Genre`).
- Ajustar os pesos com testes de qualidade das recomendações.
- Adicionar mais dados e propriedades, como duração e popularidade.

## Tecnologias

Neo4j, Cypher, CSV.
