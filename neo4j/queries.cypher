// ===============================================
// CONSULTAS DE PRUEBA - CONNECTU (Neo4j)
// ===============================================

// 1️⃣ Compañeros de grupo de Juan Pérez
MATCH (juan:Estudiante {nombre:"Juan Pérez"})-[:PERTENECE_A]->(g)<-[:PERTENECE_A]-(compañero)
RETURN compañero.nombre AS compañeros_de_Juan;

// 2️⃣ Contar cuántos estudiantes recomiendan al profesor Carlos García
MATCH (:Estudiante)-[:RECOMIENDA]->(p:Profesor {nombre:"Carlos García"})
RETURN p.nombre AS profesor, COUNT(*) AS cantidad_recomendaciones;

// 3️⃣ Obtener los grupos asociados al curso "Bases de Datos II"
MATCH (g:GrupoDeEstudio)-[:ASOCIADO_A]->(c:Curso {nombre:"Bases de Datos II"})
RETURN g.nombre AS grupos_relacionados;

// 4️⃣ Verificar relaciones existentes
MATCH (a)-[r]->(b)
RETURN a.nombre AS Origen, TYPE(r) AS Relacion, b.nombre AS Destino;

// 5️⃣ Recomendaciones personalizadas (extra)
MATCH (e:Estudiante)-[:INTERES_EN]->(c:Curso)<-[:ASOCIADO_A]-(g:GrupoDeEstudio)
RETURN e.nombre AS estudiante, g.nombre AS grupo_sugerido;
