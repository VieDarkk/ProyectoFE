DROP DATABASE IF EXISTS alquilaria;

CREATE DATABASE alquilaria;

USE alquilaria;

CREATE TABLE propietario (

    id INT AUTO_INCREMENT PRIMARY KEY,
    dni VARCHAR(9) NOT NULL UNIQUE,
    nombre VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    telefono VARCHAR(20) NOT NULL

);

CREATE TABLE inquilino (

    id INT AUTO_INCREMENT PRIMARY KEY,
    dni VARCHAR(9) NOT NULL UNIQUE,
    nombre VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    telefono VARCHAR(20) NOT NULL,
    mascota BOOLEAN NOT NULL

);

CREATE TABLE tipo_vivienda (

    id INT PRIMARY KEY,
    descripcion VARCHAR(50) NOT NULL UNIQUE

);

CREATE TABLE estado (

    id INT PRIMARY KEY,
    descripcion VARCHAR(50) NOT NULL UNIQUE

);

CREATE TABLE vivienda (

    codigo VARCHAR(20) PRIMARY KEY,
    direccion VARCHAR(255) NOT NULL,
    precio DECIMAL(10,2) NOT NULL,
    superficie DECIMAL(6,2) NOT NULL,
    descripcion TEXT,
    acepta_mascota BOOLEAN NOT NULL,
    tipo_vivienda_id INT NOT NULL,
    id_propietario INT NOT NULL,

    CONSTRAINT chk_precio_vivienda
    CHECK (precio > 0),

    CONSTRAINT chk_superficie_vivienda
    CHECK (superficie > 0),

    FOREIGN KEY (tipo_vivienda_id)
    REFERENCES tipo_vivienda(id),

    FOREIGN KEY (id_propietario)
    REFERENCES propietario(id)

);

CREATE TABLE contrato (

    id_contrato INT AUTO_INCREMENT PRIMARY KEY,

    fecha_inicio DATE NOT NULL,
    fecha_fin DATE NOT NULL,

    precio DECIMAL(10,2) NOT NULL,

    id_estado INT NOT NULL,
    id_inquilino INT NOT NULL,
    codigo_vivienda VARCHAR(20) NOT NULL,

    CONSTRAINT chk_precio_contrato
    CHECK (precio > 0),

    CONSTRAINT chk_fechas_contrato
    CHECK (fecha_fin > fecha_inicio),

    FOREIGN KEY (id_estado)
    REFERENCES estado(id),

    FOREIGN KEY (id_inquilino)
    REFERENCES inquilino(id),

    FOREIGN KEY (codigo_vivienda)
    REFERENCES vivienda(codigo)

);