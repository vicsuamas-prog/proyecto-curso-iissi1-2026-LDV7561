USE SanitUSbd;

-- 1. POBLADO DE TABLAS MAESTRAS (CENTROS Y USUARIOS)

INSERT INTO Centros (centroId, nombre, localidad, provincia, tipoCentro) VALUES
(1, 'Hospital SanitUS Sevilla Central', 'Sevilla', 'Sevilla', 'Hospital'),
(2, 'Centro Médico de Día SanitUS Nervión', 'Sevilla', 'Sevilla', 'CentroMedicoDia'),
(3, 'Hospital SanitUS Madrid Norte', 'Madrid', 'Madrid', 'Hospital'),
(4, 'Centro Médico de Día SanitUS Triana', 'Sevilla', 'Sevilla', 'CentroMedicoDia');

-- Usuarios (1-3: Médicos, 4-5: Enfermeros, 6-7: Administrativos, 8-12: Pacientes)

INSERT INTO Usuarios (usuarioId, nombre, apellidos, dni, domicilio, email, contrasena, fechaNacimiento) VALUES
-- Médicos
(1, 'Carlos', 'Mendoza Ruiz', '11111111A', 'Av. de la Constitución 12, Sevilla', 'cmendoza@sanitus.es', 'pass1234', '1978-04-15'),
(2, 'Elena', 'Vázquez Soto', '22222222B', 'Calle Sierpes 45, Sevilla', 'evazquez@sanitus.es', 'pass1234', '1982-09-22'),
(3, 'Javier', 'Ortega Gil', '33333333C', 'Paseo de la Castellana 100, Madrid', 'jortega@sanitus.es', 'pass1234', '1975-11-03'),
-- Enfermeros
(4, 'Laura', 'Fernández López', '44444444D', 'Calle Betis 18, Sevilla', 'lfernandez@sanitus.es', 'pass1234', '1990-02-10'),
(5, 'Miguel', 'Torres Díaz', '55555555E', 'Calle Alcalá 210, Madrid', 'mtorres@sanitus.es', 'pass1234', '1988-07-19'),
-- Administrativos
(6, 'Sofía', 'Navarro Pérez', '66666666F', 'Av. Eduardo Dato 33, Sevilla', 'snavarro@sanitus.es', 'pass1234', '1992-05-30'),
(7, 'Pablo', 'Gómez Castro', '77777777G', 'Calle Goya 55, Madrid', 'pgomez@sanitus.es', 'pass1234', '1985-12-12'),
-- Pacientes
(8, 'María', 'García Moreno', '88888888H', 'Calle Feria 22, Sevilla', 'mgarcia@gmail.com', 'pac1234', '1995-03-14'),
(9, 'Antonio', 'Rodríguez Jiménez', '99999999J', 'Calle Asunción 10, Sevilla', 'arodriguez@gmail.com', 'pac1234', '1965-08-25'),
(10, 'Lucía', 'Sánchez Romero', '10101010K', 'Calle Velázquez 80, Madrid', 'lsanchez@gmail.com', 'pac1234', '2001-01-09'),
(11, 'Manuel', 'Martín Muñoz', '12121212L', 'Av. Reina Mercedes 5, Sevilla', 'mmartin@gmail.com', 'pac1234', '1950-06-18'), -- Fallecido > 2 años (para probar procedimiento RN1)
(12, 'Carmen', 'Hernández Alonso', '13131313M', 'Calle Larios 4, Málaga', 'chernandez@gmail.com', 'pac1234', '1970-10-30'); -- Fallecida < 2 años (no debe borrarse aún)

-- 2. JERARQUÍA DE EMPLEADOS Y PACIENTES

INSERT INTO Empleados (usuarioId, centroId, cuentaBancaria) VALUES
(1, 1, 'ES9121000418450200051332'),
(2, 2, 'ES7921000813610123456789'),
(3, 3, 'ES6621000418401234567891'),
(4, 1, 'ES1000492352082414205416'),
(5, 3, 'ES9420805801101234567891'),
(6, 1, 'ES1720852066623456789011'),
(7, 3, 'ES9000246912501234567891');

INSERT INTO Medicos (usuarioId, numeroColegiado, especialidad) VALUES
(1, 41001, 'Cardiologia'),
(2, 41002, 'Medicina General'),
(3, 28001, 'Traumatologia');

INSERT INTO Enfermeros (usuarioId, numeroColegiado) VALUES
(4, 41501),
(5, 28501);

