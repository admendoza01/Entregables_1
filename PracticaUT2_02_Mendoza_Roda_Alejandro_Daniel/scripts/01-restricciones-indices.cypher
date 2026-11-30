// Restricciones de unicidad 
CREATE CONSTRAINT c_receta_id IF NOT EXISTS FOR (r:Receta) REQUIRE r.id IS UNIQUE;
CREATE CONSTRAINT c_ingrediente_id IF NOT EXISTS FOR (i:Ingrediente) REQUIRE i.id IS UNIQUE;
CREATE CONSTRAINT c_alergeno_id IF NOT EXISTS FOR (a:Alergeno) REQUIRE a.id IS UNIQUE;
CREATE CONSTRAINT c_cocina_id IF NOT EXISTS FOR (c:Cocina) REQUIRE c.id IS UNIQUE;
CREATE CONSTRAINT c_usuario_id IF NOT EXISTS FOR (u:Usuario) REQUIRE u.id IS UNIQUE;

// Índices secundarios (nodo de inicio de las búsquedas de la app)
CREATE INDEX idx_receta_nombre IF NOT EXISTS FOR (r:Receta) ON (r.nombre);
CREATE INDEX idx_ingrediente_nombre IF NOT EXISTS FOR (i:Ingrediente) ON (i.nombre);
CREATE INDEX idx_alergeno_nombre IF NOT EXISTS FOR (a:Alergeno) ON (a.nombre);

SHOW CONSTRAINTS;
SHOW INDEXES;
