-- Los SELECTS por separado para buscar una fecha específica partiendo de una tarea y una persona --

-- Primero necesitamos el idTarea y el idPersona--
SELECT idTarea FROM tareas WHERE tarea='Sacar basura'; -- Es id 2 --
SELECT idPersona FROM personas WHERE persona='Marcos'; -- Es id 2 --
-- Ahora, una vez adquiridos los dos datos se busca por el idTarea e idPersona --

SELECT fecha FROM reparto WHERE idTarea=2 AND idPersona=2;