INSERT INTO Administrativos (usuarioId) VALUES
(6),
(7);

INSERT INTO Pacientes (usuarioId, fechaDefuncion, companiaSeguro, numeroPoliza, grupoSanguineo, peso, estatura, genero, alergias) VALUES
(8, NULL, 'Sanitas', 1004521, 'A+', 62.5, 1.68, 'Femenino', 'Penicilina'),
(9, NULL, 'Adeslas', 2008934, 'O-', 84.0, 1.78, 'Masculino', NULL),
(10, NULL, 'Asisa', 3001298, 'B+', 55.0, 1.62, 'Femenino', 'Polen y ácaros'),
(11, '2023-05-10', 'Mapfre', 4007712, 'AB+', 76.2, 1.72, 'Masculino', 'Ninguna'),
(12, '2026-01-15', 'DKV', 5009981, 'O+', 68.0, 1.65, 'Femenino', 'Ibuprofeno');

-- 3. ATENCIONES SANITARIAS (BASE PARA CITAS E INGRESOS)

-- Nota: Se usan fechas dinámicas con DATE_ADD(NOW(), ...) para que las pruebas
-- relativas a los 3 meses (RN3) funcionen sin importar el día que se ejecute.

INSERT INTO AtencionesSanitarias (atencionSanitariaId, fechaHora, medicoId, enfermeroId, pacienteId, administrativoId, centroId) VALUES
-- 3 Citas PENDIENTES para el Paciente 8 (Alcanza el límite exacto de 3 citas de la RN2)
(1, DATE_ADD(NOW(), INTERVAL 5 DAY),  1, 4, 8, 6, 1),
(2, DATE_ADD(NOW(), INTERVAL 15 DAY), 2, NULL, 8, 6, 2),
(3, DATE_ADD(NOW(), INTERVAL 40 DAY), 3, 5, 8, 7, 3),

-- Cita REALIZADA y Cita CANCELADA para el Paciente 8 (No cuentan para el límite de 3 pendientes)
(4, '2025-11-10 10:00:00', 1, 4, 8, 6, 1),
(5, '2025-12-01 12:30:00', 2, NULL, 8, 6, 2),

-- Atenciones para INGRESOS válidos (en Centros tipo 'Hospital': centroId 1 y 3)
(6, '2026-02-10 08:30:00', 1, 4, 9, 6, 1),
(7, '2026-03-01 16:00:00', 3, 5, 10, 7, 3),

-- Atenciones históricas de pacientes fallecidos (Paciente 11 y 12)
(8, '2023-04-20 09:00:00', 1, 4, 11, 6, 1),
(9, '2025-12-10 11:00:00', 2, 4, 12, 6, 2),

-- Atenciones preparadas específicamente para TESTEAR LOS TRIGGERS (IDs 10 al 14)
(10, DATE_ADD(NOW(), INTERVAL 10 DAY), 1, 4, 8, 6, 1),  -- Para fallar Trigger 1 (4ª cita pendiente del paciente 8)
(11, DATE_ADD(NOW(), INTERVAL 4 MONTH), 2, NULL, 9, 6, 2), -- Para fallar Trigger 2 (Antelación > 3 meses)
(12, DATE_ADD(NOW(), INTERVAL 7 DAY),  1, 4, 9, 6, 1),  -- Para fallar Trigger 3 (Médico 1 es Cardiólogo, cita será de Dermatología)
(13, '2026-04-12 09:00:00', 2, 4, 9, 6, 2),             -- Para fallar Trigger 4 (Centro 2 es CentroMedicoDia, no Hospital)
(14, DATE_ADD(NOW(), INTERVAL 12 DAY), 2, NULL, 9, 6, 2); -- Cita válida extra para paciente 9

-- 4. CITAS E INGRESOS VÁLIDOS

INSERT INTO Citas (citaId, especialidad, estadoCita, consulta, atencionSanitariaId) VALUES
(1, 'Cardiologia',      'Pendiente', 101, 1),
(2, 'Medicina General', 'Pendiente', 204, 2),
(3, 'Traumatologia',    'Pendiente', 302, 3),
(4, 'Cardiologia',      'Realizada', 101, 4),
(5, 'Medicina General', 'Cancelada', 204, 5),
(6, 'Cardiologia',      'Realizada', 102, 8),
(7, 'Medicina General', 'Realizada', 201, 9),
(8, 'Medicina General', 'Pendiente', 205, 14);

