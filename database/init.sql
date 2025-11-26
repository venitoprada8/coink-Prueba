-- ============================================
-- Tabla de usuarios
-- ============================================
CREATE TABLE IF NOT EXISTS users (
    id SERIAL PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    telefono VARCHAR(15) NOT NULL UNIQUE,
    direccion VARCHAR(200) NOT NULL,
    fecha_creacion TIMESTAMP NOT NULL DEFAULT NOW(),
    fecha_actualizacion TIMESTAMP
);



CREATE OR REPLACE FUNCTION sp_get_all_users()
RETURNS TABLE (
    id INT,
    nombre VARCHAR,
    telefono VARCHAR,
    direccion VARCHAR,
    fechacreacion TIMESTAMP
) AS $$
BEGIN
    RETURN QUERY
    SELECT
        u.id,
        u.nombre,
        u.telefono,
        u.direccion,
        u.fecha_creacion
    FROM users u
    ORDER BY u.id;
END;
$$ LANGUAGE plpgsql;


CREATE OR REPLACE FUNCTION sp_create_user(
    p_nombre VARCHAR,
    p_telefono VARCHAR,
    p_direccion VARCHAR,
    p_fecha_creacion TIMESTAMP WITH TIME ZONE
)
RETURNS INT AS $$
DECLARE
    v_id INT;
BEGIN
    -- Validar que el teléfono no exista
    IF EXISTS (SELECT 1 FROM users WHERE telefono = p_telefono) THEN
        RAISE EXCEPTION 'El teléfono % ya existe', p_telefono;
    END IF;

    INSERT INTO users (nombre, telefono, direccion, fecha_creacion)
    VALUES (p_nombre, p_telefono, p_direccion, p_fecha_creacion)
    RETURNING id INTO v_id;

    RETURN v_id;
END;
$$ LANGUAGE plpgsql;




INSERT INTO users (nombre, telefono, direccion, fecha_creacion)
VALUES
    ('venancio prada', '+573221234567', 'Calle 123 #45-67, Bogotá', NOW())
ON CONFLICT (telefono) DO NOTHING;



CREATE TABLE IF NOT EXISTS pais (
    id_pais         SERIAL PRIMARY KEY,
    codigo_iso2     CHAR(2) NOT NULL UNIQUE,     -- Ej: CO, US
    codigo_iso3     CHAR(3) NOT NULL UNIQUE,     -- Ej: COL, USA
    codigo_numerico SMALLINT NOT NULL UNIQUE,    -- Ej: 170 para Colombia
    nombre          VARCHAR(150) NOT NULL UNIQUE
);

CREATE INDEX IF NOT EXISTS idx_pais_codigo_iso2 ON pais(codigo_iso2);
CREATE INDEX IF NOT EXISTS idx_pais_codigo_iso3 ON pais(codigo_iso3);


CREATE TABLE IF NOT EXISTS departamento (
    id_departamento SERIAL PRIMARY KEY,
    id_pais         INT NOT NULL,
    codigo_dane     VARCHAR(5) NOT NULL,         -- Código administrativo (ej: 05 para Antioquia)
    nombre          VARCHAR(150) NOT NULL,

    FOREIGN KEY (id_pais) REFERENCES pais(id_pais) ON DELETE RESTRICT,
    CONSTRAINT uk_pais_codigo_dane UNIQUE (id_pais, codigo_dane)
);

CREATE INDEX IF NOT EXISTS idx_departamento_nombre ON departamento(nombre);


CREATE TABLE IF NOT EXISTS municipio (
    id_municipio    SERIAL PRIMARY KEY,
    id_departamento INT NOT NULL,
    codigo_dane     VARCHAR(5) NOT NULL,         -- Código DANE completo (ej: 05001)
    nombre          VARCHAR(150) NOT NULL,

    FOREIGN KEY (id_departamento) REFERENCES departamento(id_departamento) ON DELETE RESTRICT,
    CONSTRAINT uk_departamento_codigo_dane UNIQUE (id_departamento, codigo_dane)
);

CREATE INDEX IF NOT EXISTS idx_municipio_nombre ON municipio(nombre);

INSERT INTO pais (codigo_iso2, codigo_iso3, codigo_numerico, nombre)
VALUES ('CO', 'COL', 170, 'Colombia')
ON CONFLICT (codigo_iso2) DO NOTHING;

INSERT INTO departamento (id_pais, codigo_dane, nombre)
VALUES (1, '05', 'Antioquia')
ON CONFLICT ON CONSTRAINT uk_pais_codigo_dane DO NOTHING;

INSERT INTO municipio (id_departamento, codigo_dane, nombre)
VALUES (1, '05001', 'Medellín')
ON CONFLICT ON CONSTRAINT uk_departamento_codigo_dane DO NOTHING;
