-- Crear tabla temporal con 1,000 registros
DROP TABLE IF EXISTS reproduce_1k;
CREATE TABLE reproduce_1k AS 
SELECT * FROM reproduce LIMIT 1000;

-- ============================================================
-- VOLUMEN 1K - CONSULTA 1: Top 10 contenidos más vistos
-- SIN ÍNDICES
-- ============================================================

EXPLAIN ANALYZE
SELECT c.titulo, COUNT(r.perfil_id) AS reproducciones
FROM contenido c
LEFT JOIN reproduce_1k r ON c.contenido_id = r.contenido_id
GROUP BY c.titulo
ORDER BY reproducciones DESC
LIMIT 10;

-- ============================================================
-- VOLUMEN 1K - CONSULTA 2: Usuarios en riesgo de churn
-- SIN ÍNDICES
-- ============================================================

EXPLAIN ANALYZE
SELECT u.usuario_id, u.email, MAX(r.fecha_hora) AS ultima_reproduccion
FROM usuario u
LEFT JOIN perfil p ON u.usuario_id = p.usuario_id
LEFT JOIN reproduce_1k r ON p.perfil_id = r.perfil_id
GROUP BY u.usuario_id, u.email
HAVING MAX(r.fecha_hora) < CURRENT_DATE - INTERVAL '30 days'
   OR MAX(r.fecha_hora) IS NULL;

-- ============================================================
-- VOLUMEN 1K - CONSULTA 3: Calificación promedio por género
-- SIN ÍNDICES
-- ============================================================

EXPLAIN ANALYZE
SELECT g.nombre, AVG(v.valoracion) AS promedio
FROM genero g
JOIN contenido_genero cg ON g.genero_id = cg.genero_id
JOIN valora v ON cg.contenido_id = v.contenido_id
GROUP BY g.nombre
ORDER BY promedio DESC;


-- ============================================================
-- VOLUMEN 1K - CONSULTA 1: Top 10 contenidos más vistos
-- CON ÍNDICES
-- ============================================================

-- Primero creamos los índices (si no existen)
CREATE INDEX IF NOT EXISTS idx_reproduce_contenido ON reproduce (contenido_id);
CREATE INDEX IF NOT EXISTS idx_reproduce_fecha ON reproduce (fecha_hora);

EXPLAIN ANALYZE
SELECT c.titulo, COUNT(r.perfil_id) AS reproducciones
FROM contenido c
LEFT JOIN reproduce_1k r ON c.contenido_id = r.contenido_id
GROUP BY c.titulo
ORDER BY reproducciones DESC
LIMIT 10;

-- ============================================================
-- VOLUMEN 1K - CONSULTA 2: Usuarios en riesgo de churn
-- CON ÍNDICES
-- ============================================================

-- Crear índices para la Consulta 2
CREATE INDEX IF NOT EXISTS idx_reproduce_perfil ON reproduce (perfil_id);
CREATE INDEX IF NOT EXISTS idx_usuario_email ON usuario (email);

EXPLAIN ANALYZE
SELECT u.usuario_id, u.email, MAX(r.fecha_hora) AS ultima_reproduccion
FROM usuario u
LEFT JOIN perfil p ON u.usuario_id = p.usuario_id
LEFT JOIN reproduce_1k r ON p.perfil_id = r.perfil_id
GROUP BY u.usuario_id, u.email
HAVING MAX(r.fecha_hora) < CURRENT_DATE - INTERVAL '30 days'
   OR MAX(r.fecha_hora) IS NULL;

-- ============================================================
-- VOLUMEN 1K - CONSULTA 3: Calificación promedio por género
-- CON ÍNDICES
-- ============================================================

-- Crear índices para la Consulta 3
CREATE INDEX IF NOT EXISTS idx_valora_contenido ON valora (contenido_id);
CREATE INDEX IF NOT EXISTS idx_contenido_genero_genero ON contenido_genero (genero_id);

EXPLAIN ANALYZE
SELECT g.nombre, AVG(v.valoracion) AS promedio
FROM genero g
JOIN contenido_genero cg ON g.genero_id = cg.genero_id
JOIN valora v ON cg.contenido_id = v.contenido_id
GROUP BY g.nombre
ORDER BY promedio DESC;