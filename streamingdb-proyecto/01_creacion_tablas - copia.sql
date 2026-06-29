-- DROP SCHEMA public;

CREATE SCHEMA public AUTHORIZATION pg_database_owner;

COMMENT ON SCHEMA public IS 'standard public schema';

-- DROP SEQUENCE public.contenido_contenido_id_seq;

CREATE SEQUENCE public.contenido_contenido_id_seq
	INCREMENT BY 1
	MINVALUE 1
	MAXVALUE 2147483647
	START 1
	CACHE 1
	NO CYCLE;
-- DROP SEQUENCE public.dispositivo_dispositivo_id_seq;

CREATE SEQUENCE public.dispositivo_dispositivo_id_seq
	INCREMENT BY 1
	MINVALUE 1
	MAXVALUE 2147483647
	START 1
	CACHE 1
	NO CYCLE;
-- DROP SEQUENCE public.genero_genero_id_seq;

CREATE SEQUENCE public.genero_genero_id_seq
	INCREMENT BY 1
	MINVALUE 1
	MAXVALUE 2147483647
	START 1
	CACHE 1
	NO CYCLE;
-- DROP SEQUENCE public.historial_pagos_pago_id_seq;

CREATE SEQUENCE public.historial_pagos_pago_id_seq
	INCREMENT BY 1
	MINVALUE 1
	MAXVALUE 2147483647
	START 1
	CACHE 1
	NO CYCLE;
-- DROP SEQUENCE public.metodo_pago_metodo_pago_id_seq;

CREATE SEQUENCE public.metodo_pago_metodo_pago_id_seq
	INCREMENT BY 1
	MINVALUE 1
	MAXVALUE 2147483647
	START 1
	CACHE 1
	NO CYCLE;
-- DROP SEQUENCE public.pais_pais_id_seq;

CREATE SEQUENCE public.pais_pais_id_seq
	INCREMENT BY 1
	MINVALUE 1
	MAXVALUE 2147483647
	START 1
	CACHE 1
	NO CYCLE;
-- DROP SEQUENCE public.perfil_perfil_id_seq;

CREATE SEQUENCE public.perfil_perfil_id_seq
	INCREMENT BY 1
	MINVALUE 1
	MAXVALUE 2147483647
	START 1
	CACHE 1
	NO CYCLE;
-- DROP SEQUENCE public.persona_persona_id_seq;

CREATE SEQUENCE public.persona_persona_id_seq
	INCREMENT BY 1
	MINVALUE 1
	MAXVALUE 2147483647
	START 1
	CACHE 1
	NO CYCLE;
-- DROP SEQUENCE public.plan_plan_id_seq;

CREATE SEQUENCE public.plan_plan_id_seq
	INCREMENT BY 1
	MINVALUE 1
	MAXVALUE 2147483647
	START 1
	CACHE 1
	NO CYCLE;
-- DROP SEQUENCE public.suscripcion_suscripcion_id_seq;

CREATE SEQUENCE public.suscripcion_suscripcion_id_seq
	INCREMENT BY 1
	MINVALUE 1
	MAXVALUE 2147483647
	START 1
	CACHE 1
	NO CYCLE;
-- DROP SEQUENCE public.usuario_usuario_id_seq;

CREATE SEQUENCE public.usuario_usuario_id_seq
	INCREMENT BY 1
	MINVALUE 1
	MAXVALUE 2147483647
	START 1
	CACHE 1
	NO CYCLE;-- public.contenido definition

-- Drop table

-- DROP TABLE public.contenido;

CREATE TABLE public.contenido (
	contenido_id serial4 NOT NULL,
	titulo varchar(200) NOT NULL,
	sinopsis text NULL,
	anio_lanzamiento int4 NULL,
	duracion_minutos int4 NULL,
	tipo varchar(20) NULL,
	CONSTRAINT contenido_anio_lanzamiento_check CHECK ((anio_lanzamiento >= 1888)),
	CONSTRAINT contenido_duracion_minutos_check CHECK ((duracion_minutos > 0)),
	CONSTRAINT contenido_pkey PRIMARY KEY (contenido_id),
	CONSTRAINT contenido_tipo_check CHECK (((tipo)::text = ANY ((ARRAY['PELICULA'::character varying, 'SERIE'::character varying])::text[])))
);


-- public.dispositivo definition

-- Drop table

-- DROP TABLE public.dispositivo;

