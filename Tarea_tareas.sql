CREATE TABLE `tareas` (
  `idTarea` TINYINT(3) UNSIGNED AUTO_INCREMENT NOT NULL,
  `tarea` VARCHAR(100) NOT NULL,
  CONSTRAINT PK_idTarea_tareas PRIMARY KEY (`idTarea`)
);

CREATE TABLE `personas` (
  `idPersona` TINYINT(3) UNSIGNED AUTO_INCREMENT NOT NULL,
  `persona` VARCHAR(100) NOT NULL,
  CONSTRAINT PK_idPersona_personas PRIMARY KEY (`idPersona`)
);

CREATE TABLE `reparto` (
  `fecha` DATE NOT NULL,
  `idTarea` TINYINT(3) UNSIGNED NOT NULL,
  `idPersona` TINYINT(3) UNSIGNED NOT NULL,
  CONSTRAINT PK_idPersona_fecha_reparto PRIMARY KEY (`idPersona`,`fecha`),
  CONSTRAINT FK_id_tarea_tareas FOREIGN KEY (`idTarea`) REFERENCES `tareas` (`idTarea`),
  CONSTRAINT FK_id_persona_personas FOREIGN KEY (`idPersona`) REFERENCES `personas` (`idPersona`)
);

INSERT INTO `tareas` (`idTarea`, `tarea`) VALUES
(1, 'Fregar platos'),
(2, 'Sacar basura'),
(3, 'Barrer suelo');

INSERT INTO `personas` (`idPersona`, `persona`) VALUES
(1, 'Juan'),
(2, 'Marcos'),
(3, 'Carlos'),
(4, 'Alejandro');

INSERT INTO `reparto` (`fecha`, `idTarea`, `idPersona`) VALUES
('2026-12-02', 1, 1),
('2026-12-02', 2, 2),
('2026-12-02', 3, 3),
('2026-12-03', 1, 2),
('2026-12-03', 2, 3),
('2026-12-03', 3, 4);
('2026-12-04', 1, 3),
('2026-12-04', 2, 4),
('2026-12-04', 3, 1);
('2026-12-05', 1, 4),
('2026-12-05', 2, 1),
('2026-12-05', 3, 2);

SELECT `reparto`.`idTarea`, `reparto`.`idPersona` 
FROM `reparto` 
INNER JOIN `tareas` ON `reparto`.`idTarea`=`tareas`.`idTarea` 
INNER JOIN `personas` ON `reparto`.`idPersona`=`personas`.`idPersona` 
WHERE `fecha`=CURDATE();