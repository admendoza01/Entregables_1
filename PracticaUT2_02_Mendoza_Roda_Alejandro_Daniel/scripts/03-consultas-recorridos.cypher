// ---- Evidencia de índice (PROFILE) ----
PROFILE MATCH (r:Receta {nombre: "Pizza margarita"}) RETURN r.id, r.minutos;

// ---- P1 / 1 salto: ficha de receta con ingredientes y alérgenos ----
MATCH (r:Receta {nombre: "Pizza margarita"})-[u:USA]->(i:Ingrediente)
OPTIONAL MATCH (i)-[:CONTIENE]->(a:Alergeno)
RETURN i.nombre AS ingrediente, u.cantidad_g AS gramos, collect(a.nombre) AS alergenos
ORDER BY gramos DESC;

// ---- P2 / 2 saltos: alérgenos de una receta (indirectos) ----
MATCH (:Receta {nombre: "Pizza margarita"})-[:USA]->(:Ingrediente)-[:CONTIENE]->(a:Alergeno)
RETURN DISTINCT a.nombre AS alergeno;

// ---- P5 / afinidad: recetas parecidas por ingredientes compartidos ----
MATCH (:Receta {nombre: "Pizza margarita"})-[:USA]->(i)<-[:USA]-(o:Receta)
RETURN o.nombre AS parecida, collect(i.nombre) AS en_comun, count(i) AS total
ORDER BY total DESC;

// ---- P3 y P4 / recomendación: recetas seguras y qué falta (usuaria Ana) ----
MATCH (u:Usuario {id: "USR-01"})
MATCH (r:Receta)-[:USA]->(i:Ingrediente)
WHERE NOT EXISTS { (u)-[:ALERGICO_A]->(:Alergeno)<-[:CONTIENE]-(:Ingrediente)<-[:USA]-(r) }
OPTIONAL MATCH (u)-[t:TIENE_EN_CASA]->(i)
RETURN r.nombre AS receta, count(i) AS totales, count(t) AS los_tiene, count(i) - count(t) AS faltan
ORDER BY faltan, receta;

// ---- P7 / ciclos de recetas por ingredientes distintos ----
MATCH (r1:Receta)-[:USA]->(i1)<-[:USA]-(r2:Receta)
WHERE r1.id < r2.id
MATCH (r2)-[:USA]->(i2)<-[:USA]-(r3:Receta)
WHERE r2.id < r3.id AND i2 <> i1
MATCH (r3)-[:USA]->(i3)<-[:USA]-(r1)
WHERE i3 <> i1 AND i3 <> i2
RETURN DISTINCT r1.nombre AS receta_1, r2.nombre AS receta_2, r3.nombre AS receta_3;

// ---- P6 / camino más corto receta -> alérgeno ----
MATCH p = shortestPath((:Receta {nombre: "Tortilla de patatas"})-[:USA|CONTIENE*..6]-(:Alergeno {nombre: "Gluten"}))
RETURN [n IN nodes(p) | coalesce(n.nombre, n.id)] AS cadena, length(p) AS saltos;

// ---- P8 / escritura transaccional: registrar que se ha cocinado ----
:param usuarioId => "USR-01";
:param recetaId => "REC-04";
MATCH (u:Usuario {id: $usuarioId}), (r:Receta {id: $recetaId})
MERGE (u)-[h:HA_COCINADO]->(r)
ON CREATE SET h.veces = 1, h.primera_vez = date()
ON MATCH SET h.veces = h.veces + 1, h.ultima_vez = date()
RETURN u.nombre AS usuario, r.nombre AS receta, h.veces AS veces;

// ---- Operación básica: actualizar la despensa ----
:param ingId => "ING-08";
:param cantidad => 1000;
MATCH (u:Usuario {id: $usuarioId}), (i:Ingrediente {id: $ingId})
MERGE (u)-[t:TIENE_EN_CASA]->(i)
ON CREATE SET t.desde = date()
SET t.cantidad_g = $cantidad
RETURN u.nombre AS usuario, i.nombre AS ingrediente, t.cantidad_g AS gramos;
