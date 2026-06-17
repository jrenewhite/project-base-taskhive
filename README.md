# Proyecto Base - TaskHive

Starter kit local para el caso **TaskHive** del proyecto final de **Sistemas Avanzados de Bases de Datos**.

## Empresa

TaskHive es un SaaS ficticio que necesita medir avance, carga de trabajo y tareas atrasadas para ayudar a equipos a priorizar mejor.

## Qué incluye este starter kit

- entorno reproducible
- contexto y alcance sugerido
- schema base incompleto
- seed pequeño y CSVs
- guía de checkpoint y deliverables

## Qué no incluye

No incluye solución final, app completa, permisos avanzados ni tablero listo para producción.

## Cómo levantar el entorno

1. Abre Docker Desktop.
2. Abre este repo en VS Code.
3. Ejecuta `Dev Containers: Reopen in Container`.
4. Abre una terminal dentro del devcontainer.
5. Corre:

```bash
connection-info
check
```

## Cómo cargar schema y seed

El stack carga `schema/initial_schema.sql` y `schema/seed.sql` cuando inicia desde cero.

Para reiniciar completo:

```bash
./scripts/session.sh reset
```

Para recargar seed:

```bash
./scripts/session.sh seed
```

## Qué debe seguir construyendo el alumno

- afinar el alcance entre proyectos, tareas y carga
- completar relaciones o restricciones
- definir consultas principales
- justificar una decisión técnica real
