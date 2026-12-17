// Actividad 2: equivalente en MongoDB
// Contenedor: docker run --name mongo-practica -e MONGO_INITDB_ROOT_USERNAME=admin -e MONGO_INITDB_ROOT_PASSWORD=Admin123 -d mongo:7
// Entrar:     docker exec -it mongo-practica mongosh -u admin -p Admin123 --authenticationDatabase admin

use tienda_demo

db.clientes.insertMany([
  { nombre: "Ana Gómez", ciudad: "Culiacán" },
  { nombre: "Carlos López", ciudad: "Mazatlán" },
  { nombre: "María Rodríguez", ciudad: "Guasave" }
])

db.createRole({
  role: "lector_tienda",
  privileges: [{ resource: { db: "tienda_demo", collection: "clientes" }, actions: ["find"] }],
  roles: []
})

db.createRole({
  role: "editor_tienda",
  privileges: [{ resource: { db: "tienda_demo", collection: "clientes" }, actions: ["find", "insert", "update"] }],
  roles: []
})

db.createRole({
  role: "admin_tienda",
  privileges: [{ resource: { db: "tienda_demo", collection: "clientes" }, actions: ["find", "insert", "update", "remove"] }],
  roles: []
})

db.createUser({ user: "lector1", pwd: "lectura", roles: ["lector_tienda"] })
db.createUser({ user: "editor1", pwd: "edicion", roles: ["editor_tienda"] })
db.createUser({ user: "admin1", pwd: "administrador", roles: ["admin_tienda"] })

db.getUsers()

// Pruebas (mongosh -u <usuario> -p <clave> --authenticationDatabase tienda_demo tienda_demo):
// lector1: find() funciona; insertOne() -> not authorized
// editor1: insertOne() y updateOne() funcionan; deleteOne() -> not authorized
// admin1:  deleteOne() funciona
