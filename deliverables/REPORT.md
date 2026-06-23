# REPORT - TaskHive (Clase 08)

Este reporte consolida el diseño del modelo de datos, las reglas de negocio, las decisiones técnicas y las consultas analíticas desarrolladas para TaskHive. El objetivo del proyecto es proporcionar una solución de gestión de tareas y proyectos capaz de ofrecer visibilidad sobre el avance del trabajo, la carga operativa de los usuarios y los posibles bloqueos que afectan la ejecución de los proyectos.

---

# 1. Problema Resumido

TaskHive es una plataforma de gestión de tareas y proyectos orientada a equipos pequeños y medianos que necesitan organizar actividades, distribuir responsabilidades y monitorear el avance de sus iniciativas.

Uno de los principales problemas que enfrentan los equipos de trabajo es la falta de visibilidad sobre el estado real de los proyectos. Aunque las tareas pueden estar registradas, resulta difícil identificar qué actividades están retrasadas, quién tiene mayor carga de trabajo, qué tareas están bloqueando a otras y cuáles requieren atención inmediata.

Para resolver este problema, TaskHive centraliza la información de proyectos, tareas, responsables, avances y dependencias, permitiendo generar métricas operativas que facilitan la toma de decisiones y la priorización de actividades.

---

# 2. Alcance Elegido

## Sí entra por ahora

* Registro y administración de usuarios.
* Organización básica de usuarios mediante equipos de trabajo.
* Registro y administración de proyectos.
* Registro y administración de tareas.
* Soporte para subtareas mediante relaciones jerárquicas.
* Asignación múltiple de responsables a tareas.
* Registro histórico de avances mediante actualizaciones.
* Registro de autoría de las actualizaciones realizadas.
* Clasificación de tareas mediante etiquetas.
* Detección automática de tareas atrasadas.
* Medición de avance simple basada en estados.
* Medición de avance ponderado basada en actualizaciones de progreso.
* Modelado explícito de dependencias y bloqueos entre tareas.
* Identificación de carga de trabajo por usuario.
* Identificación de tareas críticas mediante puntuación de prioridad.

## No entra por ahora

* Colaboración en tiempo real.
* Chat interno.
* Gestión avanzada de comentarios.
* Gestión documental compleja.
* Versionamiento de archivos.
* Facturación SaaS.
* Multi-tenancy.
* Roles y permisos avanzados (RBAC).
* Automatizaciones empresariales complejas.
* Integraciones con plataformas externas.

---

# 3. Entidades y Relaciones

## teams 

Representa grupos de trabajo dentro de la organización.

Su objetivo es clasificar usuarios por área funcional y facilitar futuros análisis de carga de trabajo por equipo.

---

## users_app 

Almacena los usuarios registrados dentro de la plataforma.

Cada usuario pertenece a un equipo y puede participar en múltiples tareas mediante asignaciones.

Principales atributos:

* user_id
* team_id
* full_name
* active

---

## projects 

Representa el contenedor principal de trabajo.

Cada proyecto agrupa tareas relacionadas con un objetivo común y define un marco temporal mediante fechas de inicio y finalización.

Principales atributos:

* project_id
* project_name
* project_status
* starts_on
* due_on

---

## tasks 

Es la entidad central del sistema.

Representa una unidad de trabajo específica perteneciente a un proyecto.

Además de la información tradicional de una tarea, incorpora atributos que permiten medir tiempos de ejecución y esfuerzo.

Principales atributos:

* task_id
* project_id
* parent_task_id
* task_title
* task_status
* priority_level
* estimated_hours
* created_at
* started_at
* due_on
* completed_at

La incorporación de parent_task_id permite modelar subtareas sin necesidad de estructuras adicionales complejas.

---

## task_assignments 

Relaciona usuarios con tareas.

Permite que una tarea tenga múltiples responsables y que un usuario participe en múltiples actividades.

Principales atributos:

* assignment_id
* task_id
* user_id
* assigned_on

---

## task_updates 

Registra el historial de avance de una tarea.

Cada actualización almacena:

* porcentaje de avance
* comentario
* fecha de actualización
* usuario responsable de la actualización

Esto proporciona trazabilidad y permite conocer quién reportó cada avance.

Principales atributos:

* update_id
* task_id
* user_id
* update_note
* progress_percent
* created_at

---

## task_state_history 

Registra los cambios de estado de una tarea durante su ciclo de vida.

Permite analizar métricas operativas como:

* tiempo promedio de desarrollo
* tiempo promedio de resolución
* permanencia en estados específicos

Principales atributos:

* history_id
* task_id
* from_status
* to_status
* changed_by
* changed_at

---

## task_dependencies 

Modela bloqueos y relaciones de precedencia entre tareas.

Permite identificar tanto bloqueos directos como bloqueos indirectos mediante consultas recursivas.

Principales atributos:

* dependency_id
* blocking_task_id
* blocked_task_id
* created_at

---

## tags 

Permite clasificar tareas según categorías de negocio o técnicas.

Ejemplos:

* Backend
* Frontend
* Bug
* Urgente
* Mejora

---

## task_tags 

Relaciona tareas con etiquetas.

Facilita búsquedas, agrupaciones y futuros filtros operativos.

---

# 4. Reglas de Negocio

1. Toda tarea debe pertenecer obligatoriamente a un proyecto válido.

2. Una tarea se considera atrasada cuando su estado es distinto de 'done' y su fecha límite es menor que la fecha actual del sistema.

3. Una tarea marcada como 'done' se considera completada al 100%, independientemente de actualizaciones anteriores registradas.

4. Una tarea no puede bloquearse a sí misma.

5. Un proyecto puede existir sin tareas durante su etapa inicial de planificación.

6. Toda actualización registrada en task_updates debe estar asociada a un usuario válido.

7. La fecha de finalización de una tarea no puede ser menor que su fecha de creación ni que su fecha de inicio.

8. Una subtarea debe pertenecer al mismo proyecto que su tarea padre.

---

# 5. Decisiones Técnicas

## Dependencias explícitas

Se decidió modelar las dependencias mediante una tabla especializada llamada task_dependencies.

Esta decisión permite identificar bloqueos directos e indirectos utilizando consultas recursivas de PostgreSQL y responder de manera eficiente preguntas relacionadas con tareas críticas.

## Trazabilidad de avances

Se incorporó la autoría dentro de task_updates para conocer quién realizó cada actualización y mantener un historial confiable de progreso.

## Medición del ciclo de vida

Se agregaron las columnas:

* created_at
* started_at
* completed_at

Esto permite calcular métricas como Lead Time y Cycle Time sin necesidad de estructuras analíticas complejas.

## Organización por equipos

Se creó la entidad teams para evitar redundancia de información y permitir análisis futuros de productividad y carga de trabajo por área.

## Clasificación flexible

Se incorporó un sistema de etiquetas basado en tags y task_tags para categorizar tareas sin modificar la estructura principal del sistema.

---

# 6. Riesgo o Duda Abierta

## Crecimiento del historial de actualizaciones

A medida que aumente la adopción de la plataforma, la tabla task_updates podría convertirse en una de las tablas con mayor volumen de registros.

Aunque el modelo actual es suficiente para una etapa académica y una beta inicial, será necesario evaluar estrategias de optimización cuando el volumen de información aumente significativamente.

Entre las posibles soluciones futuras se encuentran:

* Índices especializados.
* Archivado de información histórica.
* Particionamiento de tablas.
* Estrategias de almacenamiento para registros antiguos.

Actualmente se considera un riesgo controlado debido al alcance y volumen estimado del proyecto.
