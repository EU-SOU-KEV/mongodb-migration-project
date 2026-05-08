# MongoDB Distributed Migration Project

## Descripción

Proyecto académico orientado a la migración de una arquitectura monolítica relacional hacia una arquitectura distribuida basada en MongoDB.

El proyecto implementa estrategias de:

- Migración SQL → MongoDB
- Modelado NoSQL
- Replica Set
- Failover
- Alta disponibilidad
- Preparación para Sharding
- Dockerización

---

# Arquitectura del Proyecto

## Base Monolítica

Se implementó una base de datos relacional en MySQL compuesta por:

- usuarios
- productos
- pedidos
- detalle_pedidos
- pagos
- categorias

---

# Migración a MongoDB

La migración fue realizada hacia una estructura NoSQL utilizando:

- Embedding
- Documentos embebidos
- Desnormalización

---

# Tecnologías Utilizadas

- MySQL 8
- MongoDB 7
- Docker
- Docker Compose
- Windows Batch Scripts (.bat)

---

# Replica Set

Se configuró un Replica Set MongoDB compuesto por:

- mongo1
- mongo2
- mongo3

Con soporte para:

- replicación
- failover
- alta disponibilidad

---

# Sharding

Se implementó preparación para sharding mediante:

```javascript
db.pedidos.createIndex({ "usuario.correo": 1 })

- Replica Set MongoDB
- ETL Python
- Integración API REST
- Docker Compose
- Migración híbrida SQL → NoSQL