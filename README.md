📋 Descripción del Proyecto
Este sistema permite administrar la información de los dueños, sus mascotas, los profesionales veterinarios y las atenciones realizadas, garantizando la integridad referencial mediante claves foráneas.

🛠️ Estructura de la Base de Datos
El diseño se compone de cuatro tablas principales interconectadas:

Dueno: Almacena los datos personales de los clientes.

Mascota: Registro de animales, vinculados a su dueño mediante id_dueno.

Profesional: Datos del equipo médico.

Atencion: Historial clínico que une a la mascota con el profesional que realizó el servicio.

🚀 Funcionalidades Incluidas
1. Inserción de Datos
Se han poblado las tablas con registros iniciales para demostrar las relaciones entre dueños, mascotas y profesionales.

2. Consultas (Queries)
El proyecto incluye diversas operaciones de lectura:

Joins: Consultas combinadas para obtener listados de mascotas por dueño.

Agregaciones: Cálculo del total de atenciones por profesional usando LEFT JOIN y GROUP BY.

3. Mantenimiento de Datos (DML)
Ejemplos prácticos de:

Update: Modificación de datos de contacto.

Delete: Eliminación de registros específicos.

4. Automatización (Bloques PL/pgSQL)
Se incluye un bloque anónimo (DO $$) para realizar transacciones complejas:

Inserción de una nueva mascota y captura automática de su ID (RETURNING).

Registro inmediato de su primera atención.

Actualización de datos del dueño en una misma ejecución.

👥 Integrantes del Grupo
Viviana Canales

Sebastián Toledo