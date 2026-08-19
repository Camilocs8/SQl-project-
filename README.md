# Torneo Interfacultades 2025
Proyecto de base de datos relacional desarrollado para administrar un torneo universitario de básquet, contemplando equipos, inscripciones a torneos, jugadores, estadios, partidos, resultados, clasificación y lesiones.
El objetivo principal del proyecto es aplicar conceptos de modelado relacional, integridad de datos, SQL programable y transacciones, incorporando reglas de negocio directamente en la capa de base de datos.

## Requisitos
- MySQL Server 8.0.34
- MySQL Workbench

## Diagrama Entidad-Relación
<img width="1092" height="925" alt="DER DEFINITIVO" src="https://github.com/user-attachments/assets/23463e6a-7e6d-43d8-9737-01b95ef0ea03" />










## Organización:
  
idea principal fue organizar en una sola base la información de:

torneos;
equipos;
jugadores;
estadios;
partidos;
resultados;
clasificación;
lesiones.



¿Qué problema resuelve?

En un torneo hay muchos datos relacionados entre sí. Si no están bien organizados, pueden aparecer duplicados o inconsistencias.
Para evitar eso, diseñé un modelo relacional donde cada tabla cumple una función específica y se conecta con las demás mediante claves primarias y foráneas.
Una decisión importante fue crear la tabla equipo_torneo, que permite representar la participación de un equipo en un torneo concreto.
De esta forma, un mismo equipo puede participar en distintos torneos sin mezclar jugadores, partidos o estadísticas.
Tecnologías utilizadas
MySQL

SQL

Primary Keys y Foreign Keys
Restricciones UNIQUE
Views
Functions
Stored Procedures
Triggers
Transactions

=====================================================================
El proyecto contiene:

8 tablas principales;

4 vistas;

2 funciones;

2 stored procedures;

3 triggers;


Datos de prueba para ejecutar consultas.
Por ejemplo, se pueden consultar:

SELECT *
FROM vista_clasificacion_general;

También se pueden listar los partidos de un equipo mediante un procedimiento:

CALL sp_listar_partidos_equipo(1);

Reglas de negocio

Además de guardar información, la base valida algunas reglas automáticamente.

Por ejemplo:
un equipo no puede inscribirse dos veces en el mismo torneo;
un jugador no puede cambiar directamente de equipo;
no se pueden programar dos partidos en el mismo estadio, fecha y horario;
el registro de lesiones valida los datos antes de guardarlos.
Para algunas de estas validaciones utilicé triggers y SIGNAL.

Transacciones

El procedimiento para registrar lesiones utiliza:

START TRANSACTION;
COMMIT;
ROLLBACK;

Si ocurre un error, la operación se revierte para evitar guardar información incompleta.

---====================================================================================---

Este proyecto me permitió practicar conceptos importantes relacionados con bases de datos y un rol DBA:

diseño de bases relacionales;

normalización;

integridad de datos;

consultas SQL;

vistas y procedimientos;

triggers;

transacciones;

manejo de errores.

Mejoras futuras


Si tuviera que llevar este proyecto a un entorno productivo, agregaría:
índices basados en las consultas reales;
usuarios y permisos con mínimo privilegio;
backups y pruebas de restauración;
monitoreo;
migraciones versionadas;
más validaciones de reglas de negocio
Ejecución
El archivo principal es:

POBLITI_CAMILO.sql


Puede ejecutarse desde MySQL Workbench o desde un cliente MySQL.

Importante: el script contiene DROP DATABASE IF EXISTS, por lo que debe utilizarse solamente en un entorno de prueba.

Autor

Camilo Pobliti

Proyecto académico orientado a practicar fundamentos de SQL, bases de datos relacionales y administración de bases de datos.