CREATE TABLE public.dispositivo (
	dispositivo_id serial4 NOT NULL,
	nombre varchar(50) NOT NULL,
	tipo varchar(30) NULL,
	sistema_operativo varchar(50) NULL,
	CONSTRAINT dispositivo_pkey PRIMARY KEY (dispositivo_id),
	CONSTRAINT dispositivo_tipo_check CHECK (((tipo)::text = ANY ((ARRAY['Smart TV'::character varying, 'Móvil'::character varying, 'Tablet'::character varying, 'Laptop'::character varying, 'Console'::character varying, 'PC'::character varying])::text[])))
);


-- public.genero definition

-- Drop table

-- DROP TABLE public.genero;

CREATE TABLE public.genero (
	genero_id serial4 NOT NULL,
	nombre varchar(50) NOT NULL,
	descripcion text NULL,
	CONSTRAINT genero_nombre_key UNIQUE (nombre),
	CONSTRAINT genero_pkey PRIMARY KEY (genero_id)
);


-- public.pais definition

-- Drop table

-- DROP TABLE public.pais;

CREATE TABLE public.pais (
	pais_id serial4 NOT NULL,
	nombre varchar(100) NOT NULL,
	codigo_iso varchar(3) NOT NULL,
	region varchar(50) NULL,
	CONSTRAINT pais_codigo_iso_key UNIQUE (codigo_iso),
	CONSTRAINT pais_pkey PRIMARY KEY (pais_id)
);


-- public.persona definition

-- Drop table

-- DROP TABLE public.persona;

CREATE TABLE public.persona (
	persona_id serial4 NOT NULL,
	nombre varchar(100) NOT NULL,
	apellido varchar(100) NOT NULL,
	fecha_nacimiento date NULL,
	nacionalidad varchar(50) NULL,
	CONSTRAINT persona_pkey PRIMARY KEY (persona_id)
);


-- public."plan" definition

-- Drop table

-- DROP TABLE public."plan";

CREATE TABLE public."plan" (
	plan_id serial4 NOT NULL,
	nombre varchar(50) NOT NULL,
	precio numeric(10, 2) NOT NULL,
	calidad varchar(20) NULL,
	max_dispositivos int4 DEFAULT 1 NULL,
	CONSTRAINT plan_calidad_check CHECK (((calidad)::text = ANY ((ARRAY['SD'::character varying, 'HD'::character varying, 'FULL HD'::character varying, '4K'::character varying, '8K'::character varying])::text[]))),
	CONSTRAINT plan_pkey PRIMARY KEY (plan_id),
	CONSTRAINT plan_precio_check CHECK ((precio >= (0)::numeric))
);


-- public.actua_contenido definition

-- Drop table

-- DROP TABLE public.actua_contenido;

CREATE TABLE public.actua_contenido (
	contenido_id int4 NOT NULL,
	persona_id int4 NOT NULL,
	ac_rol varchar(50) NOT NULL,
	CONSTRAINT actua_contenido_ac_rol_check CHECK (((ac_rol)::text = ANY ((ARRAY['Actor'::character varying, 'Director'::character varying, 'Guionista'::character varying, 'Productor'::character varying])::text[]))),
	CONSTRAINT actua_contenido_pkey PRIMARY KEY (contenido_id, persona_id, ac_rol),
	CONSTRAINT actua_contenido_contenido_id_fkey FOREIGN KEY (contenido_id) REFERENCES public.contenido(contenido_id),
	CONSTRAINT actua_contenido_persona_id_fkey FOREIGN KEY (persona_id) REFERENCES public.persona(persona_id)
);


-- public.contenido_genero definition

-- Drop table

-- DROP TABLE public.contenido_genero;

CREATE TABLE public.contenido_genero (
	contenido_id int4 NOT NULL,
	genero_id int4 NOT NULL,
	CONSTRAINT contenido_genero_pkey PRIMARY KEY (contenido_id, genero_id),
	CONSTRAINT contenido_genero_contenido_id_fkey FOREIGN KEY (contenido_id) REFERENCES public.contenido(contenido_id),
	CONSTRAINT contenido_genero_genero_id_fkey FOREIGN KEY (genero_id) REFERENCES public.genero(genero_id)
);
CREATE INDEX idx_contenido_genero_genero ON public.contenido_genero USING btree (genero_id);


-- public.temporada definition

-- Drop table

-- DROP TABLE public.temporada;

