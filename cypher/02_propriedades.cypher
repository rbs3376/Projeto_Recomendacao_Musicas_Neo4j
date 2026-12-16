// 1) Usuarios: nome e idade
UNWIND [
  {usuario_id:1, nome:"Ana", idade:24},
  {usuario_id:2, nome:"Bruno", idade:31},
  {usuario_id:3, nome:"Carla", idade:28},
  {usuario_id:4, nome:"Diego", idade:35},
  {usuario_id:5, nome:"Elisa", idade:22},
  {usuario_id:6, nome:"Felipe", idade:29},
  {usuario_id:7, nome:"Giovana", idade:33},
  {usuario_id:8, nome:"Heitor", idade:26},
  {usuario_id:9, nome:"Isabela", idade:30},
  {usuario_id:10, nome:"João", idade:27}
] AS x
MATCH (n:User {usuario_id: x.usuario_id})
SET n.nome = x.nome, n.idade = x.idade;

// 2) Artistas: nome e pais
UNWIND [
  {artista_id:1, nome:"Banda Horizonte", pais:"Brasil"},
  {artista_id:2, nome:"Aurora Urbana", pais:"Brasil"},
  {artista_id:3, nome:"Maré Elétrica", pais:"Brasil"},
  {artista_id:4, nome:"The Blue Signals", pais:"Reino Unido"},
  {artista_id:5, nome:"Luna Prado", pais:"Brasil"},
  {artista_id:6, nome:"Ritmo Solar", pais:"Brasil"},
  {artista_id:7, nome:"Northern Lights", pais:"Canadá"},
  {artista_id:8, nome:"Vozes da Serra", pais:"Brasil"}
] AS x
MATCH (n:Artist {artista_id: x.artista_id})
SET n.nome = x.nome, n.pais = x.pais;

// 3) Musicas: titulo e ano de lancamento
UNWIND [
  {musica_id:1, titulo:"Céu de Neon", ano_lancamento:2023},
  {musica_id:2, titulo:"Depois da Chuva", ano_lancamento:2021},
  {musica_id:3, titulo:"Mapa do Sol", ano_lancamento:2019},
  {musica_id:4, titulo:"Perto do Mar", ano_lancamento:2017},
  {musica_id:5, titulo:"Cidade em Movimento", ano_lancamento:2024},
  {musica_id:6, titulo:"Sinais", ano_lancamento:2022},
  {musica_id:7, titulo:"Vento Norte", ano_lancamento:2020},
  {musica_id:8, titulo:"Entre Estações", ano_lancamento:2018},
  {musica_id:9, titulo:"No Mesmo Lugar", ano_lancamento:2016},
  {musica_id:10, titulo:"Luzes da Avenida", ano_lancamento:2023},
  {musica_id:11, titulo:"Pequenas Revoluções", ano_lancamento:2021},
  {musica_id:12, titulo:"Horizonte Azul", ano_lancamento:2019},
  {musica_id:13, titulo:"Dança das Horas", ano_lancamento:2017},
  {musica_id:14, titulo:"Ruas Vazias", ano_lancamento:2024},
  {musica_id:15, titulo:"Frequência Lunar", ano_lancamento:2022},
  {musica_id:16, titulo:"Coração de Papel", ano_lancamento:2020},
  {musica_id:17, titulo:"Som da Montanha", ano_lancamento:2018},
  {musica_id:18, titulo:"Último Trem", ano_lancamento:2016},
  {musica_id:19, titulo:"O Dia Vai Nascer", ano_lancamento:2023},
  {musica_id:20, titulo:"Casa Aberta", ano_lancamento:2021}
] AS x
MATCH (n:Music {musica_id: x.musica_id})
SET n.titulo = x.titulo, n.ano_lancamento = x.ano_lancamento;

// 4) Compositores: nome
UNWIND [
  {compositor_id:1, nome:"Marina Costa"},
  {compositor_id:2, nome:"Rafael Nunes"},
  {compositor_id:3, nome:"Caio Martins"},
  {compositor_id:4, nome:"Lívia Rocha"},
  {compositor_id:5, nome:"Pedro Azevedo"},
  {compositor_id:6, nome:"Sofia Almeida"}
] AS x
MATCH (n:Composer {compositor_id: x.compositor_id})
SET n.nome = x.nome;

