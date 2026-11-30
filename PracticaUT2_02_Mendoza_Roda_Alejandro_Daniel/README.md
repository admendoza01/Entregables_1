# <span style="color: blue;">Práctica 02: Diseño de base de datos de grafos con Neo4j <spain>

| | |
|---|---|
| **Alumno/a** | Mendoza Roda Alejandro Daniel |
| **Módulo / Unidad** | UT2 – base de datos de grafos con Neo4j |
| **Escenario elegido** | SaborSeguro – red de recetas, ingredientes y alérgenos |
| **Versión de Neo4j** | 2026.10.1 |
| **Fecha** | 7 de noviembre de 2026 |

## 1. Resumen del escenario

**SaborSeguro** es una aplicación en la que cada persona indica sus alergias y los ingredientes que tiene en casa. La aplicación responde a dos preguntas: qué puede cocinar de forma segura y qué le falta para cada receta. La exclusión de alérgenos es estricta: una receta que contenga, aunque sea de forma indirecta a través de un ingrediente, un alérgeno al que el usuario es alérgico nunca se recomienda.

**Actores**
- **Usuario:** declara alergias, indica su despensa y consulta recetas seguras.
- **Editor de contenido:** da de alta recetas, ingredientes y los alérgenos de cada ingrediente.
- **Analista:** estudia qué ingredientes y alérgenos son más frecuentes en el catálogo.
- **Motor de recomendación:** calcula las recetas seguras ordenadas por los ingredientes que faltan.


**Modelo.** Cinco etiquetas (`:Receta`, `:Ingrediente`, `:Alergeno`, `:Cocina`, `:Usuario`) y seis relaciones (`USA`, `CONTIENE`, `ES_DE`, `TIENE_EN_CASA`, `ALERGICO_A`, `HA_COCINADO`). El diagrama y las justificaciones están en `docs/modelo.md`.

**Preguntas de negocio que resuelve**
1. Ingredientes y cantidades de una receta.
2. Alérgenos de una receta, incluso los indirectos.
3. Recetas que un usuario puede cocinar sin ningún alérgeno que le afecte.
4. De esas, las que requieren menos ingredientes por comprar.
5. Recetas parecidas por ingredientes compartidos.
6. Camino más corto entre una receta y un alérgeno.


**Datos.** Dataset sintético: 21 nodos y 38 relaciones. No se usan datos personales reales ni credenciales.

**Privacidad (RGPD).** Las alergias son datos de salud: solo se guardan con consentimiento explícito y, al darse de baja, se aplica `DETACH DELETE` sobre el usuario sin borrar el catálogo.


## 2. Instrucciones para ejecutar

1. Abre Neo4j Browser e inicia sesión con el usuario `neo4j` y tu contraseña.
2. Comprueba la conexión:
   ```cypher
   RETURN "Neo4j listo para SaborSeguro" AS estado;
   ```
3. Parte de una **base de datos limpia** y ejecuta los scripts **en este orden**, copiando y ejecutando **una sentencia cada vez** (las sentencias son cortas a propósito para no agotar la memoria de Neo4j):

| Orden | Script | Qué hace | Comprobación |
|---|---|---|---|
| 1 | `scripts/01-restricciones-indices.cypher` | Restricciones de unicidad e índices | `SHOW CONSTRAINTS` (5) y `SHOW INDEXES` |
| 2 | `scripts/02-carga-datos.cypher` | Carga idempotente con `MERGE` | 21 nodos y 38 relaciones |
| 3 | `scripts/03-consultas-recorridos.cypher` | `PROFILE`, consultas y caminos | Ver `docs/evidencias` |
| 4 | `scripts/04-backup.md` | Copia, restauración, roles y cuándo no usar Neo4j | – |


## 3. Lecturas frente a escrituras

| Tipo | Operaciones |
|---|---|
| **Lecturas masivas (~95 %)** | Pantalla de inicio con recetas seguras para el usuario, ficha de receta con ingredientes y alérgenos, recetas similares y qué falta por comprar. |
| **Escrituras puntuales (~5 %)** | Alta de recetas e ingredientes, el usuario añade o quita ingredientes de su despensa, cambia sus alergias y registra que ha cocinado una receta (contador). |

## 4. Seguridad, privacidad, disponibilidad y crecimiento

- **Seguridad:** conexiones cifradas con TLS mediante el protocolo Bolt (`bolt+s://` o `neo4j+s://`). Cuentas de servicio diferenciadas: lectura para la API de la app y editor para el equipo de contenido. Ninguna credencial se guarda en el código.
- **Privacidad (RGPD):** las alergias son datos de salud (categoría especial). Solo se almacenan con consentimiento explícito, el usuario puede mantener su perfil y su despensa privados y, al darse de baja, se aplica `DETACH DELETE` sobre su nodo y sus relaciones personales sin borrar el catálogo (recetas, ingredientes y alérgenos). Los datos de esta práctica son sintéticos.
- **Disponibilidad:** clúster de Neo4j en alta disponibilidad con réplicas de lectura (replicación Raft): si cae una instancia, la app sigue consultando recetas. Copias programadas.
- **Crecimiento:** miles de recetas, miles de ingredientes y millones de usuarios. Para evitar supernodos («Aceite», «Gluten»), las consultas parten siempre del usuario o de la receta y usan el alérgeno o el ingrediente solo como filtro secundario.