CREATE TABLE public.temporada (
	contenido_id int4 NOT NULL,
	num_temporada int4 NOT NULL,
	titulo varchar(100) NULL,
	anio_lanzamiento int4 NULL,
	CONSTRAINT temporada_num_temporada_check CHECK ((num_temporada >= 1)),
	CONSTRAINT temporada_pkey PRIMARY KEY (contenido_id, num_temporada),
	CONSTRAINT temporada_contenido_id_fkey FOREIGN KEY (contenido_id) REFERENCES public.contenido(contenido_id) ON DELETE CASCADE
);


-- public.usuario definition

-- Drop table

-- DROP TABLE public.usuario;

CREATE TABLE public.usuario (
	usuario_id serial4 NOT NULL,
	email varchar(120) NOT NULL,
	nombre varchar(100) NOT NULL,
	apellido varchar(100) NOT NULL,
	fecha_registro timestamp DEFAULT CURRENT_TIMESTAMP NULL,
	fecha_nacimiento date NULL,
	pais_id int4 NOT NULL,
	plan_id int4 NOT NULL,
	CONSTRAINT usuario_email_key UNIQUE (email),
	CONSTRAINT usuario_pkey PRIMARY KEY (usuario_id),
	CONSTRAINT usuario_pais_id_fkey FOREIGN KEY (pais_id) REFERENCES public.pais(pais_id),
	CONSTRAINT usuario_plan_id_fkey FOREIGN KEY (plan_id) REFERENCES public."plan"(plan_id)
);
CREATE INDEX idx_usuario_email ON public.usuario USING btree (email);


-- public.episodio definition

-- Drop table

-- DROP TABLE public.episodio;

CREATE TABLE public.episodio (
	contenido_id int4 NOT NULL,
	num_temporada int4 NOT NULL,
	num_episodio int4 NOT NULL,
	titulo varchar(100) NOT NULL,
	duracion_minutos int4 NULL,
	descripcion text NULL,
	CONSTRAINT episodio_duracion_minutos_check CHECK ((duracion_minutos > 0)),
	CONSTRAINT episodio_num_episodio_check CHECK ((num_episodio >= 1)),
	CONSTRAINT episodio_pkey PRIMARY KEY (contenido_id, num_temporada, num_episodio),
	CONSTRAINT episodio_contenido_id_num_temporada_fkey FOREIGN KEY (contenido_id,num_temporada) REFERENCES public.temporada(contenido_id,num_temporada) ON DELETE CASCADE
);


-- public.perfil definition

-- Drop table

-- DROP TABLE public.perfil;

CREATE TABLE public.perfil (
	perfil_id serial4 NOT NULL,
	usuario_id int4 NOT NULL,
	nombre varchar(50) NOT NULL,
	avatar_url varchar(255) NULL,
	fecha_creacion timestamp DEFAULT CURRENT_TIMESTAMP NULL,
	CONSTRAINT perfil_pkey PRIMARY KEY (perfil_id),
	CONSTRAINT perfil_usuario_id_nombre_key UNIQUE (usuario_id, nombre),
	CONSTRAINT perfil_usuario_id_fkey FOREIGN KEY (usuario_id) REFERENCES public.usuario(usuario_id)
);


-- public.reproduce definition

-- Drop table

-- DROP TABLE public.reproduce;

CREATE TABLE public.reproduce (
	perfil_id int4 NOT NULL,
	contenido_id int4 NOT NULL,
	fecha_hora timestamp DEFAULT CURRENT_TIMESTAMP NOT NULL,
	duracion_segundos int4 NULL,
	progreso_porcentaje numeric(5, 2) NULL,
	dispositivo_id int4 NULL,
	episodio_contenido_id int4 NULL,
	episodio_num_temp int4 NULL,
	episodio_num_ep int4 NULL,
	CONSTRAINT reproduce_duracion_segundos_check CHECK ((duracion_segundos >= 0)),
	CONSTRAINT reproduce_pkey PRIMARY KEY (perfil_id, contenido_id, fecha_hora),
	CONSTRAINT reproduce_progreso_porcentaje_check CHECK (((progreso_porcentaje >= (0)::numeric) AND (progreso_porcentaje <= (100)::numeric))),
	CONSTRAINT reproduce_contenido_id_fkey FOREIGN KEY (contenido_id) REFERENCES public.contenido(contenido_id),
	CONSTRAINT reproduce_dispositivo_id_fkey FOREIGN KEY (dispositivo_id) REFERENCES public.dispositivo(dispositivo_id),
	CONSTRAINT reproduce_episodio_contenido_id_episodio_num_temp_episodio_fkey FOREIGN KEY (episodio_contenido_id,episodio_num_temp,episodio_num_ep) REFERENCES public.episodio(contenido_id,num_temporada,num_episodio),
	CONSTRAINT reproduce_perfil_id_fkey FOREIGN KEY (perfil_id) REFERENCES public.perfil(perfil_id) ON DELETE CASCADE
);
CREATE INDEX idx_reproduce_contenido ON public.reproduce USING btree (contenido_id);
CREATE INDEX idx_reproduce_fecha ON public.reproduce USING btree (fecha_hora);
CREATE INDEX idx_reproduce_perfil ON public.reproduce USING btree (perfil_id);


