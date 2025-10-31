// ===============================================
// BASE DE DATOS DE GRAFOS - CONNECTU (Neo4j)
// ===============================================

// ==== NODOS: ESTUDIANTES ====
CREATE (juan:Estudiante {nombre:"Juan Pérez", carrera:"Ingeniería en Sistemas"});
CREATE (maria:Estudiante {nombre:"María López", carrera:"Diseño Gráfico"});
CREATE (ana:Estudiante {nombre:"Ana Torres", carrera:"Matemática Aplicada"});

// ==== NODOS: PROFESORES ====
CREATE (prof1:Profesor {nombre:"Carlos García", departamento:"Computación"});
CREATE (prof2:Profesor {nombre:"Pedro Gómez", departamento:"Matemática"});

// ==== NODOS: CURSOS ====
CREATE (curso1:Curso {nombre:"Bases de Datos II", codigo:"BDII"});
CREATE (curso2:Curso {nombre:"Programación Avanzada", codigo:"PROG-AV"});
CREATE (curso3:Curso {nombre:"Matemática Discreta", codigo:"MAT-DISC"});

// ==== NODOS: GRUPOS DE ESTUDIO ====
CREATE (grupo1:GrupoDeEstudio {nombre:"Grupo BD Avanzadas"});
CREATE (grupo2:GrupoDeEstudio {nombre:"Club de Programación"});
CREATE (grupo3:GrupoDeEstudio {nombre:"Grupo Matemática Discreta"});

// ==== RELACIONES: SIGUE ====
CREATE (juan)-[:SIGUE]->(maria);
CREATE (maria)-[:SIGUE]->(ana);
CREATE (ana)-[:SIGUE]->(juan);

// ==== RELACIONES: PERTENECE_A ====
CREATE (juan)-[:PERTENECE_A]->(grupo1);
CREATE (maria)-[:PERTENECE_A]->(grupo1);
CREATE (ana)-[:PERTENECE_A]->(grupo3);
CREATE (juan)-[:PERTENECE_A]->(grupo2);

// ==== RELACIONES: ASOCIADO_A ====
CREATE (grupo1)-[:ASOCIADO_A]->(curso1);
CREATE (grupo2)-[:ASOCIADO_A]->(curso2);
CREATE (grupo3)-[:ASOCIADO_A]->(curso3);

// ==== RELACIONES: RECOMIENDA ====
CREATE (juan)-[:RECOMIENDA]->(prof1);
CREATE (maria)-[:RECOMIENDA]->(prof1);
CREATE (ana)-[:RECOMIENDA]->(prof2);

// ==== RELACIONES: INTERÉS_EN (opcional, para recomendaciones personalizadas) ====
CREATE (juan)-[:INTERES_EN]->(curso1);
CREATE (maria)-[:INTERES_EN]->(curso2);
CREATE (ana)-[:INTERES_EN]->(curso3);
