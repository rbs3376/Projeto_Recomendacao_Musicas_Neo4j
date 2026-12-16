// Cria o relacionamento SIMILAR entre ARTISTAS, com a nota de similaridade.
// (nao importe artistas_semelhantes.csv pela ferramenta de importacao: ela liga usuarios em vez de artistas)
UNWIND [
  {o:1,d:3,s:0.82}, {o:2,d:5,s:0.76}, {o:4,d:7,s:0.88},
  {o:6,d:8,s:0.71}, {o:1,d:8,s:0.65}
] AS x
MATCH (a:Artist {artista_id:x.o}), (b:Artist {artista_id:x.d})
CREATE (a)-[:SIMILAR {similaridade:x.s}]->(b);