-- public.suscripcion definition

-- Drop table

-- DROP TABLE public.suscripcion;

CREATE TABLE public.suscripcion (
	suscripcion_id serial4 NOT NULL,
	usuario_id int4 NOT NULL,
	plan_id int4 NOT NULL,
	fecha_inicio timestamp DEFAULT CURRENT_TIMESTAMP NULL,
	fecha_fin timestamp NULL,
	estado varchar(20) NULL,
	CONSTRAINT suscripcion_estado_check CHECK (((estado)::text = ANY ((ARRAY['activa'::character varying, 'cancelada'::character varying, 'expirada'::character varying])::text[]))),
	CONSTRAINT suscripcion_pkey PRIMARY KEY (suscripcion_id),
	CONSTRAINT suscripcion_plan_id_fkey FOREIGN KEY (plan_id) REFERENCES public."plan"(plan_id),
	CONSTRAINT suscripcion_usuario_id_fkey FOREIGN KEY (usuario_id) REFERENCES public.usuario(usuario_id)
);


-- public.usa definition

-- Drop table

-- DROP TABLE public.usa;

CREATE TABLE public.usa (
	usuario_id int4 NOT NULL,
	dispositivo_id int4 NOT NULL,
	fecha_vinculacion timestamp DEFAULT CURRENT_TIMESTAMP NULL,
	CONSTRAINT usa_pkey PRIMARY KEY (usuario_id, dispositivo_id),
	CONSTRAINT usa_dispositivo_id_fkey FOREIGN KEY (dispositivo_id) REFERENCES public.dispositivo(dispositivo_id),
	CONSTRAINT usa_usuario_id_fkey FOREIGN KEY (usuario_id) REFERENCES public.usuario(usuario_id)
);


-- public.valora definition

-- Drop table

-- DROP TABLE public.valora;

CREATE TABLE public.valora (
	perfil_id int4 NOT NULL,
	contenido_id int4 NOT NULL,
	valoracion int2 NULL,
	fecha_valoracion timestamp DEFAULT CURRENT_TIMESTAMP NULL,
	comentario text NULL,
	CONSTRAINT valora_pkey PRIMARY KEY (perfil_id, contenido_id),
	CONSTRAINT valora_valoracion_check CHECK (((valoracion >= 1) AND (valoracion <= 10))),
	CONSTRAINT valora_contenido_id_fkey FOREIGN KEY (contenido_id) REFERENCES public.contenido(contenido_id),
	CONSTRAINT valora_perfil_id_fkey FOREIGN KEY (perfil_id) REFERENCES public.perfil(perfil_id) ON DELETE CASCADE
);
CREATE INDEX idx_valora_contenido ON public.valora USING btree (contenido_id);


-- public.actua_episodio definition

-- Drop table

-- DROP TABLE public.actua_episodio;

CREATE TABLE public.actua_episodio (
	contenido_id int4 NOT NULL,
	num_temporada int4 NOT NULL,
	num_episodio int4 NOT NULL,
	persona_id int4 NOT NULL,
	ae_rol varchar(50) NOT NULL,
	CONSTRAINT actua_episodio_ae_rol_check CHECK (((ae_rol)::text = ANY ((ARRAY['Actor'::character varying, 'Director'::character varying, 'Guionista'::character varying, 'Productor'::character varying])::text[]))),
	CONSTRAINT actua_episodio_pkey PRIMARY KEY (contenido_id, num_temporada, num_episodio, persona_id, ae_rol),
	CONSTRAINT actua_episodio_contenido_id_num_temporada_num_episodio_fkey FOREIGN KEY (contenido_id,num_temporada,num_episodio) REFERENCES public.episodio(contenido_id,num_temporada,num_episodio) ON DELETE CASCADE,
	CONSTRAINT actua_episodio_persona_id_fkey FOREIGN KEY (persona_id) REFERENCES public.persona(persona_id)
);


-- public.metodo_pago definition

-- Drop table

-- DROP TABLE public.metodo_pago;

