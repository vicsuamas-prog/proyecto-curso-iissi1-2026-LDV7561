DROP DATABASE IF EXISTS SanituUSbd;
CREATE DATABASE IF NOT EXISTS SanitUSbd;
USE SanitUSbd;

CREATE OR REPLACE TABLE Usuarios(
	usuarioId INT NOT NULL AUTO_INCREMENT,
	nombre VARCHAR(32) NOT NULL,
	apellidos VARCHAR(64) NOT NULL,
	dni VARCHAR(32) NOT NULL,
	domicilio VARCHAR(64) NOT NULL,
	email VARCHAR(64) NOT NULL,
	contrasena VARCHAR(32) NOT NULL,
	fechaNacimiento DATE NOT NULL,
	PRIMARY KEY(usuarioId),
	UNIQUE(dni)
);

CREATE OR REPLACE TABLE Centros(
	centroId INT NOT NULL AUTO_INCREMENT,
   nombre VARCHAR(64) NOT NULL,
   localidad VARCHAR(32) NOT NULL,
   provincia VARCHAR(32) NOT NULL,
   tipoCentro ENUM('Hospital','CentroMedicoDia') NOT NULL,
   PRIMARY KEY(centroId),
   UNIQUE(nombre)
);

CREATE OR REPLACE TABLE Pacientes(
	usuarioId INT NOT NULL,
   fechaDefuncion DATE,
   companiaSeguro VARCHAR(32) NOT NULL,
   numeroPoliza INT NOT NULL,
   grupoSanguineo VARCHAR(8) NOT NULL,
   peso DOUBLE NOT NULL,
   estatura DOUBLE NOT NULL,
   genero VARCHAR(32) NOT NULL,
   alergias VARCHAR(128),
   PRIMARY KEY(usuarioId),
   FOREIGN KEY(usuarioId) REFERENCES Usuarios(usuarioId)
);

CREATE OR REPLACE TABLE Empleados(
	usuarioId INT NOT NULL,
   centroId INT NOT NULL,
   cuentaBancaria VARCHAR(32) NOT NULL,
   PRIMARY KEY(usuarioId),
   FOREIGN KEY(usuarioId) REFERENCES Usuarios(usuarioId),
   FOREIGN KEY(centroId) REFERENCES Centros(centroId)
);

CREATE OR REPLACE TABLE Enfermeros(
	usuarioId INT NOT NULL,
   numeroColegiado INT NOT NULL,
   PRIMARY KEY(usuarioId),
   UNIQUE(numeroColegiado),
   FOREIGN KEY(usuarioId) REFERENCES Empleados(usuarioId)
);

CREATE OR REPLACE TABLE Medicos(
	usuarioId INT NOT NULL,
   numeroColegiado INT NOT NULL,
   especialidad ENUM('Medicina General','Cardiologia','Traumatologia','Pediatria','Dermatologia','...') NOT NULL,
   PRIMARY KEY(usuarioId),
   UNIQUE(numeroColegiado),
   FOREIGN KEY(usuarioId) REFERENCES Empleados(usuarioId)
);

CREATE OR REPLACE TABLE Administrativos(
	usuarioId INT NOT NULL,
   PRIMARY KEY(usuarioId),
   FOREIGN KEY(usuarioId) REFERENCES Empleados(usuarioId)
);

CREATE OR REPLACE TABLE AtencionesSanitarias(
	atencionSanitariaId INT NOT NULL AUTO_INCREMENT,
   fechaHora DATETIME NOT NULL,
   medicoId INT NOT NULL,
   enfermeroId INT,
   pacienteId INT NOT NULL,
   administrativoId INT,
   centroId INT NOT NULL,
   PRIMARY KEY(atencionSanitariaId),
   UNIQUE(pacienteId,fechaHora),
   FOREIGN KEY(medicoId) REFERENCES Medicos(usuarioId),
   FOREIGN KEY(enfermeroId) REFERENCES Enfermeros(usuarioId),
   FOREIGN KEY(pacienteId) REFERENCES Pacientes(usuarioId),
   FOREIGN KEY(administrativoId) REFERENCES Administrativos(usuarioId),
   FOREIGN KEY(centroId) REFERENCES Centros(centroId)
);

CREATE OR REPLACE TABLE EnfermedadesDiagnosticadas(
	enfermedadDiagnosticadaId INT NOT NULL AUTO_INCREMENT,
   nombreEnfermedad VARCHAR(64) NOT NULL,
   pacienteId INT NOT NULL,
   atencionSanitariaId INT NOT NULL,
   PRIMARY KEY(enfermedadDiagnosticadaId),
   FOREIGN KEY(pacienteId) REFERENCES Pacientes(usuarioId),
   FOREIGN KEY(atencionSanitariaId) REFERENCES AtencionesSanitarias(atencionSanitariaId)
);

CREATE OR REPLACE TABLE Ingresos(
	ingresoId INT NOT NULL AUTO_INCREMENT,
   diaHoraAlta DATETIME NOT NULL,
   observaciones VARCHAR(128),
   numeroHabitacion INT NOT NULL,
   atencionSanitariaId INT NOT NULL,
   PRIMARY KEY(ingresoId),
   UNIQUE(atencionSanitariaId),
   FOREIGN KEY(atencionSanitariaId) REFERENCES AtencionesSanitarias(atencionSanitariaId)
);

CREATE OR REPLACE TABLE Citas(
	citaId INT NOT NULL AUTO_INCREMENT,
   especialidad ENUM('Medicina General','Cardiologia','Traumatologia','Pediatria','Dermatologia','...')  NOT NULL,
   estadoCita ENUM('Realizada','Cancelada','Pendiente') NOT NULL,
   consulta INT NOT NULL,
   atencionSanitariaId INT NOT NULL,
   PRIMARY KEY(citaId),
   UNIQUE(atencionSanitariaId),
   FOREIGN KEY(atencionSanitariaId) REFERENCES AtencionesSanitarias(atencionSanitariaId)
);

CREATE OR REPLACE TABLE Pruebas(
	pruebaId INT NOT NULL AUTO_INCREMENT,
   nombre VARCHAR(32) NOT NULL,
   fechaHora DATETIME NOT NULL,
   resultado VARCHAR(256) NOT NULL,
   pacienteId INT NOT NULL,
   medicoId INT,
   enfermeroId INT NOT NULL,
   atencionSanitariaId INT NOT NULL,
   PRIMARY KEY(pruebaId),
   UNIQUE(pacienteId,nombre,fechaHora),
   FOREIGN KEY(pacienteId) REFERENCES Pacientes(usuarioId),
   FOREIGN KEY(medicoId) REFERENCES Medicos(usuarioId),
   FOREIGN KEY(enfermeroId) REFERENCES Enfermeros(usuarioId),
   FOREIGN KEY(atencionSanitariaId) REFERENCES AtencionesSanitarias(atencionSanitariaId)
);
