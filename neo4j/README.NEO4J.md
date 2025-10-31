# Neo4j - ConnectU

Este módulo contiene la definición del modelo de la red social universitaria **ConnectU**, desarrollada en Neo4j.

## Archivos

- **seed.cypher:** Crea los nodos y relaciones de estudiantes, profesores, cursos y grupos.
- **queries.cypher:** Contiene las consultas para verificar el correcto funcionamiento del grafo.

## Ejecución

1. Accede a [http://localhost:7474](http://localhost:7474)
2. Copia y pega el contenido de `seed.cypher` en la consola Cypher.
3. Ejecuta las consultas de `queries.cypher` para validar las relaciones.

## Resultados esperados

- Juan Pérez tiene compañeros de grupo: María López.
- El profesor Carlos García tiene 2 recomendaciones.
- El grupo asociado a “Bases de Datos II” es “Grupo BD Avanzadas”.