CREATE TABLE public.metodo_pago (
	metodo_pago_id serial4 NOT NULL,
	suscripcion_id int4 NOT NULL,
	tipo varchar(20) NULL,
	fecha_expiracion date NULL,
	fecha_registro timestamp DEFAULT CURRENT_TIMESTAMP NULL,
	CONSTRAINT metodo_pago_pkey PRIMARY KEY (metodo_pago_id),
	CONSTRAINT metodo_pago_tipo_check CHECK (((tipo)::text = ANY ((ARRAY['tarjeta'::character varying, 'paypal'::character varying, 'transferencia'::character varying])::text[]))),
	CONSTRAINT metodo_pago_suscripcion_id_fkey FOREIGN KEY (suscripcion_id) REFERENCES public.suscripcion(suscripcion_id)
);


-- public.historial_pagos definition

-- Drop table

-- DROP TABLE public.historial_pagos;

CREATE TABLE public.historial_pagos (
	pago_id serial4 NOT NULL,
	suscripcion_id int4 NOT NULL,
	metodo_pago_id int4 NOT NULL,
	monto numeric(10, 2) NULL,
	fecha_pago timestamp DEFAULT CURRENT_TIMESTAMP NULL,
	estado varchar(20) NULL,
	CONSTRAINT historial_pagos_estado_check CHECK (((estado)::text = ANY ((ARRAY['exitoso'::character varying, 'fallido'::character varying, 'pendiente'::character varying])::text[]))),
	CONSTRAINT historial_pagos_monto_check CHECK ((monto >= (0)::numeric)),
	CONSTRAINT historial_pagos_pkey PRIMARY KEY (pago_id),
	CONSTRAINT historial_pagos_metodo_pago_id_fkey FOREIGN KEY (metodo_pago_id) REFERENCES public.metodo_pago(metodo_pago_id),
	CONSTRAINT historial_pagos_suscripcion_id_fkey FOREIGN KEY (suscripcion_id) REFERENCES public.suscripcion(suscripcion_id)
);

-- Drop table

-- DROP TABLE public.actua_contenido;

CREATE TABLE public.actua_contenido (
	contenido_id int4 NOT NULL,
	persona_id int4 NOT NULL,
	ac_rol varchar(50) NOT NULL,
	CONSTRAINT actua_contenido_ac_rol_check CHECK (((ac_rol)::text = ANY ((ARRAY['Actor'::character varying, 'Director'::character varying, 'Guionista'::character varying, 'Productor'::character varying])::text[]))),
	CONSTRAINT actua_contenido_pkey PRIMARY KEY (contenido_id, persona_id, ac_rol),
	CONSTRAINT actua_contenido_contenido_id_fkey FOREIGN KEY (contenido_id) REFERENCES public.contenido(contenido_id),
	CONSTRAINT actua_contenido_persona_id_fkey FOREIGN KEY (persona_id) REFERENCES public.persona(persona_id)
);

-- Drop table

-- DROP TABLE public.actua_episodio;

CREATE TABLE public.actua_episodio (
	contenido_id int4 NOT NULL,
	num_temporada int4 NOT NULL,
	num_episodio int4 NOT NULL,
	persona_id int4 NOT NULL,
	ae_rol varchar(50) NOT NULL,
	CONSTRAINT actua_episodio_ae_rol_check CHECK (((ae_rol)::text = ANY ((ARRAY['Actor'::character varying, 'Director'::character varying, 'Guionista'::character varying, 'Productor'::character varying])::text[]))),
	CONSTRAINT actua_episodio_pkey PRIMARY KEY (contenido_id, num_temporada, num_episodio, persona_id, ae_rol),
	CONSTRAINT actua_episodio_contenido_id_num_temporada_num_episodio_fkey FOREIGN KEY (contenido_id,num_temporada,num_episodio) REFERENCES public.episodio(contenido_id,num_temporada,num_episodio) ON DELETE CASCADE,
	CONSTRAINT actua_episodio_persona_id_fkey FOREIGN KEY (persona_id) REFERENCES public.persona(persona_id)
);

-- Drop table

-- DROP TABLE public.contenido;

CREATE TABLE public.contenido (
	contenido_id serial4 NOT NULL,
	titulo varchar(200) NOT NULL,
	sinopsis text NULL,
	anio_lanzamiento int4 NULL,
	duracion_minutos int4 NULL,
	tipo varchar(20) NULL,
	CONSTRAINT contenido_anio_lanzamiento_check CHECK ((anio_lanzamiento >= 1888)),
	CONSTRAINT contenido_duracion_minutos_check CHECK ((duracion_minutos > 0)),
	CONSTRAINT contenido_pkey PRIMARY KEY (contenido_id),
	CONSTRAINT contenido_tipo_check CHECK (((tipo)::text = ANY ((ARRAY['PELICULA'::character varying, 'SERIE'::character varying])::text[])))
);

