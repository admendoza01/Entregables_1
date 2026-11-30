# Copia de seguridad, restauración y permisos

## Dump y restauración (Neo4j 5, en frío)
```bash
# En cypher-shell (base de sistema): STOP DATABASE neo4j;
mkdir -p /var/backups/neo4j/$(date +%F)
neo4j-admin database dump neo4j --to-path=/var/backups/neo4j/$(date +%F)/

# Restaurar
neo4j-admin database load neo4j --from-path=/var/backups/neo4j/AAAA-MM-DD/ --overwrite-destination=true
# En cypher-shell: START DATABASE neo4j;
```
En **Aura**: instantáneas automáticas y manuales desde la consola web; se restauran desde el mismo panel.

## Roles mínimos (RBAC; requiere Enterprise o Aura)
```cypher
CREATE USER app_saborseguro SET PASSWORD '<contraseña-segura>' CHANGE NOT REQUIRED;
GRANT ROLE reader TO app_saborseguro;
CREATE USER editor_catalogo SET PASSWORD '<contraseña-segura>' CHANGE NOT REQUIRED;
GRANT ROLE editor TO editor_catalogo;
```
Las contraseñas reales no se entregan ni se suben a repositorios.

## Cuándo NO usar Neo4j
- **Analítica agregada masiva** (calorías medias por cocina, vistas por usuario/mes sobre cientos de millones de eventos): mejor ClickHouse, Snowflake o DuckDB.
- **Telemetría y logs en tiempo real** (clics, aperturas, pings): mejor DynamoDB o Cassandra. Para fichas de receta con pasos y fotos, MongoDB.
