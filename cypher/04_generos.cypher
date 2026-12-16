// Da nome aos 6 generos (que so tinham o ID)
UNWIND [
  {id:1, nome:"Rock"},
  {id:2, nome:"Pop"},
  {id:3, nome:"MPB"},
  {id:4, nome:"Reggae"},
  {id:5, nome:"Indie"},
  {id:6, nome:"Eletrônica"}
] AS x
MATCH (g:Gener {genero_id: x.id})
SET g.nome = x.nome;