-- Drop table

-- DROP TABLE public.contenido_genero;

CREATE TABLE public.contenido_genero (
	contenido_id int4 NOT NULL,
	genero_id int4 NOT NULL,
	CONSTRAINT contenido_genero_pkey PRIMARY KEY (contenido_id, genero_id),
	CONSTRAINT contenido_genero_contenido_id_fkey FOREIGN KEY (contenido_id) REFERENCES public.contenido(contenido_id),
	CONSTRAINT contenido_genero_genero_id_fkey FOREIGN KEY (genero_id) REFERENCES public.genero(genero_id)
);
CREATE INDEX idx_contenido_genero_genero ON public.contenido_genero USING btree (genero_id);

-- Drop table

-- DROP TABLE public.dispositivo;

CREATE TABLE public.dispositivo (
	dispositivo_id serial4 NOT NULL,
	nombre varchar(50) NOT NULL,
	tipo varchar(30) NULL,
	sistema_operativo varchar(50) NULL,
	CONSTRAINT dispositivo_pkey PRIMARY KEY (dispositivo_id),
	CONSTRAINT dispositivo_tipo_check CHECK (((tipo)::text = ANY ((ARRAY['Smart TV'::character varying, 'Móvil'::character varying, 'Tablet'::character varying, 'Laptop'::character varying, 'Console'::character varying, 'PC'::character varying])::text[])))
);

-- Drop table

-- DROP TABLE public.episodio;

CREATE TABLE public.episodio (
	contenido_id int4 NOT NULL,
	num_temporada int4 NOT NULL,
	num_episodio int4 NOT NULL,
	titulo varchar(100) NOT NULL,
	duracion_minutos int4 NULL,
	descripcion text NULL,
	CONSTRAINT episodio_duracion_minutos_check CHECK ((duracion_minutos > 0)),
	CONSTRAINT episodio_num_episodio_check CHECK ((num_episodio >= 1)),
	CONSTRAINT episodio_pkey PRIMARY KEY (contenido_id, num_temporada, num_episodio),
	CONSTRAINT episodio_contenido_id_num_temporada_fkey FOREIGN KEY (contenido_id,num_temporada) REFERENCES public.temporada(contenido_id,num_temporada) ON DELETE CASCADE
);

-- Drop table

-- DROP TABLE public.genero;

CREATE TABLE public.genero (
	genero_id serial4 NOT NULL,
	nombre varchar(50) NOT NULL,
	descripcion text NULL,
	CONSTRAINT genero_nombre_key UNIQUE (nombre),
	CONSTRAINT genero_pkey PRIMARY KEY (genero_id)
);

-- Drop table

-- DROP TABLE public.historial_pagos;

CREATE TABLE public.historial_pagos (
	pago_id serial4 NOT NULL,
	suscripcion_id int4 NOT NULL,
	metodo_pago_id int4 NOT NULL,
	monto numeric(10, 2) NULL,
	fecha_pago timestamp DEFAULT CURRENT_TIMESTAMP NULL,
	estado varchar(20) NULL,
	CONSTRAINT historial_pagos_estado_check CHECK (((estado)::text = ANY ((ARRAY['exitoso'::character varying, 'fallido'::character varying, 'pendiente'::character varying])::text[]))),
	CONSTRAINT historial_pagos_monto_check CHECK ((monto >= (0)::numeric)),
	CONSTRAINT historial_pagos_pkey PRIMARY KEY (pago_id),
	CONSTRAINT historial_pagos_metodo_pago_id_fkey FOREIGN KEY (metodo_pago_id) REFERENCES public.metodo_pago(metodo_pago_id),
	CONSTRAINT historial_pagos_suscripcion_id_fkey FOREIGN KEY (suscripcion_id) REFERENCES public.suscripcion(suscripcion_id)
);

-- Drop table

-- DROP TABLE public.metodo_pago;

