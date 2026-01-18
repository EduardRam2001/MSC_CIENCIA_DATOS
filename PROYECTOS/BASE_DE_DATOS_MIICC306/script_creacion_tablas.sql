-- Tabla persona
CREATE TABLE persona (
    dpi VARCHAR(255) PRIMARY KEY,
    primer_nombre VARCHAR(255),
    segundo_nombre VARCHAR(255),
    primer_apellido VARCHAR(255),
    segundo_apellido VARCHAR(255),
    fecha_nacimiento DATE,
    direccion VARCHAR(255)
);

-- Tabla telefono
CREATE TABLE telefono (
    id_telefono INT AUTO_INCREMENT PRIMARY KEY,
    dpi VARCHAR(255),
    telefono VARCHAR(255),
    tipo INT,
    FOREIGN KEY (dpi) REFERENCES persona(dpi)
);

-- Tabla email
CREATE TABLE email (
    id_email INT AUTO_INCREMENT PRIMARY KEY,
    dpi VARCHAR(255),
    email VARCHAR(255),
    FOREIGN KEY (dpi) REFERENCES persona(dpi)
);

-- Tabla rol
CREATE TABLE rol (
    id_rol INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(255)
);

-- Tabla rol_persona
CREATE TABLE rol_persona (
    dpi VARCHAR(255),
    id_rol INT,
    PRIMARY KEY (dpi, id_rol),
    FOREIGN KEY (dpi) REFERENCES persona(dpi),
    FOREIGN KEY (id_rol) REFERENCES rol(id_rol)
);

-- Tabla encargado_alumno
CREATE TABLE encargado_alumno (
    dpi_encargado VARCHAR(255),
    dpi_alumno VARCHAR(255),
    parentesco VARCHAR(255),
    PRIMARY KEY (dpi_encargado, dpi_alumno),
    FOREIGN KEY (dpi_encargado) REFERENCES persona(dpi),
    FOREIGN KEY (dpi_alumno) REFERENCES persona(dpi)
);


-- Tabla nivel
CREATE TABLE nivel (
    id_nivel INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(255)
);

-- Tabla alumno_nivel
CREATE TABLE alumno_nivel (
    id_alumno_nivel INT AUTO_INCREMENT PRIMARY KEY,
    id_alumno VARCHAR(255),
    id_nivel INT,
    FOREIGN KEY (id_alumno) REFERENCES persona(dpi),
    FOREIGN KEY (id_nivel) REFERENCES nivel(id_nivel)
);

-- Tabla materia
CREATE TABLE materia (
    id_materia INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(255)
);

-- Tabla materia_nivel
CREATE TABLE materia_nivel (
    id_materia_nivel INT AUTO_INCREMENT PRIMARY KEY,
    id_materia INT,
    id_nivel INT,
    FOREIGN KEY (id_materia) REFERENCES materia(id_materia),
    FOREIGN KEY (id_nivel) REFERENCES nivel(id_nivel)
);

-- Tabla tutor_puede_impartir
CREATE TABLE tutor_puede_impartir (
    id_tutor varchar(255),
    id_materia_nivel INT,
    PRIMARY KEY (id_tutor, id_materia_nivel),
    FOREIGN KEY (id_tutor) REFERENCES persona(dpi),
    FOREIGN KEY (id_materia_nivel) REFERENCES materia_nivel(id_materia_nivel)
);

-- Tabla tutoria
CREATE TABLE tutoria (
    id_tutoria INT AUTO_INCREMENT PRIMARY KEY,
    dpi_tutor VARCHAR(255),
    dpi_alumno VARCHAR(255),
    id_materia_nivel INT,
    fecha DATE,
    hora_inicio TIME,
    hora_fin TIME,
    estado INT,
    direccion VARCHAR(255),
    FOREIGN KEY (dpi_tutor) REFERENCES persona(dpi),
    FOREIGN KEY (dpi_alumno) REFERENCES persona(dpi),
    FOREIGN KEY (id_materia_nivel) REFERENCES materia_nivel(id_materia_nivel)
);
    
 
