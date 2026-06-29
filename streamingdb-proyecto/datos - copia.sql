-- 3. DATOS BASE
INSERT INTO pais (nombre, codigo_iso, region) VALUES
('Perú', 'PER', 'Sudamérica'),
('Estados Unidos', 'USA', 'Norteamérica'),
('México', 'MEX', 'Norteamérica'),
('Argentina', 'ARG', 'Sudamérica'),
('Chile', 'CHL', 'Sudamérica'),
('Colombia', 'COL', 'Sudamérica'),
('Brasil', 'BRA', 'Sudamérica'),
('España', 'ESP', 'Europa'),
('Reino Unido', 'GBR', 'Europa'),
('Francia', 'FRA', 'Europa');

INSERT INTO plan (nombre, precio, calidad, max_dispositivos) VALUES
('Básico', 7.99, 'SD', 1),
('Estándar', 11.99, 'HD', 2),
('Premium', 15.99, '4K', 4),
('Ultra', 19.99, '8K', 6);

INSERT INTO genero (nombre, descripcion) VALUES
('Acción', 'Películas con escenas de acción'),
('Comedia', 'Películas humorísticas'),
('Drama', 'Películas con contenido dramático'),
('Ciencia Ficción', 'Películas de ciencia ficción'),
('Terror', 'Películas de terror'),
('Romance', 'Películas románticas'),
('Documental', 'Documentales'),
('Animación', 'Películas animadas'),
('Aventura', 'Películas de aventura'),
('Suspenso', 'Películas de suspenso');

INSERT INTO dispositivo (nombre, tipo, sistema_operativo) VALUES
('Samsung Smart TV', 'Smart TV', 'Tizen'),
('iPhone 15', 'Móvil', 'iOS'),
('iPad Pro', 'Tablet', 'iOS'),
('MacBook Pro', 'Laptop', 'macOS'),
('PlayStation 5', 'Console', 'PS5 OS'),
('Xbox Series X', 'Console', 'Xbox OS'),
('Google Pixel 8', 'Móvil', 'Android'),
('Samsung Galaxy S24', 'Móvil', 'Android'),
('LG OLED TV', 'Smart TV', 'WebOS'),
('Chromecast', 'PC', 'Google TV');

-- 4. USUARIOS Y PERFILES
DO $$
DECLARE
    i INTEGER;
    v_usuario_id INTEGER;
BEGIN
    FOR i IN 1..10000 LOOP
        INSERT INTO usuario (email, nombre, apellido, fecha_nacimiento, pais_id, plan_id)
        VALUES (
            'user' || i || '@gmail.com',
            (ARRAY['María','Juan','Ana','Carlos','Laura','Pedro','Sofía','Luis','Carmen','José'])[floor(random() * 10) + 1],
            (ARRAY['García','Martínez','López','Rodríguez','Pérez','González','Fernández','Torres'])[floor(random() * 8) + 1],
            CURRENT_DATE - (random() * 20000 + 7300) * INTERVAL '1 day',
            (SELECT pais_id FROM pais ORDER BY random() LIMIT 1),
            (SELECT plan_id FROM plan ORDER BY random() LIMIT 1)
        )
        RETURNING usuario_id INTO v_usuario_id;

        FOR j IN 1..(1 + floor(random() * 2)) LOOP
            INSERT INTO perfil (usuario_id, nombre, avatar_url)
            VALUES (
                v_usuario_id,
                'Perfil ' || j,
                'https://avatar.com/' || v_usuario_id || '_' || j
            );
        END LOOP;
    END LOOP;
END $$;

-- 5. CONTENIDOS
DO $$
DECLARE
    i INTEGER;
    v_tipo VARCHAR(20);
    v_contenido_id INTEGER;
    v_genero_id INTEGER;
    v_num_temporadas INTEGER;
    v_episodios INTEGER;
BEGIN
    FOR i IN 1..2000 LOOP
        v_tipo := CASE WHEN random() > 0.3 THEN 'PELICULA' ELSE 'SERIE' END;
        
        INSERT INTO contenido (titulo, sinopsis, anio_lanzamiento, duracion_minutos, tipo)
        VALUES (
            'Contenido ' || i,
            'Sinopsis del contenido ' || i,
            2000 + floor(random() * 24),
            CASE WHEN v_tipo = 'PELICULA' THEN 60 + floor(random() * 150) ELSE NULL END,
            v_tipo
        )
        RETURNING contenido_id INTO v_contenido_id;

        FOR g IN 1..(2 + floor(random() * 2)) LOOP
            SELECT genero_id INTO v_genero_id
            FROM genero
            WHERE genero_id NOT IN (SELECT genero_id FROM contenido_genero WHERE contenido_id = v_contenido_id)
            ORDER BY random()
            LIMIT 1;
            
            IF v_genero_id IS NOT NULL THEN
                INSERT INTO contenido_genero (contenido_id, genero_id)
                VALUES (v_contenido_id, v_genero_id);
            END IF;
        END LOOP;

        IF v_tipo = 'SERIE' THEN
            v_num_temporadas := 3 + floor(random() * 3);
            FOR t IN 1..v_num_temporadas LOOP
                INSERT INTO temporada (contenido_id, num_temporada, titulo, anio_lanzamiento)
                VALUES (
                    v_contenido_id,
                    t,
                    'Temporada ' || t,
                    2000 + t + floor(random() * 20)
                );
                
                v_episodios := 8 + floor(random() * 9);
                FOR e IN 1..v_episodios LOOP
                    INSERT INTO episodio (contenido_id, num_temporada, num_episodio, titulo, duracion_minutos, descripcion)
                    VALUES (
                        v_contenido_id,
                        t,
                        e,
                        'Episodio ' || e,
                        20 + floor(random() * 40),
                        'Descripción del episodio ' || e
                    );
                END LOOP;
            END LOOP;
        END IF;
    END LOOP;
