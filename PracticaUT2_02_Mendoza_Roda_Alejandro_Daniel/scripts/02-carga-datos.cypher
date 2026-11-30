// Carga idempotente con MERGE, en sentencias cortas (ejecutar una a una)

UNWIND [["ALE-01","Gluten"],["ALE-02","Lactosa"],["ALE-03","Huevo"]] AS x
MERGE (a:Alergeno {id: x[0]}) SET a.nombre = x[1];

UNWIND [["COC-01","Italiana"],["COC-02","Española"]] AS x
MERGE (c:Cocina {id: x[0]}) SET c.nombre = x[1];

UNWIND [["ING-01","Harina"],["ING-02","Huevo"],["ING-03","Leche"],["ING-04","Tomate"],
        ["ING-05","Queso"],["ING-06","Pasta"],["ING-07","Aceite"],["ING-08","Patata"],
        ["ING-09","Cebolla"],["ING-10","Arroz"]] AS x
MERGE (i:Ingrediente {id: x[0]}) SET i.nombre = x[1];

UNWIND [["REC-01","Tortilla de patatas",30,"media","COC-02"],
        ["REC-02","Pasta al pomodoro",25,"facil","COC-01"],
        ["REC-03","Pizza margarita",45,"media","COC-01"],
        ["REC-04","Arroz con tomate",30,"facil","COC-02"]] AS x
MERGE (r:Receta {id: x[0]})
SET r.nombre = x[1], r.minutos = x[2], r.dificultad = x[3]
WITH r, x
MATCH (c:Cocina {id: x[4]})
MERGE (r)-[:ES_DE]->(c);

UNWIND [["USR-01","Ana"],["USR-02","Luis"]] AS x
MERGE (u:Usuario {id: x[0]}) SET u.nombre = x[1], u.pais = "ES";

// Ingrediente -> Alérgeno
UNWIND [["ING-01","ALE-01"],["ING-06","ALE-01"],["ING-02","ALE-03"],
        ["ING-03","ALE-02"],["ING-05","ALE-02"]] AS p
MATCH (i:Ingrediente {id: p[0]}), (a:Alergeno {id: p[1]})
MERGE (i)-[:CONTIENE]->(a);

// Receta -> Ingrediente (gramos)
UNWIND [["REC-01","ING-02",300],["REC-01","ING-08",500],["REC-01","ING-09",100],["REC-01","ING-07",50],
        ["REC-02","ING-06",200],["REC-02","ING-04",300],["REC-02","ING-07",30],["REC-02","ING-05",40],
        ["REC-03","ING-01",250],["REC-03","ING-04",150],["REC-03","ING-05",150],["REC-03","ING-07",20],
        ["REC-04","ING-10",200],["REC-04","ING-04",300],["REC-04","ING-09",80],["REC-04","ING-07",30]] AS p
MATCH (r:Receta {id: p[0]}), (i:Ingrediente {id: p[1]})
MERGE (r)-[u:USA]->(i) SET u.cantidad_g = p[2];

// Usuario -> Alérgeno
UNWIND [["USR-01","ALE-01"],["USR-02","ALE-02"]] AS p
MATCH (u:Usuario {id: p[0]}), (a:Alergeno {id: p[1]})
MERGE (u)-[:ALERGICO_A]->(a);

// Usuario -> Ingrediente (despensa)
UNWIND [["USR-01","ING-02"],["USR-01","ING-04"],["USR-01","ING-07"],["USR-01","ING-09"],
        ["USR-01","ING-10"],["USR-02","ING-04"],["USR-02","ING-06"],["USR-02","ING-07"]] AS p
MATCH (u:Usuario {id: p[0]}), (i:Ingrediente {id: p[1]})
MERGE (u)-[:TIENE_EN_CASA]->(i);

// Usuario -> Receta (historial)
UNWIND [["USR-01","REC-04",3],["USR-01","REC-01",2],["USR-02","REC-02",4]] AS p
MATCH (u:Usuario {id: p[0]}), (r:Receta {id: p[1]})
MERGE (u)-[h:HA_COCINADO]->(r) SET h.veces = p[2];

// Comprobación: 21 nodos y 38 relaciones
MATCH (n) RETURN count(n) AS nodos;
MATCH ()-[r]->() RETURN count(r) AS relaciones;
