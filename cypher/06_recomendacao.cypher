// Recomendacao final: combina 3 sinais numa pontuacao so.
// Troque o 1 pelo usuario que quiser recomendar.
MATCH (u:User {usuario_id: 1})
CALL {
  WITH u
  // Sinal 1 - GENERO: generos que o usuario ouviu com nota >= 4 (peso 1)
  MATCH (u)-[o:OUVIU]->(:Music)-[:PERTENCE]->(g:Gener)
  WHERE o.nota >= 4
  WITH u, g, count(*) AS afinidade
  MATCH (g)<-[:PERTENCE]-(rec:Music)
  WHERE NOT (u)-[:OUVIU]->(rec)
  RETURN rec, sum(afinidade) * 1.0 AS pontos, 'genero' AS motivo

  UNION ALL

  WITH u
  // Sinal 2 - ARTISTAS PARECIDOS: artistas que ele curte ou segue (peso 3 x similaridade)
  MATCH (u)-[:GOSTA|SEGUE]->(a:Artist)-[s:SIMILAR]-(sim:Artist)
  WHERE NOT (u)-[:GOSTA|SEGUE]->(sim)
  MATCH (sim)<-[:CANTADA]-(rec:Music)
  WHERE NOT (u)-[:OUVIU]->(rec)
  RETURN rec, max(s.similaridade) * 3.0 AS pontos, 'artistas' AS motivo

  UNION ALL

  WITH u
  // Sinal 3 - USUARIOS PARECIDOS: quem gostou das mesmas musicas (peso 1 x musicas em comum)
  MATCH (u)-[o1:OUVIU]->(m:Music)<-[o2:OUVIU]-(outro:User)
  WHERE o1.nota >= 4 AND o2.nota >= 4 AND outro <> u
  WITH u, outro, count(m) AS em_comum
  MATCH (outro)-[o3:OUVIU]->(rec:Music)
  WHERE o3.nota >= 4 AND NOT (u)-[:OUVIU]->(rec)
  RETURN rec, sum(em_comum) * 1.0 AS pontos, 'usuarios' AS motivo
}
RETURN rec.musica_id AS musica,
       rec.titulo AS titulo,
       round(sum(pontos), 2) AS pontuacao,
       collect(DISTINCT motivo) AS motivos
ORDER BY pontuacao DESC, musica
LIMIT 5;