// 5) Audicoes: nota e data no relacionamento OUVIU
UNWIND [
  {usuario_id:1, musica_id:1, nota:4, data_audicao:"2026-01-03"},
  {usuario_id:1, musica_id:2, nota:5, data_audicao:"2026-01-04"},
  {usuario_id:1, musica_id:3, nota:3, data_audicao:"2026-01-05"},
  {usuario_id:1, musica_id:17, nota:5, data_audicao:"2026-01-06"},
  {usuario_id:2, musica_id:1, nota:5, data_audicao:"2026-01-04"},
  {usuario_id:2, musica_id:5, nota:3, data_audicao:"2026-01-05"},
  {usuario_id:2, musica_id:6, nota:5, data_audicao:"2026-01-06"},
  {usuario_id:2, musica_id:19, nota:4, data_audicao:"2026-01-07"},
  {usuario_id:3, musica_id:3, nota:3, data_audicao:"2026-01-05"},
  {usuario_id:3, musica_id:4, nota:5, data_audicao:"2026-01-06"},
  {usuario_id:3, musica_id:9, nota:4, data_audicao:"2026-01-07"},
  {usuario_id:3, musica_id:10, nota:5, data_audicao:"2026-01-08"},
  {usuario_id:4, musica_id:5, nota:5, data_audicao:"2026-01-06"},
  {usuario_id:4, musica_id:6, nota:4, data_audicao:"2026-01-07"},
  {usuario_id:4, musica_id:11, nota:5, data_audicao:"2026-01-08"},
  {usuario_id:4, musica_id:20, nota:3, data_audicao:"2026-01-09"},
  {usuario_id:5, musica_id:7, nota:4, data_audicao:"2026-01-07"},
  {usuario_id:5, musica_id:8, nota:5, data_audicao:"2026-01-08"},
  {usuario_id:5, musica_id:13, nota:3, data_audicao:"2026-01-09"},
  {usuario_id:5, musica_id:14, nota:5, data_audicao:"2026-01-10"},
  {usuario_id:6, musica_id:1, nota:5, data_audicao:"2026-01-08"},
  {usuario_id:6, musica_id:2, nota:3, data_audicao:"2026-01-09"},
  {usuario_id:6, musica_id:16, nota:5, data_audicao:"2026-01-10"},
  {usuario_id:6, musica_id:17, nota:4, data_audicao:"2026-01-11"},
  {usuario_id:7, musica_id:9, nota:3, data_audicao:"2026-01-09"},
  {usuario_id:7, musica_id:10, nota:5, data_audicao:"2026-01-10"},
  {usuario_id:7, musica_id:11, nota:4, data_audicao:"2026-01-11"},
  {usuario_id:7, musica_id:12, nota:5, data_audicao:"2026-01-12"},
  {usuario_id:8, musica_id:7, nota:5, data_audicao:"2026-01-10"},
  {usuario_id:8, musica_id:8, nota:4, data_audicao:"2026-01-11"},
  {usuario_id:8, musica_id:13, nota:5, data_audicao:"2026-01-12"},
  {usuario_id:8, musica_id:15, nota:3, data_audicao:"2026-01-13"},
  {usuario_id:9, musica_id:3, nota:4, data_audicao:"2026-01-11"},
  {usuario_id:9, musica_id:4, nota:5, data_audicao:"2026-01-12"},
  {usuario_id:9, musica_id:16, nota:3, data_audicao:"2026-01-13"},
  {usuario_id:9, musica_id:20, nota:5, data_audicao:"2026-01-14"},
  {usuario_id:10, musica_id:5, nota:5, data_audicao:"2026-01-12"},
  {usuario_id:10, musica_id:6, nota:3, data_audicao:"2026-01-13"},
  {usuario_id:10, musica_id:11, nota:5, data_audicao:"2026-01-14"},
  {usuario_id:10, musica_id:19, nota:4, data_audicao:"2026-01-15"}
] AS x
MATCH (:User {usuario_id: x.usuario_id})-[r:OUVIU]->(:Music {musica_id: x.musica_id})
SET r.nota = x.nota, r.data_audicao = date(x.data_audicao);