END $$;

-- 6. PERSONAS Y ACTUACIONES
DO $$
DECLARE
    i INTEGER;
    v_persona_id INTEGER;
BEGIN
    FOR i IN 1..5000 LOOP
        INSERT INTO persona (nombre, apellido, fecha_nacimiento, nacionalidad)
        VALUES (
            (ARRAY['María','Juan','Ana','Carlos','Laura','Pedro','Sofía','Luis','Carmen','José','Miguel','Elena','Pablo','Lucía','Javier'])[floor(random() * 15) + 1],
            (ARRAY['García','Martínez','López','Rodríguez','Pérez','González','Fernández','Torres','Ramírez','Díaz'])[floor(random() * 10) + 1],
            CURRENT_DATE - (random() * 20000 + 7300) * INTERVAL '1 day',
            (ARRAY['Perú','USA','México','Argentina','Chile','Colombia','Brasil','España'])[floor(random() * 8) + 1]
        )
        RETURNING persona_id INTO v_persona_id;

        IF random() > 0.5 THEN
            INSERT INTO actua_contenido (contenido_id, persona_id, ac_rol)
            SELECT 
                contenido_id,
                v_persona_id,
                (ARRAY['Actor','Director','Guionista','Productor'])[floor(random() * 4) + 1]
            FROM contenido
            WHERE tipo = 'PELICULA'
            ORDER BY random()
            LIMIT (1 + floor(random() * 3));
        END IF;

        IF random() > 0.7 THEN
            INSERT INTO actua_episodio (contenido_id, num_temporada, num_episodio, persona_id, ae_rol)
            SELECT 
                contenido_id,
                num_temporada,
                num_episodio,
                v_persona_id,
                (ARRAY['Actor','Director','Guionista','Productor'])[floor(random() * 4) + 1]
            FROM episodio
            ORDER BY random()
            LIMIT (1 + floor(random() * 2));
        END IF;
    END LOOP;
END $$;

-- 7. REPRODUCCIONES (1,000,000) - CORREGIDO CON array_agg
WITH
perfiles AS (SELECT array_agg(perfil_id) AS ids FROM perfil),
contenidos AS (SELECT array_agg(contenido_id) AS ids FROM contenido),
dispositivos AS (SELECT array_agg(dispositivo_id) AS ids FROM dispositivo)
INSERT INTO reproduce (perfil_id, contenido_id, fecha_hora, duracion_segundos, progreso_porcentaje, dispositivo_id)
SELECT 
    perfiles.ids[floor(random() * array_length(perfiles.ids, 1) + 1)::int] AS perfil_id,
    contenidos.ids[floor(random() * array_length(contenidos.ids, 1) + 1)::int] AS contenido_id,
    NOW() - (random() * 730) * INTERVAL '1 day' AS fecha_hora,
    floor(random() * 7200 + 30)::int AS duracion_segundos,
    round((random() * 100)::numeric, 2) AS progreso_porcentaje,
    dispositivos.ids[floor(random() * array_length(dispositivos.ids, 1) + 1)::int] AS dispositivo_id
FROM generate_series(1, 1000000), perfiles, contenidos, dispositivos;

-- 8. VALORACIONES
INSERT INTO valora (perfil_id, contenido_id, valoracion, fecha_valoracion, comentario)
SELECT 
    perfil_id,
    contenido_id,
    (random() * 9 + 1)::SMALLINT,
    NOW() - (random() * 365) * INTERVAL '1 day',
    'Comentario de prueba'
FROM reproduce
ORDER BY random()
LIMIT 250000
ON CONFLICT (perfil_id, contenido_id) DO NOTHING;

-- 9. VERIFICACIÓN
SELECT 'PAIS' AS tabla, COUNT(*) AS registros FROM pais
UNION ALL SELECT 'PLAN', COUNT(*) FROM plan
UNION ALL SELECT 'GENERO', COUNT(*) FROM genero
UNION ALL SELECT 'DISPOSITIVO', COUNT(*) FROM dispositivo
UNION ALL SELECT 'USUARIO', COUNT(*) FROM usuario
UNION ALL SELECT 'PERFIL', COUNT(*) FROM perfil
UNION ALL SELECT 'CONTENIDO', COUNT(*) FROM contenido
UNION ALL SELECT 'TEMPORADA', COUNT(*) FROM temporada
UNION ALL SELECT 'EPISODIO', COUNT(*) FROM episodio
UNION ALL SELECT 'PERSONA', COUNT(*) FROM persona
UNION ALL SELECT 'REPRODUCE', COUNT(*) FROM reproduce
UNION ALL SELECT 'VALORA', COUNT(*) FROM valora
ORDER BY tabla;