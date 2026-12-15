/*

--CONSULTA DE UN MEDICO AL HISTORIAL MÉDICO DE UN PACIENTE, EN ESTE CASO EL PACIENTE NUMERO 8
--TAMBIÉN CONSULTA DE UN PACIENTE A SU HISTORIAL MÉDICO, EN ESTE CASO EL PACIENTE NUMERO 8
--R.F.01. Acceso a Historiales Médicos
SELECT * FROM Pacientes p 
JOIN AtencionesSanitarias ats ON p.usuarioId = ats.pacienteId 
JOIN EnfermedadesDiagnosticadas ed ON ed.pacienteId = p.usuarioId
JOIN Pruebas pr ON pr.pacienteId = p.usuarioId
WHERE p.usuarioId = 8;


--SOLICITUD DE PRUEBAS DE ENFERMERÍA
--R.F.02. Solicitud de Pruebas a Enfermería

SELECT * FROM Pruebas p 
WHERE p.pacienteId = 8;

--SOLICITUD COMO PACIENTE DE ID 8 A SU LISTA DE CITAS
--R.F.03. Vista del Cliente

SELECT * FROM Citas c
JOIN AtencionesSanitarias ats ON c.atencionSanitariaId = ats.atencionSanitariaId
WHERE ats.pacienteId = 8;

--COMO ENFERMERO QUIERO VER LAS PRUEBAS A REALIZAR EN EL DIA DE HOY
--R.F.07. Agenda para Enfermeros
(No saldrá ningun dato ya que no hay ningun dato de prueba para el dia actual)

SELECT * FROM Pruebas p
WHERE p.enfermeroId = 5 AND p.fechaHora = CURDATE();


--COMO MEDICO (ID MEDICO 2) QUIERO VER LAS CITAS A REALIZAR EN EL DIA DE HOY
--R.F.08. Agenda para Médicos
--(No saldrá ningun dato ya que no hay ningun dato de prueba para el dia actual)

SELECT * FROM Citas c
JOIN AtencionesSanitarias ats ON c.atencionSanitariaId = ats.atencionSanitariaId
WHERE ats.medicoId = 2 AND ats.fechaHora = CURDATE();

--VER LAS CITAS DE MAÑANA
--R.F.09. Recordatorio de Agenda

SELECT * FROM Citas c
JOIN AtencionesSanitarias ats ON ats.atencionSanitariaId = c.atencionSanitariaId
WHERE TIMESTAMPDIFF(DAY,  CURDATE(), DATE(ats.fechaHora)) = 1;


--ACTUALIZAR DATOS DE UN USUARIO
--R.F.05. Modificación de Fichas Personales

UPDATE Usuarios u SET email = 'nuevocorreo@gmail.com' WHERE u.usuarioId = 8; 

--INSERTAR UN USUARIO NUEVO
--R.F.06. Registro de Nuevos Usuarios

INSERT INTO Usuarios (nombre, apellidos, dni, domicilio, email, contrasena, fechaNacimiento) VALUES
('Marcos', 'Arjona Suárez', '12345678Z', 'Calle Camas, Almendralejo', 'ilovesanitus@gmail.com', 'pass1234', '2007-06-15');


*/
