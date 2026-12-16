// Cria o relacionamento SEGUE (usuario -> artista) com a data de inicio
UNWIND [
  {u:1, a:3, d:"2026-03-02"},
  {u:1, a:4, d:"2026-01-27"},
  {u:2, a:2, d:"2026-03-02"},
  {u:2, a:3, d:"2026-03-07"},
  {u:3, a:2, d:"2026-02-14"},
  {u:4, a:4, d:"2026-01-18"},
  {u:5, a:1, d:"2026-03-04"},
  {u:5, a:7, d:"2026-01-21"},
  {u:6, a:1, d:"2026-03-13"},
  {u:6, a:5, d:"2026-01-08"},
  {u:7, a:3, d:"2026-02-14"},
  {u:8, a:2, d:"2026-03-10"},
  {u:9, a:3, d:"2026-03-19"},
  {u:9, a:1, d:"2026-03-07"},
  {u:10, a:2, d:"2026-03-03"},
  {u:10, a:5, d:"2026-03-02"}
] AS x
MATCH (u:User {usuario_id: x.u}), (a:Artist {artista_id: x.a})
CREATE (u)-[:SEGUE {data_inicio: date(x.d)}]->(a);
