CREATE DATABASE SoftNova;
GO

USE SoftNova;
GO
CREATE TABLE CLIENTES (
    id_cliente INT IDENTITY(1,1) PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL,
    empresa VARCHAR(50),
    correo VARCHAR(50) UNIQUE NOT NULL,
    telefono VARCHAR(20),
    direccion VARCHAR(200),
    fecha_registro DATE DEFAULT GETDATE()
);

CREATE TABLE PROYECTOS (
    id_proyecto INT IDENTITY(1,1) PRIMARY KEY,
    nombre VARCHAR(150) NOT NULL,
    descripcion VARCHAR(MAX),

    tipo VARCHAR(30) NOT NULL
        CHECK (tipo IN ('Software','Marketing Digital','Ambos')),

    estado VARCHAR(20) DEFAULT 'Pendiente'
        CHECK (estado IN ('Pendiente','En Progreso','Completado','Cancelado')),

    fecha_inicio DATE,
    fecha_fin DATE,
    presupuesto DECIMAL(10,2),

    id_cliente INT NOT NULL,

    FOREIGN KEY (id_cliente)
        REFERENCES CLIENTES(id_cliente)
);

CREATE TABLE EMPLEADOS (
    id_empleado INT IDENTITY(1,1) PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL,
    puesto VARCHAR(80) NOT NULL,
    especialidad VARCHAR(80),
    correo VARCHAR(50) UNIQUE NOT NULL,
    fecha_inicio DATE,

    id_proyecto INT NOT NULL,

    FOREIGN KEY (id_proyecto)
        REFERENCES PROYECTOS(id_proyecto)
);

CREATE TABLE CAMPANAS_MARKETING (
    id_campana INT IDENTITY(1,1) PRIMARY KEY,
    nombre VARCHAR(150) NOT NULL,
    plataforma VARCHAR(80),
    objetivo VARCHAR(200),
    presupuesto DECIMAL(10,2),
    alcance INT,
    interacciones INT,
    fecha_inicio DATE,
    fecha_fin DATE,

    id_proyecto INT NOT NULL,

    FOREIGN KEY (id_proyecto)
        REFERENCES PROYECTOS(id_proyecto)
);

CREATE TABLE ENCUESTAS (
    id_encuesta INT IDENTITY(1,1) PRIMARY KEY,
    titulo VARCHAR(150) NOT NULL,

    tipo VARCHAR(50) NOT NULL
        CHECK (tipo IN ('Satisfaccion','Capacitacion','Uso','Preferencia')),

    fecha DATE DEFAULT GETDATE(),

    id_cliente INT,
    id_proyecto INT,

    FOREIGN KEY (id_cliente)
        REFERENCES CLIENTES(id_cliente),

    FOREIGN KEY (id_proyecto)
        REFERENCES PROYECTOS(id_proyecto)
);