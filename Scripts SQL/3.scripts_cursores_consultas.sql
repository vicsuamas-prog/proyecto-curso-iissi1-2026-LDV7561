/*

CONSULTA DE UN MEDICO AL HISTORIAL MÉDICO DE UN PACIENTE, EN ESTE CASO EL PACIENTE NUMERO 8
TAMBIÉN CONSULTA DE UN PACIENTE A SU HISTORIAL MÉDICO, EN ESTE CASO EL PACIENTE NUMERO 8

SELECT * FROM Pacientes p 
JOIN AtencionesSanitarias ats ON p.usuarioId = ats.pacienteId 
JOIN EnfermedadesDiagnosticadas ed ON ed.pacienteId = p.usuarioId
JOIN Pruebas pr ON pr.pacienteId = p.usuarioId
WHERE p.usuarioId = 8;


SOLICITUD DE PRUEBAS DE ENFERMERÍA

SELECT * FROM Pruebas p 
WHERE p.pacienteId = 8;

SOLICITUD COMO PACIENTE DE ID 8 A SU LISTA DE CITAS

SELECT * FROM Citas c
JOIN AtencionesSanitarias ats ON c.atencionSanitariaId = ats.atencionSanitariaId
WHERE ats.pacienteId = 8;

COMO ENFERMERO QUIERO VER LAS PRUEBAS A REALIZAR EN EL DIA DE HOY
(No saldrá ningun dato ya que no hay ningun dato de prueba para el dia actual)

SELECT * FROM Pruebas p
WHERE p.enfermeroId = 5 AND p.fechaHora = CURDATE();


COMO MEDICO (ID MEDICO 2) QUIERO VER LAS CITAS A REALIZAR EN EL DIA DE HOY
(No saldrá ningun dato ya que no hay ningun dato de prueba para el dia actual)

SELECT * FROM Citas c
JOIN AtencionesSanitarias ats ON c.atencionSanitariaId = ats.atencionSanitariaId
WHERE ats.medicoId = 2 AND ats.fechaHora = CURDATE();

VER LAS CITAS DE MAÑANA

SELECT * FROM Citas c
JOIN AtencionesSanitarias ats ON ats.atencionSanitariaId = c.atencionSanitariaId
WHERE TIMESTAMPDIFF(DAY,  CURDATE(), DATE(ats.fechaHora)) = 1;


ACTUALIZAR DATOS DE UN USUARIO

UPDATE Usuarios u SET email = 'nuevocorreo@gmail.com' WHERE u.usuarioId = 8; 

INSERTAR UN USUARIO NUEVO

INSERT INTO Usuarios (nombre, apellidos, dni, domicilio, email, contrasena, fechaNacimiento) VALUES
('Marcos', 'Arjona Suárez', '12345678Z', 'Calle Camas, Almendralejo', 'ilovesanitus@gmail.com', 'pass1234', '2007-06-15');


*/