CREATE TABLE public.metodo_pago (
	metodo_pago_id serial4 NOT NULL,
	suscripcion_id int4 NOT NULL,
	tipo varchar(20) NULL,
	fecha_expiracion date NULL,
	fecha_registro timestamp DEFAULT CURRENT_TIMESTAMP NULL,
	CONSTRAINT metodo_pago_pkey PRIMARY KEY (metodo_pago_id),
	CONSTRAINT metodo_pago_tipo_check CHECK (((tipo)::text = ANY ((ARRAY['tarjeta'::character varying, 'paypal'::character varying, 'transferencia'::character varying])::text[]))),
	CONSTRAINT metodo_pago_suscripcion_id_fkey FOREIGN KEY (suscripcion_id) REFERENCES public.suscripcion(suscripcion_id)
);

-- Drop table

-- DROP TABLE public.pais;

CREATE TABLE public.pais (
	pais_id serial4 NOT NULL,
	nombre varchar(100) NOT NULL,
	codigo_iso varchar(3) NOT NULL,
	region varchar(50) NULL,
	CONSTRAINT pais_codigo_iso_key UNIQUE (codigo_iso),
	CONSTRAINT pais_pkey PRIMARY KEY (pais_id)
);

-- Drop table

-- DROP TABLE public.perfil;

CREATE TABLE public.perfil (
	perfil_id serial4 NOT NULL,
	usuario_id int4 NOT NULL,
	nombre varchar(50) NOT NULL,
	avatar_url varchar(255) NULL,
	fecha_creacion timestamp DEFAULT CURRENT_TIMESTAMP NULL,
	CONSTRAINT perfil_pkey PRIMARY KEY (perfil_id),
	CONSTRAINT perfil_usuario_id_nombre_key UNIQUE (usuario_id, nombre),
	CONSTRAINT perfil_usuario_id_fkey FOREIGN KEY (usuario_id) REFERENCES public.usuario(usuario_id)
);

-- Drop table

-- DROP TABLE public.persona;

CREATE TABLE public.persona (
	persona_id serial4 NOT NULL,
	nombre varchar(100) NOT NULL,
	apellido varchar(100) NOT NULL,
	fecha_nacimiento date NULL,
	nacionalidad varchar(50) NULL,
	CONSTRAINT persona_pkey PRIMARY KEY (persona_id)
);

-- Drop table

-- DROP TABLE public."plan";

CREATE TABLE public."plan" (
	plan_id serial4 NOT NULL,
	nombre varchar(50) NOT NULL,
	precio numeric(10, 2) NOT NULL,
	calidad varchar(20) NULL,
	max_dispositivos int4 DEFAULT 1 NULL,
	CONSTRAINT plan_calidad_check CHECK (((calidad)::text = ANY ((ARRAY['SD'::character varying, 'HD'::character varying, 'FULL HD'::character varying, '4K'::character varying, '8K'::character varying])::text[]))),
	CONSTRAINT plan_pkey PRIMARY KEY (plan_id),
	CONSTRAINT plan_precio_check CHECK ((precio >= (0)::numeric))
);

-- Drop table

-- DROP TABLE public.reproduce;

CREATE TABLE public.reproduce (
	perfil_id int4 NOT NULL,
	contenido_id int4 NOT NULL,
	fecha_hora timestamp DEFAULT CURRENT_TIMESTAMP NOT NULL,
	duracion_segundos int4 NULL,
	progreso_porcentaje numeric(5, 2) NULL,
	dispositivo_id int4 NULL,
	episodio_contenido_id int4 NULL,
	episodio_num_temp int4 NULL,
	episodio_num_ep int4 NULL,
	CONSTRAINT reproduce_duracion_segundos_check CHECK ((duracion_segundos >= 0)),
	CONSTRAINT reproduce_pkey PRIMARY KEY (perfil_id, contenido_id, fecha_hora),
	CONSTRAINT reproduce_progreso_porcentaje_check CHECK (((progreso_porcentaje >= (0)::numeric) AND (progreso_porcentaje <= (100)::numeric))),
	CONSTRAINT reproduce_contenido_id_fkey FOREIGN KEY (contenido_id) REFERENCES public.contenido(contenido_id),
	CONSTRAINT reproduce_dispositivo_id_fkey FOREIGN KEY (dispositivo_id) REFERENCES public.dispositivo(dispositivo_id),
	CONSTRAINT reproduce_episodio_contenido_id_episodio_num_temp_episodio_fkey FOREIGN KEY (episodio_contenido_id,episodio_num_temp,episodio_num_ep) REFERENCES public.episodio(contenido_id,num_temporada,num_episodio),
	CONSTRAINT reproduce_perfil_id_fkey FOREIGN KEY (perfil_id) REFERENCES public.perfil(perfil_id) ON DELETE CASCADE
);
CREATE INDEX idx_reproduce_contenido ON public.reproduce USING btree (contenido_id);
CREATE INDEX idx_reproduce_fecha ON public.reproduce USING btree (fecha_hora);
CREATE INDEX idx_reproduce_perfil ON public.reproduce USING btree (perfil_id);

