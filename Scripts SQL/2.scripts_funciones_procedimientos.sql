DELIMITER //
CREATE OR REPLACE PROCEDURE borrar_historial_paciente()
BEGIN
  
--R.N.01. Eliminación periódica de historiales antiguos

DELETE p
FROM Pruebas p
JOIN Pacientes n ON p.pacienteId=n.usuarioId
WHERE n.fechaDefuncion IS NOT NULL AND TIMESTAMPDIFF(YEAR, n.fechaDefuncion,NOW() )>=2;

DELETE e
FROM EnfermedadesDiagnosticadas e
JOIN Pacientes n ON e.pacienteId=n.usuarioId
WHERE n.fechaDefuncion IS NOT NULL AND TIMESTAMPDIFF(YEAR, n.fechaDefuncion,NOW() )>=2 ;

END//

CREATE OR REPLACE EVENT IF NOT EXISTS evento_borrar
ON SCHEDULE EVERY 1 DAY
DO
CALL borrar_historial_paciente;
