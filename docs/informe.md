# INFORME TÉCNICO
## Migración de Arquitectura Monolítica a MongoDB Distribuido

---

# 1. Introducción

El presente proyecto tiene como objetivo realizar la migración de una arquitectura monolítica basada en bases de datos relacionales hacia una arquitectura distribuida utilizando MongoDB.

La implementación busca demostrar estrategias modernas de escalabilidad, alta disponibilidad y distribución de datos mediante tecnologías NoSQL y contenedores Docker.

---

# 2. Objetivos

## Objetivo General

Diseñar e implementar una arquitectura distribuida basada en MongoDB a partir de una base de datos monolítica relacional.

## Objetivos Específicos

- Implementar una base de datos monolítica en MySQL.
- Migrar información hacia MongoDB.
- Aplicar modelado NoSQL mediante documentos embebidos.
- Configurar Replica Set para alta disponibilidad.
- Simular failover automático.
- Implementar preparación para sharding.
- Dockerizar toda la arquitectura.

---

# 3. Arquitectura Inicial Monolítica

La arquitectura inicial fue desarrollada en MySQL utilizando un modelo relacional compuesto por las siguientes tablas:

- usuarios
- productos
- pedidos
- detalle_pedidos
- pagos
- categorias

Este modelo centralizaba toda la información en una única instancia relacional.

---

# 4. Migración a MongoDB

La migración se realizó exportando información desde MySQL hacia archivos JSON para posteriormente importarlos en MongoDB.

Se utilizaron scripts batch automatizados para:

- exportación de datos
- transformación de estructura
- importación en MongoDB

---

# 5. Modelado NoSQL

Se implementó un modelo basado en documentos embebidos utilizando técnicas de desnormalización.

La colección pedidos fue diseñada incluyendo:

- información del usuario
- productos asociados
- información de pago

Todo dentro de un único documento MongoDB.

Esto permitió reducir joins y optimizar consultas.

---

# 6. Replica Set

Se configuró un Replica Set compuesto por tres nodos:

- mongo1
- mongo2
- mongo3

El Replica Set permitió:

- replicación automática
- sincronización entre nodos
- alta disponibilidad
- tolerancia a fallos

---

# 7. Prueba de Failover

Se realizó una prueba de failover deteniendo el nodo PRIMARY del Replica Set.

MongoDB seleccionó automáticamente un nuevo nodo PRIMARY garantizando continuidad operativa sin intervención manual.

---

# 8. Preparación para Sharding

Se implementó una shard key sobre:

```javascript id="5jlwm125"
usuario.correo