-- Drop table

-- DROP TABLE public.suscripcion;

CREATE TABLE public.suscripcion (
	suscripcion_id serial4 NOT NULL,
	usuario_id int4 NOT NULL,
	plan_id int4 NOT NULL,
	fecha_inicio timestamp DEFAULT CURRENT_TIMESTAMP NULL,
	fecha_fin timestamp NULL,
	estado varchar(20) NULL,
	CONSTRAINT suscripcion_estado_check CHECK (((estado)::text = ANY ((ARRAY['activa'::character varying, 'cancelada'::character varying, 'expirada'::character varying])::text[]))),
	CONSTRAINT suscripcion_pkey PRIMARY KEY (suscripcion_id),
	CONSTRAINT suscripcion_plan_id_fkey FOREIGN KEY (plan_id) REFERENCES public."plan"(plan_id),
	CONSTRAINT suscripcion_usuario_id_fkey FOREIGN KEY (usuario_id) REFERENCES public.usuario(usuario_id)
);

-- Drop table

-- DROP TABLE public.temporada;

CREATE TABLE public.temporada (
	contenido_id int4 NOT NULL,
	num_temporada int4 NOT NULL,
	titulo varchar(100) NULL,
	anio_lanzamiento int4 NULL,
	CONSTRAINT temporada_num_temporada_check CHECK ((num_temporada >= 1)),
	CONSTRAINT temporada_pkey PRIMARY KEY (contenido_id, num_temporada),
	CONSTRAINT temporada_contenido_id_fkey FOREIGN KEY (contenido_id) REFERENCES public.contenido(contenido_id) ON DELETE CASCADE
);

-- Drop table

-- DROP TABLE public.usa;

CREATE TABLE public.usa (
	usuario_id int4 NOT NULL,
	dispositivo_id int4 NOT NULL,
	fecha_vinculacion timestamp DEFAULT CURRENT_TIMESTAMP NULL,
	CONSTRAINT usa_pkey PRIMARY KEY (usuario_id, dispositivo_id),
	CONSTRAINT usa_dispositivo_id_fkey FOREIGN KEY (dispositivo_id) REFERENCES public.dispositivo(dispositivo_id),
	CONSTRAINT usa_usuario_id_fkey FOREIGN KEY (usuario_id) REFERENCES public.usuario(usuario_id)
);

-- Drop table

-- DROP TABLE public.usuario;

CREATE TABLE public.usuario (
	usuario_id serial4 NOT NULL,
	email varchar(120) NOT NULL,
	nombre varchar(100) NOT NULL,
	apellido varchar(100) NOT NULL,
	fecha_registro timestamp DEFAULT CURRENT_TIMESTAMP NULL,
	fecha_nacimiento date NULL,
	pais_id int4 NOT NULL,
	plan_id int4 NOT NULL,
	CONSTRAINT usuario_email_key UNIQUE (email),
	CONSTRAINT usuario_pkey PRIMARY KEY (usuario_id),
	CONSTRAINT usuario_pais_id_fkey FOREIGN KEY (pais_id) REFERENCES public.pais(pais_id),
	CONSTRAINT usuario_plan_id_fkey FOREIGN KEY (plan_id) REFERENCES public."plan"(plan_id)
);
CREATE INDEX idx_usuario_email ON public.usuario USING btree (email);

-- Drop table

-- DROP TABLE public.valora;

CREATE TABLE public.valora (
	perfil_id int4 NOT NULL,
	contenido_id int4 NOT NULL,
	valoracion int2 NULL,
	fecha_valoracion timestamp DEFAULT CURRENT_TIMESTAMP NULL,
	comentario text NULL,
	CONSTRAINT valora_pkey PRIMARY KEY (perfil_id, contenido_id),
	CONSTRAINT valora_valoracion_check CHECK (((valoracion >= 1) AND (valoracion <= 10))),
	CONSTRAINT valora_contenido_id_fkey FOREIGN KEY (contenido_id) REFERENCES public.contenido(contenido_id),
	CONSTRAINT valora_perfil_id_fkey FOREIGN KEY (perfil_id) REFERENCES public.perfil(perfil_id) ON DELETE CASCADE
);
CREATE INDEX idx_valora_contenido ON public.valora USING btree (contenido_id);