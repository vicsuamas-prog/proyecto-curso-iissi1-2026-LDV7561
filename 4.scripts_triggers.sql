DELIMITER //

CREATE OR REPLACE TRIGGER max_citas_pendientes
BEFORE INSERT ON Citas
FOR EACH ROW
BEGIN

DECLARE conteo INT;
DECLARE v_paciente INT;

SELECT pacienteId INTO v_paciente
FROM AtencionesSanitarias a
WHERE a.atencionSanitariaId = NEW.atencionSanitariaId;

SELECT COUNT(*) INTO conteo
FROM Citas c
JOIN AtencionesSanitarias a ON c.atencionSanitariaId = a.atencionSanitariaId
WHERE c.estadoCita = 'Pendiente'
AND a.pacienteId = v_paciente;

IF conteo >= 3 THEN
SIGNAL SQLSTATE '45000'
SET MESSAGE_TEXT = 'Límite de citas alcanzado';
END IF;

END //

CREATE OR REPLACE TRIGGER max_meses_espera_cita
BEFORE INSERT ON Citas
FOR EACH ROW
BEGIN
DECLARE v_fechaHora DATETIME;

SELECT a.fechaHora INTO v_fechaHora
FROM AtencionesSanitarias a
WHERE a.atencionSanitariaId = NEW.atencionSanitariaId;

IF v_fechaHora IS NOT NULL
AND TIMESTAMPDIFF(MONTH, NOW(), v_fechaHora) >= 3 THEN
SIGNAL SQLSTATE '45000'
SET MESSAGE_TEXT = 'Límite de tiempo de espera';
END IF;

END //

CREATE OR REPLACE TRIGGER especialista_x
BEFORE INSERT ON Citas
FOR EACH ROW
BEGIN
    DECLARE v_especialidad_cita VARCHAR(64);
    DECLARE v_medico INT;
    DECLARE v_especialidad_medico VARCHAR(64);

    -- Paso 1: especialidad de la nueva cita que se va a crear
    SET v_especialidad_cita = NEW.especialidad;

    -- Paso 2: obtener medicoId desde AtencionesSanitarias
    SELECT a.medicoId INTO v_medico
    FROM AtencionesSanitarias a
    WHERE a.atencionSanitariaId = NEW.atencionSanitariaId;

    -- Paso 3: obtener la especialidad del médico
    SELECT m.especialidad INTO v_especialidad_medico
    FROM Medicos m
    WHERE m.usuarioId = v_medico;

    -- Paso 4: comprobar que el médico tenga esa misma especialidad
    IF v_medico IS NULL
       OR v_especialidad_cita IS NULL
       OR v_especialidad_medico <> v_especialidad_cita THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Especialidad errónea';
    END IF;
END //

CREATE OR REPLACE TRIGGER regla_ingresos
BEFORE INSERT ON Ingresos
FOR EACH ROW
BEGIN
    DECLARE v_centro INT;
    DECLARE v_tipoCentro VARCHAR(128);

    -- Obtener el centro desde AtencionesSanitarias
    SELECT a.centroId INTO v_centro
    FROM AtencionesSanitarias a
    WHERE a.atencionSanitariaId = NEW.atencionSanitariaId;

    -- Obtener el tipo de centro
    SELECT c.tipoCentro INTO v_tipoCentro
    FROM Centros c
    WHERE c.centroId = v_centro;

    IF v_tipoCentro IS NULL OR v_tipoCentro <> 'Hospital' THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'No se puede ingresar donde no sea hospital';
    END IF;
END //

DELIMITER ;