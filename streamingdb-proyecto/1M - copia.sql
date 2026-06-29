-- Mostrar los índices de la tabla reproduce
SELECT indexname, indexdef 
FROM pg_indexes 
WHERE tablename = 'reproduce';


-- ============================================================
-- VOLUMEN 1M - CONSULTA 1: Top 10 contenidos más vistos
-- SIN ÍNDICES (ESTA ES LA QUE DEBES GRABAR EN EL VIDEO)
-- ============================================================

EXPLAIN ANALYZE
SELECT c.titulo, COUNT(r.perfil_id) AS reproducciones
FROM contenido c
LEFT JOIN reproduce r ON c.contenido_id = r.contenido_id
GROUP BY c.titulo
ORDER BY reproducciones DESC
LIMIT 10;

-- ============================================================
-- VOLUMEN 1M - CONSULTA 2: Usuarios en riesgo de churn
-- SIN ÍNDICES (ESTA ES LA QUE DEBES GRABAR EN EL VIDEO)
-- ============================================================

EXPLAIN ANALYZE
SELECT u.usuario_id, u.email, MAX(r.fecha_hora) AS ultima_reproduccion
FROM usuario u
LEFT JOIN perfil p ON u.usuario_id = p.usuario_id
LEFT JOIN reproduce r ON p.perfil_id = r.perfil_id
GROUP BY u.usuario_id, u.email
HAVING MAX(r.fecha_hora) < CURRENT_DATE - INTERVAL '30 days'
   OR MAX(r.fecha_hora) IS NULL;

-- ============================================================
-- VOLUMEN 1M - CONSULTA 3: Calificación promedio por género
-- SIN ÍNDICES (ESTA ES LA QUE DEBES GRABAR EN EL VIDEO)
-- ============================================================

EXPLAIN ANALYZE
SELECT g.nombre, AVG(v.valoracion) AS promedio
FROM genero g
JOIN contenido_genero cg ON g.genero_id = cg.genero_id
JOIN valora v ON cg.contenido_id = v.contenido_id
GROUP BY g.nombre
ORDER BY promedio DESC;

-- ============================================================
-- VOLUMEN 1M - CONSULTA 1: Top 10 contenidos más vistos
-- CON ÍNDICES (ESTA ES LA QUE DEBES GRABAR EN EL VIDEO)
-- ============================================================

EXPLAIN ANALYZE
SELECT c.titulo, COUNT(r.perfil_id) AS reproducciones
FROM contenido c
LEFT JOIN reproduce r ON c.contenido_id = r.contenido_id
GROUP BY c.titulo
ORDER BY reproducciones DESC
LIMIT 10;

-- ============================================================
-- VOLUMEN 1M - CONSULTA 2: Usuarios en riesgo de churn
-- CON ÍNDICES (ESTA ES LA QUE DEBES GRABAR EN EL VIDEO)
-- ============================================================

EXPLAIN ANALYZE
SELECT u.usuario_id, u.email, MAX(r.fecha_hora) AS ultima_reproduccion
FROM usuario u
LEFT JOIN perfil p ON u.usuario_id = p.usuario_id
LEFT JOIN reproduce r ON p.perfil_id = r.perfil_id
GROUP BY u.usuario_id, u.email
HAVING MAX(r.fecha_hora) < CURRENT_DATE - INTERVAL '30 days'
   OR MAX(r.fecha_hora) IS NULL;

-- ============================================================
-- VOLUMEN 1M - CONSULTA 3: Calificación promedio por género
-- CON ÍNDICES (ESTA ES LA QUE DEBES GRABAR EN EL VIDEO)
-- ============================================================

EXPLAIN ANALYZE
SELECT g.nombre, AVG(v.valoracion) AS promedio
FROM genero g
JOIN contenido_genero cg ON g.genero_id = cg.genero_id
JOIN valora v ON cg.contenido_id = v.contenido_id
GROUP BY g.nombre
ORDER BY promedio DESC;