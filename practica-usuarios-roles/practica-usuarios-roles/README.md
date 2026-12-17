# Práctica: Usuarios, roles y permisos en PostgreSQL y MongoDB

Materia: Gestión de Seguridad y Fundamentos de Base de Datos
Alumna: Katherine Arana Hernández 


## Estructura
- `scripts/`: comandos SQL y de MongoDB usados
- `capturas/`: evidencias de cada paso
- `actividades/`: Actividad 4 (protección de datos)

## Parte 1. PostgreSQL: base `basepostgre` (RBAC)
Script: [`scripts/postgres_basepostgre.sql`](scripts/postgres_basepostgre.sql)

1. Contenedor creado y corriendo

   ![Contenedor](capturas/02-contenedor.png)

2. Base, tabla y 8 clientes

   ![Tabla](capturas/03-tabla-clientes.png)

3. Roles y usuarios creados

   ![Roles](capturas/04-roles.png)

4. `userlectura`: puede leer y no puede insertar

   ![Lectura](capturas/05-userlectura.png)

5. `usereditor`: inserta y ahora hay 10 clientes

   ![Editor](capturas/06-usereditor.png)

6. Privilegios de la tabla (`\dp cliente`)

   ![dp](capturas/07-dp-cliente.png)

## Parte 2. Actividad 2: tres roles en PostgreSQL y MongoDB
Scripts: [`postgres_tienda_demo.sql`](scripts/postgres_tienda_demo.sql) y [`mongo_tienda_demo.js`](scripts/mongo_tienda_demo.js)

| Rol | Leer | Insertar | Actualizar | Borrar |
|---|---|---|---|---|
| lector_tienda | Sí | No | No | No |
| editor_tienda | Sí | Sí | Sí | No |
| admin_tienda | Sí | Sí | Sí | Sí |

### Evidencias PostgreSQL
![Roles y permisos](capturas/08-tienda-roles-permisos.png)

![Pruebas de los tres roles](capturas/09-11-tienda-pruebas.png)

### Evidencias MongoDB
![Contenedor Mongo](capturas/12-mongo-contenedor.png)

![Roles y usuarios](capturas/13-mongo-roles-usuarios.png)

![lector1](capturas/14-mongo-lector1.png)

![editor1 y admin1](capturas/15-16-mongo-editor-admin.png)

### Modelo de control de acceso en cada mecanismo
- **`GRANT` / `REVOKE` en PostgreSQL: DAC.** El dueño del objeto decide quién más accede y qué puede hacer.
- **Roles asignados a usuarios en PostgreSQL: RBAC.** Los permisos se dan al rol y los usuarios los heredan.
- **`createRole` / `createUser` en MongoDB: RBAC.** El usuario recibe roles y cada rol define acciones sobre recursos.
- MAC y ABAC no se usaron. Lo más cercano a ABAC en PostgreSQL sería Row-Level Security.

## Actividad 4
Archivo: [`actividades/Actividad_4_Proteccion_Datos.docx`](actividades/Actividad_4_Proteccion_Datos.docx)

## Nota
Las contraseñas son de práctica y solo viven en contenedores locales.
