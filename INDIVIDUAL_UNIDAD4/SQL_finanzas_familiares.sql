-- SQL script for Sistema de Gestión de Finanzas Familiares (MySQL)
DROP DATABASE IF EXISTS finanzas_familiares;
CREATE DATABASE finanzas_familiares;
USE finanzas_familiares;

CREATE USER IF NOT EXISTS 'finanzas_user'@'localhost' IDENTIFIED BY 'Clave123*';
GRANT ALL PRIVILEGES ON finanzas_familiares.* TO 'finanzas_user'@'localhost';
FLUSH PRIVILEGES;

CREATE TABLE Cuenta (
    id_cuenta INT AUTO_INCREMENT PRIMARY KEY,
    nombre_cuenta VARCHAR(100),
    tipo_cuenta VARCHAR(50),
    saldo_actual DECIMAL(10,2)
);

CREATE TABLE Categoria (
    id_categoria INT AUTO_INCREMENT PRIMARY KEY,
    nombre_categoria VARCHAR(100),
    tipo ENUM('Ingreso', 'Gasto')
);

CREATE TABLE Ingreso (
    id_ingreso INT AUTO_INCREMENT PRIMARY KEY,
    monto DECIMAL(10,2),
    fecha DATE,
    id_cuenta INT,
    id_categoria INT,
    FOREIGN KEY (id_cuenta) REFERENCES Cuenta(id_cuenta),
    FOREIGN KEY (id_categoria) REFERENCES Categoria(id_categoria)
);

CREATE TABLE Gasto (
    id_gasto INT AUTO_INCREMENT PRIMARY KEY,
    monto DECIMAL(10,2),
    fecha DATE,
    id_cuenta INT,
    id_categoria INT,
    FOREIGN KEY (id_cuenta) REFERENCES Cuenta(id_cuenta),
    FOREIGN KEY (id_categoria) REFERENCES Categoria(id_categoria)
);

CREATE TABLE Presupuesto (
    id_presupuesto INT AUTO_INCREMENT PRIMARY KEY,
    mes INT,
    anio INT,
    monto_asignado DECIMAL(10,2),
    id_categoria INT,
    FOREIGN KEY (id_categoria) REFERENCES Categoria(id_categoria)
);

-- Sample INSERTs
INSERT INTO Cuenta (nombre_cuenta, tipo_cuenta, saldo_actual) VALUES ('Cuenta de Ahorros', 'Ahorros', 1500000);
INSERT INTO Categoria (nombre_categoria, tipo) VALUES ('Alimentación', 'Gasto');
INSERT INTO Categoria (nombre_categoria, tipo) VALUES ('Transporte', 'Gasto'), ('Servicios', 'Gasto'), ('Salario', 'Ingreso');
INSERT INTO Ingreso (monto, fecha, id_cuenta, id_categoria) VALUES (950000, '2025-01-05', 1, 3), (1000000, '2025-01-20', 1, 3), (870000, '2025-01-25', 1, 3);

-- Sample UPDATEs and DELETEs (commented - to run manually)
-- UPDATE Cuenta SET saldo_actual = 2000000 WHERE id_cuenta = 1;
-- UPDATE Gasto SET monto = monto + 10000 WHERE fecha = '2025-01-10';
-- UPDATE Categoria SET nombre_categoria = CONCAT(nombre_categoria, ' Familiar');
-- UPDATE Gasto g JOIN Categoria c ON g.id_categoria = c.id_categoria SET g.monto = g.monto * 1.05 WHERE c.nombre_categoria = 'Transporte';

-- DELETE FROM Presupuesto WHERE id_presupuesto = 1;
-- DELETE FROM Gasto WHERE monto < 5000;
-- DELETE FROM Ingreso;
-- TRUNCATE TABLE Presupuesto;
