DELIMITER //
CREATE OR REPLACE TRIGGER max_citas_pendientes
BEFORE INSERT ON Citas
FOR EACH ROW
BEGIN
DECLARE conteo  INT;
DECLARE v_paciente INT;

SELECT pacienteId INTO v_paciente
FROM AtencionesSanitarias a
WHERE a.atencionSanitariaId=NEW.atencionSanitariaId;



SELECT COUNT (*) INTO conteo
FROM Citas c
JOIN AtencionesSanitarias a ON c.atencionSanitariaId=a.atencionSanitariaId
WHERE c.estadoCita='Pendiente' AND a.pacienteId=v_paciente;


IF conteo>=3 THEN
SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Límite de citas alcanzado';
END IF;


END//

CREATE OR REPLACE TRIGGER max_meses_espera_cita
BEFORE INSERT ON Citas
FOR EACH ROW
BEGIN
DECLARE v_fechaHora DATETIME;


SELECT fechaHora INTO v_fechaHora
FROM AtencionesSanitarias a
WHERE a.fechaHora=NEW.fechaHora;


IF TIMESTAMPDIFF(MONTH,NOW() , v_fechaHora)>=3 THEN
SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Límite de tiempo de espera';
END IF;

END//

CREATE OR REPLACE TRIGGER especialista_x
BEFORE INSERT ON Citas
FOR EACH ROW
BEGIN
DECLARE especialidad VARCHAR(64);
DECLARE v_medico INT;
DECLARE especialidad_medico VARCHAR(64);
SELECT especialidad INTO v_especialidad
FROM Citas c
WHERE c.especialidad=NEW.especialidad


SELECT medicoId INTO v_medico
FROM AtencionesSanitarias a
WHERE a.medicoId=NEW.medicoId

SELECT especialidad INTO especialidad_medico
FROM Medicos m
WHERE m.usuarioId=v_medico



IF NOT especialidad=especialidad_medico THEN
SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT ('Especialidad errónea');
END IF;

END//


CREATE OR REPLACE TRIGGER regla_ingresos
BEFORE INSERT ON Ingresos
FOR EACH ROW
BEGIN
DECLARE v_Centro INT;
DECLARE v_tipoCentro VARCHAR (128);

SELECT CentroId INTO v_Centro
FROM AtencionesSanitarias a
JOIN Centros  c ON c.centroId=a.centroId
WHERE c.centroId=NEW.centroId;


SELECT tipoCentro INTO v_tipoCentro
FROM Centros c
WHERE c.centroId=v_Centro;

IF  NOT v_tipoCentro='Hospital' THEN 
SIGNAL SQLSTATE'45000' SET MESSAGE_TEXT ('No se puede ingresar en donde no sea hospital');
END IF;


END//