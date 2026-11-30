# Modelo del grafo – SaborSeguro

```mermaid
graph LR
  U[Usuario] -- ALERGICO_A --> A[Alergeno]
  U -- TIENE_EN_CASA --> I[Ingrediente]
  U -- HA_COCINADO --> R[Receta]
  R -- USA --> I
  I -- CONTIENE --> A
  R -- ES_DE --> C[Cocina]
```

## Etiquetas (* = obligatoria)
| Etiqueta | Propiedades |
|---|---|
| :Receta | id*, nombre*, minutos, dificultad |
| :Ingrediente | id*, nombre* |
| :Alergeno | id*, nombre* |
| :Cocina | id*, nombre* |
| :Usuario | id*, nombre* (sin datos personales reales) |

## Relaciones
| Relación | Dirección | Propiedades |
|---|---|---|
| USA | Receta → Ingrediente | cantidad_g |
| CONTIENE | Ingrediente → Alergeno | – |
| ES_DE | Receta → Cocina | – |
| TIENE_EN_CASA | Usuario → Ingrediente | cantidad_g, desde |
| ALERGICO_A | Usuario → Alergeno | – |
| HA_COCINADO | Usuario → Receta | veces, primera_vez, ultima_vez |

## Nodo o propiedad
- **Alérgeno = nodo:** lo comparten muchos ingredientes; como texto habría erratas y no se podría recorrer del alérgeno a sus ingredientes.
- **Ingrediente = nodo:** une recetas y usuarios.
- **Cocina = nodo:** permite filtrar sin duplicar texto.
- **cantidad_g en la relación USA:** depende del par receta-ingrediente.
- **minutos y dificultad = propiedades:** valores simples que no se recorren.

## Identificadores y tipos
IDs de negocio String legibles (REC-01, ING-04, ALE-01) con restricción de unicidad. Números como Integer y fechas con `date()`.

## Límites y riesgos
- **Supernodos** («Aceite», «Gluten»): las consultas parten siempre del usuario o la receta; alérgeno e ingrediente solo como filtro; profundidad acotada (`*..6`).
- **No recomendado en grafo:** estadísticas masivas sobre todo el catálogo y textos largos (pasos de receta) en nodos muy recorridos.

## Requisitos
- **Seguridad:** TLS con Bolt (`neo4j+s://`), cuentas separadas (lectura para la API, editor para contenido), sin credenciales en el código.
- **RGPD:** las alergias son datos de salud (categoría especial): consentimiento explícito, perfil privado, baja con `DETACH DELETE` del usuario sin tocar el catálogo.
- **Disponibilidad:** clúster HA con réplicas de lectura (Raft) y copias programadas.
- **Crecimiento:** miles de recetas e ingredientes, millones de usuarios.
- **Lecturas / escrituras:** ~95 % lecturas (inicio, ficha, similares, qué falta); ~5 % escrituras (altas, despensa, alergias, contador de cocinado).

## Comparativa frente a SQL 
**Frente al modelo relacional (SQL)**: responder a «¿qué recetas puedo cocinar sin mis alérgenos y qué
me falta?» obliga a cruzar al menos 5 tablas (receta, receta_ingrediente, ingrediente,
ingrediente_alergeno, usuario_alergia, más la despensa) y a usar una subconsulta NOT EXISTS. Cada
JOIN añade coste y complejidad. En Neo4j, las relaciones ya están guardadas entre los nodos y la
consulta es un patrón de recorrido.
**Frente al modelo documental (MongoDB)**: si se incrustan los ingredientes y sus alérgenos dentro de
cada receta, el dato del alérgeno queda repetido en muchos documentos y cambiarlo exige actualizar
todos. Preguntar «qué recetas contienen gluten» o encontrar recetas relacionadas requiere $lookup y
$unwind, y se pierde la ventaja de los documentos.
