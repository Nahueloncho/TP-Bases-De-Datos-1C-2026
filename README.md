# TP Gestión de Datos — FRBA Gestión de Viajes (1C 2026)

Trabajo práctico grupal de la materia **Gestión de Datos** (UTN FRBA), que consiste en migrar y modelar la base de datos de una agencia de viajes a partir de una única tabla maestra desnormalizada y desorganizada, y luego construir un modelo de Inteligencia de Negocios (BI) para soportar un tablero de control gerencial.

## Contexto

El sistema simula la operación de una agencia de viajes que comercializa productos estándar (vuelos, hospedajes, excursiones) mediante venta directa, y también gestiona un proceso de propuestas a medida (solicitud de cotización → propuesta personalizada → venta opcional), además de encuestas de satisfacción post-venta.

Se partió de una única tabla maestra sin normalizar, provista por la cátedra, y se debió:

1. Diseñar un **modelo relacional (transaccional)** normalizado y migrar los datos hacia él.
2. Diseñar un **modelo dimensional (BI)** en esquema estrella, con tablas de hechos y dimensiones, para resolver 10 indicadores de negocio mediante vistas.

## Modelo Relacional

- Más de 20 entidades (Venta, Cliente, Agente, Agencia, Propuesta, Solicitud de Cotización, Vuelo, Hospedaje, Habitación, Excursión, Aeropuerto, Aerolínea, etc.) con sus relaciones, claves primarias y foráneas.
- **Decisiones de diseño propias**: se optó por generar claves primarias sintéticas (ej. `Cliente_ID`) en lugar de usar campos de la tabla maestra como DNI, dado que se detectaron duplicados que correspondían a clientes distintos.
- **Constraints e índices**: uso de `UNIQUE` y `NOT NULL` para integridad, e indexación de campos de alta consulta (por ejemplo `Cliente_Dni`) y de relaciones clave para joins frecuentes (habitación-hospedaje, localidad-provincia, ciudad-país).
- **Migración con Stored Procedures**: un procedimiento por tabla, respetando el orden de dependencias (tablas independientes primero) y usando `DISTINCT` para extraer entidades únicas desde la tabla maestra desnormalizada.
- **Manejo de inconsistencias de datos reales**: DNIs duplicados, países con variaciones de tilde, subtotales que no coinciden con cantidad × precio unitario, etc. — documentadas y resueltas sin alterar los datos originales, siguiendo la consigna de la cátedra.

## Modelo de BI (esquema estrella)

- **4 tablas de hechos** (ventas, solicitudes, propuestas, encuestas), correspondientes a los distintos procesos de negocio de la agencia.
- **Dimensiones**: tiempo, temporada, rango etario de cliente/agente, canal de venta, tipo de servicio, estado de propuesta, aspecto de encuesta (esta última agregada por el grupo, no pedida explícitamente en la consigna).
- Claves primarias de las tablas de hechos compuestas por la combinación de claves foráneas de dimensión, evitando duplicados sin necesidad de un identificador adicional.
- **Vistas** para resolver los 10 indicadores solicitados (ticket promedio, distribución de facturación, tasa de aceptación de propuestas, tiempo promedio de respuesta, satisfacción por agente, entre otros), protegiendo el uso de `NULLIF()` en cálculos de promedios/porcentajes para evitar errores de división por cero en períodos sin datos.

## Tecnologías

- **Motor:** Microsoft SQL Server 2022
- **Lenguaje:** T-SQL
- Migración íntegramente resuelta con Stored Procedures (sin herramientas auxiliares ni aplicaciones externas, por restricción de la cátedra).

## Equipo

Trabajo grupal (4 integrantes) — Curso K3013, Grupo 40 — cátedra de Gestión de Datos, UTN FRBA, 1° cuatrimestre 2026.
