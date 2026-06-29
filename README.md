Análisis de Datos para Plataforma EdTech con SQL
1. Resumen del Proyecto
Este proyecto consiste en el diseño, desarrollo y consulta de una base de datos relacional para una plataforma de educación en línea (EdTech). El objetivo principal es estructurar los datos operativos de usuarios, cursos, ventas y progreso académico para extraer métricas clave de negocio como facturación total, rendimiento de productos y detección de riesgo de abandono de alumnos.

2. Estructura de la Base de Datos
La arquitectura cuenta con 4 tablas interconectadas en MySQL, optimizadas para mantener la integridad de los datos:

users: Registro y perfil de los estudiantes.

courses: Catálogo de cursos, categorías y precios.

enrollments: Historial de compras y métodos de pago.

progress: Monitoreo del porcentaje de avance y última actividad de los alumnos.

3. Consultas de Negocio e Insights Obtenidos
Métrica 1: Facturación Total (Total Revenue)
Consulta orientada a conocer los ingresos brutos totales de la plataforma por la venta de cursos.

SQL
SELECT SUM(price_paid) AS total_revenue 
FROM enrollments;
Resultado de Negocio: Ventas totales por un valor de $261.94.

Métrica 2: Cursos con Mayor Rendimiento (Course Performance)
Identifica qué productos generan más volumen de ventas e ingresos para optimizar la inversión en marketing digital.

SQL
SELECT 
    c.title, 
    COUNT(e.enrollment_id) AS total_enrolled, 
    SUM(e.price_paid) AS total_revenue
FROM courses c
INNER JOIN enrollments e ON c.course_id = e.course_id
GROUP BY c.course_id, c.title
ORDER BY total_revenue DESC;
Insight de Negocio: El curso "SQL for Data Analysis" es el producto con mayor cantidad de ventas en la plataforma, liderando tanto en cantidad de alumnos como en facturación.

Métrica 3: Alumnos en Riesgo de Abandono (Churn Risk)
Segmentación predictiva para detectar alumnos con menos del 50% de avance en sus cursos y que no han registrado actividad reciente desde enero de 2026.

SQL
SELECT 
    u.name, 
    p.completion_percentage, 
    p.last_activity_date
FROM users u
INNER JOIN progress p ON u.user_id = p.user_id
WHERE p.completion_percentage < 50 
  AND p.last_activity_date < '2026-02-01';
Acción de Negocio: Se detectó al estudiante Mateo Silva con solo un 10% de progreso e inactivo desde enero. Esta alerta permite al equipo de Customer Success automatizar una campaña de re-engagement para evitar la pérdida del cliente.

4. Tecnologías y Habilidades Demostradas
Motores SQL: MySQL / MySQL Workbench.

Diseño de Bases de Datos: Definición de llaves primarias (Primary Keys), llaves foráneas (Foreign Keys) y optimización de tipos de datos (DECIMAL, INT, DATE).

Análisis de Datos: Uso de funciones de agregación (SUM, COUNT), agrupamientos (GROUP BY), uniones de múltiples tablas (INNER JOIN) y filtrado avanzado (WHERE).
