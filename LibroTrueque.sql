IF DB_ID('LibroTrueque') IS NULL
BEGIN
    CREATE DATABASE LibroTrueque;
END
GO

USE LibroTrueque;
GO

IF OBJECT_ID('Intercambios', 'U') IS NULL
BEGIN
    CREATE TABLE Intercambios (
        Id INT IDENTITY(1,1) PRIMARY KEY,
        LibroSolicitadoId INT NOT NULL,
        LibroOfrecidoId INT NOT NULL,
        SolicitanteId INT NOT NULL,
        Estado NVARCHAR(20) NOT NULL DEFAULT 'Pendiente',
        Fecha DATETIME NOT NULL DEFAULT GETDATE()
    );
END
GO

IF OBJECT_ID('LibrosNecesitados', 'U') IS NULL
BEGIN
    CREATE TABLE LibrosNecesitados (
        Id INT IDENTITY(1,1) PRIMARY KEY,
        UsuarioId INT NOT NULL,
        Titulo NVARCHAR(150) NOT NULL,
        Materia NVARCHAR(100) NOT NULL,
        Grado NVARCHAR(60) NOT NULL
    );
END
GO

IF OBJECT_ID('Libros', 'U') IS NULL
BEGIN
    CREATE TABLE Libros (
        Id INT IDENTITY(1,1) PRIMARY KEY,
        UsuarioId INT NOT NULL,
        Titulo NVARCHAR(150) NOT NULL,
        Materia NVARCHAR(100) NOT NULL,
        Grado NVARCHAR(60) NOT NULL,
        Editorial NVARCHAR(100) NOT NULL,
        EstadoFisico NVARCHAR(20) NOT NULL,
        Disponible BIT NOT NULL DEFAULT 1
    );
END
GO

IF OBJECT_ID('Usuarios', 'U') IS NULL
BEGIN
    CREATE TABLE Usuarios (
        Id INT IDENTITY(1,1) PRIMARY KEY,
        Nombre NVARCHAR(100) NOT NULL,
        Correo NVARCHAR(120) NOT NULL UNIQUE,
        Telefono NVARCHAR(30) NOT NULL,
        Contrasena NVARCHAR(256) NOT NULL
    );
END
GO

IF NOT EXISTS (SELECT 1 FROM sys.foreign_keys WHERE name = 'FK_Libros_Usuarios')
    ALTER TABLE Libros ADD CONSTRAINT FK_Libros_Usuarios FOREIGN KEY (UsuarioId) REFERENCES Usuarios(Id);
GO

IF NOT EXISTS (SELECT 1 FROM sys.foreign_keys WHERE name = 'FK_LibrosNecesitados_Usuarios')
    ALTER TABLE LibrosNecesitados ADD CONSTRAINT FK_LibrosNecesitados_Usuarios FOREIGN KEY (UsuarioId) REFERENCES Usuarios(Id);
GO

IF NOT EXISTS (SELECT 1 FROM sys.foreign_keys WHERE name = 'FK_Intercambios_LibroSolicitado')
    ALTER TABLE Intercambios ADD CONSTRAINT FK_Intercambios_LibroSolicitado FOREIGN KEY (LibroSolicitadoId) REFERENCES Libros(Id);
GO

IF NOT EXISTS (SELECT 1 FROM sys.foreign_keys WHERE name = 'FK_Intercambios_LibroOfrecido')
    ALTER TABLE Intercambios ADD CONSTRAINT FK_Intercambios_LibroOfrecido FOREIGN KEY (LibroOfrecidoId) REFERENCES Libros(Id);
GO

IF NOT EXISTS (SELECT 1 FROM sys.foreign_keys WHERE name = 'FK_Intercambios_Solicitante')
    ALTER TABLE Intercambios ADD CONSTRAINT FK_Intercambios_Solicitante FOREIGN KEY (SolicitanteId) REFERENCES Usuarios(Id);
GO

IF NOT EXISTS (SELECT 1 FROM Usuarios)
BEGIN
    INSERT INTO Usuarios (Nombre, Correo, Telefono, Contrasena) VALUES
    (N'Angel Mature', N'angel@correo.com', N'809-555-0101', N'8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92'),
    (N'María Gómez', N'maria@correo.com', N'809-555-0202', N'8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92'),
    (N'Carlos Rodríguez', N'carlos@correo.com', N'829-555-0303', N'8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92');

    INSERT INTO Libros (UsuarioId, Titulo, Materia, Grado, Editorial, EstadoFisico, Disponible) VALUES
    (1, N'Matemática 4', N'Matemáticas', N'4to de Primaria', N'Santillana', N'Bueno', 1),
    (1, N'Ciencias Naturales 3', N'Ciencias Naturales', N'3ro de Primaria', N'SM', N'Nuevo', 1),
    (2, N'Lengua Española 5', N'Lengua Española', N'5to de Primaria', N'Santillana', N'Bueno', 1),
    (2, N'Historia Universal 1', N'Ciencias Sociales', N'1ro de Secundaria', N'Actualidad', N'Usado', 1),
    (3, N'Inglés Básico 4', N'Inglés', N'4to de Primaria', N'Oxford', N'Bueno', 1),
    (3, N'Física General', N'Física', N'4to de Secundaria', N'Suseta', N'Nuevo', 1);

    INSERT INTO LibrosNecesitados (UsuarioId, Titulo, Materia, Grado) VALUES
    (1, N'Lengua Española 5', N'Lengua Española', N'5to de Primaria'),
    (2, N'Matemática 4', N'Matemáticas', N'4to de Primaria');

    INSERT INTO Intercambios (LibroSolicitadoId, LibroOfrecidoId, SolicitanteId, Estado, Fecha) VALUES
    (1, 3, 2, N'Pendiente', GETDATE());
END
GO
