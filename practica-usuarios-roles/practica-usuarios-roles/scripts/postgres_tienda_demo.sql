-- Actividad 2: tres roles con distinto nivel de privilegio sobre clientes (PostgreSQL)
-- Ejecutar como administrador: docker exec -it postgres-practica psql -U postgres

CREATE DATABASE tienda_demo;
\c tienda_demo

CREATE TABLE clientes (
 id SERIAL PRIMARY KEY,
 nombre VARCHAR(30) NOT NULL,
 ciudad VARCHAR(30) NOT NULL
);

INSERT INTO clientes (nombre, ciudad) VALUES
('Ana Gómez', 'Culiacán'),
('Carlos López', 'Mazatlán'),
('María Rodríguez', 'Guasave');

-- Lector: solo SELECT
CREATE ROLE lector_tienda WITH LOGIN PASSWORD 'Lectura1';
GRANT CONNECT ON DATABASE tienda_demo TO lector_tienda;
GRANT USAGE ON SCHEMA public TO lector_tienda;
GRANT SELECT ON clientes TO lector_tienda;

-- Editor: SELECT, INSERT, UPDATE (sin DELETE)
CREATE ROLE editor_tienda WITH LOGIN PASSWORD 'Modificar1';
GRANT CONNECT ON DATABASE tienda_demo TO editor_tienda;
GRANT USAGE ON SCHEMA public TO editor_tienda;
GRANT SELECT, INSERT, UPDATE ON clientes TO editor_tienda;
GRANT USAGE, SELECT ON SEQUENCE clientes_id_seq TO editor_tienda;

-- Admin: todos los privilegios sobre clientes
CREATE ROLE admin_tienda WITH LOGIN PASSWORD 'Admin1';
GRANT CONNECT ON DATABASE tienda_demo TO admin_tienda;
GRANT USAGE ON SCHEMA public TO admin_tienda;
GRANT ALL PRIVILEGES ON clientes TO admin_tienda;
GRANT USAGE, SELECT ON SEQUENCE clientes_id_seq TO admin_tienda;

\du
\dp clientes

-- Pruebas (conectado como cada rol: psql -U <rol> -d tienda_demo):
-- lector_tienda: SELECT funciona; INSERT -> permission denied
-- editor_tienda: INSERT y UPDATE funcionan; DELETE -> permission denied
-- admin_tienda:  DELETE funciona
