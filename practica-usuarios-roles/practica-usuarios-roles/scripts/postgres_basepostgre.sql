-- Práctica 1: usuarios, roles y permisos en PostgreSQL (RBAC)
-- Contenedor: docker run --name postgres-practica -e POSTGRES_PASSWORD=clave1928 -d postgres:16
-- Entrar:     docker exec -it postgres-practica psql -U postgres

CREATE DATABASE basepostgre;
\c basepostgre

CREATE TABLE cliente (
 id SERIAL PRIMARY KEY,
 nombre VARCHAR(30) NOT NULL,
 ciudad VARCHAR(30) NOT NULL,
 edad INT
);

INSERT INTO cliente (nombre, ciudad, edad) VALUES
('Ana Gómez', 'Ciudad de México', 28),
('Carlos López', 'Guadalajara', 34),
('María Rodríguez', 'Monterrey', 22),
('Juan Martínez', 'Puebla', 45),
('Laura Hernández', 'Querétaro', 31),
('Pedro Sánchez', 'Mérida', 29),
('Sofia Torres', 'Tijuana', 38),
('Diego Flores', 'León', 26);

-- Rol de consulta (sin LOGIN) y su usuario
CREATE ROLE consulta;
GRANT CONNECT ON DATABASE basepostgre TO consulta;
GRANT USAGE ON SCHEMA public TO consulta;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO consulta;
CREATE USER userlectura WITH PASSWORD 'leer123';
GRANT consulta TO userlectura;

-- Rol de edición (sin LOGIN) y su usuario
CREATE ROLE editor;
GRANT CONNECT ON DATABASE basepostgre TO editor;
GRANT USAGE ON SCHEMA public TO editor;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO editor;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO editor;
CREATE USER usereditor WITH PASSWORD 'Editor123';
GRANT editor TO usereditor;

-- Pruebas (ejecutar conectado como cada usuario):
-- userlectura:  SELECT * FROM cliente;  (funciona)
--               INSERT INTO cliente (nombre, ciudad, edad) VALUES ('Juan Perez','Guasave', 55);  (permission denied)
-- usereditor:   INSERT INTO cliente (nombre, ciudad, edad) VALUES ('Alma Rodriguez', 'Nayarit', 60), ('Alejandro Bojorquez', 'Mazatlan', 32);
--               SELECT * FROM cliente;  (10 filas)
--               \dp cliente