INSERT INTO Ingresos (ingresoId, diaHoraAlta, observaciones, numeroHabitacion, atencionSanitariaId) VALUES
(1, '2026-02-15 12:00:00', 'Evolución favorable tras cateterismo. Alta domiciliaria.', 412, 6),
(2, '2026-03-05 18:30:00', 'Postoperatorio de rodilla sin complicaciones.', 208, 7);

-- 5. ENFERMEDADES DIAGNOSTICADAS Y PRUEBAS

INSERT INTO EnfermedadesDiagnosticadas (enfermedadDiagnosticadaId, nombreEnfermedad, pacienteId, atencionSanitariaId) VALUES
(1, 'Arritmia sinusal leve', 8, 4),
(2, 'Hipertensión arterial', 9, 6),
(3, 'Insuficiencia cardíaca crónica', 11, 8), -- Se borrará al ejecutar CALL borrar_historial_paciente()
(4, 'Migraña crónica', 12, 9);               -- NO se borrará (falleció hace menos de 2 años)

INSERT INTO Pruebas (pruebaId, nombre, fechaHora, resultado, pacienteId, medicoId, enfermeroId, atencionSanitariaId) VALUES
(1, 'Electrocardiograma', '2025-11-10 10:15:00', 'Ritmo sinusal normal a 72 lpm.', 8, 1, 4, 4),
(2, 'Analítica Completa', '2026-02-10 09:00:00', 'Colesterol LDL ligeramente elevado (145 mg/dL).', 9, 1, 4, 6),
(3, 'Radiografía de Rodilla', '2026-03-01 16:30:00', 'Correcta alineación de prótesis.', 10, 3, 5, 7),
(4, 'Ecocardiograma', '2023-04-20 09:30:00', 'Fracción de eyección reducida (40%).', 11, 1, 4, 8), -- Se borrará con el procedimiento
(5, 'Analítica Básica', '2025-12-10 11:20:00', 'Valores dentro de la normalidad.', 12, 2, 4, 9);   -- Se mantiene (< 2 años)


-- 6. BATERÍA DE PRUEBAS PARA TRIGGERS Y PROCEDIMIENTOS

/*
-- PRUEBA TRIGGER 1 (max_citas_pendientes - RN2):
-- El paciente 8 ya tiene 3 citas en estado 'Pendiente' (atenciones 1, 2 y 3).
-- Debe fallar con: 'Límite de citas alcanzado'
INSERT INTO Citas (especialidad, estadoCita, consulta, atencionSanitariaId)
VALUES ('Cardiologia', 'Pendiente', 105, 10);
*/

/*
-- PRUEBA TRIGGER 2 (max_meses_espera_cita - RN3):
-- La atención 11 está programada a 4 meses vista (> 3 meses).
-- Debe fallar con: 'Límite de tiempo de espera'
INSERT INTO Citas (especialidad, estadoCita, consulta, atencionSanitariaId)
VALUES ('Medicina General', 'Pendiente', 202, 11);
*/

/*
-- PRUEBA TRIGGER 3 (especialista_x - RN4):
-- En la atención 12 el médico asignado es el ID 1 (Cardiologia), pero pedimos cita de 'Dermatologia'.
-- Debe fallar con: 'Especialidad errónea'
INSERT INTO Citas (especialidad, estadoCita, consulta, atencionSanitariaId)
VALUES ('Dermatologia', 'Pendiente', 301, 12);
*/

/*
-- PRUEBA TRIGGER 4 (regla_ingresos - RN5):
-- La atención 13 pertenece al Centro 2 ('CentroMedicoDia'), no a un 'Hospital'.
-- Debe fallar con: 'No se puede ingresar en donde no sea hospital'
INSERT INTO Ingresos (diaHoraAlta, observaciones, numeroHabitacion, atencionSanitariaId)
VALUES ('2026-04-15 10:00:00', 'Intento de ingreso en centro de día', 101, 13);
*/

/*
-- PRUEBA PROCEDIMIENTO ALMACENADO (borrar_historial_paciente - RN1):
-- Debe eliminar las pruebas y enfermedades del paciente 11 (fallecido en 2023),
-- pero conservar las del paciente 12 (fallecido en 2026).
CALL borrar_historial_paciente();
SELECT * FROM Pruebas;
SELECT * FROM EnfermedadesDiagnosticadas;
*/
