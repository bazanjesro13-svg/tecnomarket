-- Crear base de datos y usarla
CREATE DATABASE IF NOT EXISTS SISTEMAF;
USE SISTEMAF;

-- IMPORTANTE:
-- Este archivo reinicia las tablas para que pueda importarse varias veces
-- sin errores de claves duplicadas ni referencias a registros antiguos.
-- Haz una copia de seguridad antes si ya tienes información que deseas conservar.
SET FOREIGN_KEY_CHECKS = 0;
DROP TABLE IF EXISTS DETALLEV;
DROP TABLE IF EXISTS FACTURA;
DROP TABLE IF EXISTS CLIENTE;
DROP TABLE IF EXISTS EMPLEADO;
DROP TABLE IF EXISTS USUARIO;
DROP TABLE IF EXISTS PRODUCTO;
DROP TABLE IF EXISTS DISTRITO;
SET FOREIGN_KEY_CHECKS = 1;

-- Tabla de Distritos
CREATE TABLE IF NOT EXISTS DISTRITO (
  codigod INTEGER UNSIGNED NOT NULL AUTO_INCREMENT,
  nombred VARCHAR(45) NULL,
  PRIMARY KEY(codigod)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Tabla de Productos
CREATE TABLE IF NOT EXISTS PRODUCTO (
  codigop INTEGER UNSIGNED NOT NULL AUTO_INCREMENT,
  nombrep VARCHAR(45) NULL,
  precio DOUBLE NULL,
  stock INTEGER UNSIGNED NULL,
  PRIMARY KEY(codigop)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Tabla de Usuarios
CREATE TABLE IF NOT EXISTS USUARIO (
  codigou INTEGER UNSIGNED NOT NULL AUTO_INCREMENT,
  nombreu VARCHAR(100) NOT NULL,
  clave VARCHAR(100) NOT NULL,
  rol VARCHAR(20) NOT NULL DEFAULT 'SOPORTE',
  PRIMARY KEY(codigou),
  UNIQUE KEY uk_usuario_nombreu (nombreu)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Tabla de Empleados
CREATE TABLE IF NOT EXISTS EMPLEADO (
  codigoe INTEGER UNSIGNED NOT NULL AUTO_INCREMENT,
  distrito_codigod INTEGER UNSIGNED NOT NULL,
  nombree VARCHAR(45) NULL,
  apellidoe VARCHAR(45) NULL,
  direccione VARCHAR(45) NULL,
  fechan DATE NULL,
  telefono VARCHAR(11) NULL,
  PRIMARY KEY(codigoe),
  INDEX idx_empleado_distrito(distrito_codigod),
  CONSTRAINT fk_empleado_distrito FOREIGN KEY(distrito_codigod)
    REFERENCES DISTRITO(codigod)
      ON DELETE RESTRICT
      ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Tabla de Clientes
CREATE TABLE IF NOT EXISTS CLIENTE (
  codigoc INTEGER UNSIGNED NOT NULL AUTO_INCREMENT,
  distrito_codigod INTEGER UNSIGNED NOT NULL,
  nombrec VARCHAR(45) NULL,
  apellidoc VARCHAR(45) NULL,
  direccion VARCHAR(45) NULL,
  telefono VARCHAR(11) NULL,
  PRIMARY KEY(codigoc),
  INDEX idx_cliente_distrito(distrito_codigod),
  CONSTRAINT fk_cliente_distrito FOREIGN KEY(distrito_codigod)
    REFERENCES DISTRITO(codigod)
      ON DELETE RESTRICT
      ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Tabla de Facturas
CREATE TABLE IF NOT EXISTS FACTURA (
  codigof INTEGER UNSIGNED NOT NULL AUTO_INCREMENT,
  empleado_codigoe INTEGER UNSIGNED NOT NULL,
  cliente_codigoc INTEGER UNSIGNED NOT NULL,
  fecha DATE NULL,
  hora TIME NULL,
  subtotal DOUBLE NULL,
  igv DOUBLE NULL,
  total DOUBLE NULL,
  PRIMARY KEY(codigof),
  INDEX idx_factura_cliente(cliente_codigoc),
  INDEX idx_factura_empleado(empleado_codigoe),
  CONSTRAINT fk_factura_cliente FOREIGN KEY(cliente_codigoc)
    REFERENCES CLIENTE(codigoc)
      ON DELETE RESTRICT
      ON UPDATE CASCADE,
  CONSTRAINT fk_factura_empleado FOREIGN KEY(empleado_codigoe)
    REFERENCES EMPLEADO(codigoe)
      ON DELETE RESTRICT
      ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Tabla de Detalle de Venta
CREATE TABLE IF NOT EXISTS DETALLEV (
  factura_codigof INTEGER UNSIGNED NOT NULL,
  producto_codigop INTEGER UNSIGNED NOT NULL,
  cantidad INTEGER UNSIGNED NULL,
  precio DOUBLE NULL,
  totalp DOUBLE NULL,
  PRIMARY KEY(factura_codigof, producto_codigop),
  INDEX idx_detalle_factura(factura_codigof),
  INDEX idx_detalle_producto(producto_codigop),
  CONSTRAINT fk_detalle_factura FOREIGN KEY(factura_codigof)
    REFERENCES FACTURA(codigof)
      ON DELETE RESTRICT
      ON UPDATE CASCADE,
  CONSTRAINT fk_detalle_producto FOREIGN KEY(producto_codigop)
    REFERENCES PRODUCTO(codigop)
      ON DELETE RESTRICT
      ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ===============================
-- INSERTS DE EJEMPLO (DATOS)
-- ===============================

-- 1) INSERT – DISTRITO
INSERT INTO DISTRITO (nombred) VALUES
('Miraflores'),
('San Isidro'),
('Surco'),
('Comas'),
('Los Olivos');

-- 2) INSERT – PRODUCTO
INSERT INTO PRODUCTO (nombrep, precio, stock) VALUES
('Laptop Lenovo', 3200.00, 10),
('Mouse Logitech', 80.00, 50),
('Teclado Mecánico Redragon', 150.00, 30),
('Monitor Samsung 24"', 600.00, 20),
('Audífonos HyperX', 250.00, 40);

-- 3) INSERT – USUARIO
-- Las claves se guardan en texto plano, como espera el sistema.
-- ON DUPLICATE KEY UPDATE evita el error si el usuario ya existe.
INSERT INTO USUARIO (nombreu, clave, rol) VALUES
('admin', 'admin123', 'ADMIN'),
('vendedor', 'venta2024', 'VENDEDOR'),
('soporte', 'helpme', 'SOPORTE')
ON DUPLICATE KEY UPDATE
  clave = VALUES(clave),
  rol = VALUES(rol);


-- 4) INSERT – EMPLEADO
INSERT INTO EMPLEADO (distrito_codigod, nombree, apellidoe, direccione, fechan, telefono) VALUES
(1, 'Carlos', 'Ramírez', 'Av. Pardo 123', '1990-04-10', '987654321'),
(2, 'Lucía', 'Fernández', 'Calle Los Cedros 414', '1995-09-20', '956742310'),
(3, 'Miguel', 'Torres', 'Jr. Los Álamos 111', '1988-12-02', '945123789'),
(4, 'Ana', 'Guzmán', 'Av. Universitaria 214', '1993-07-30', '923456198'),
(5, 'José', 'Pérez', 'Calle Central 999', '1991-11-18', '934567812');

-- 5) INSERT – CLIENTE
INSERT INTO CLIENTE (distrito_codigod, nombrec, apellidoc, direccion, telefono) VALUES
(1, 'María', 'Lozano', 'Av. Arequipa 450', '987111222'),
(2, 'Pedro', 'Santos', 'Calle Los Robles 200', '988333444'),
(3, 'Sandra', 'Mendoza', 'Jr. Primavera 320', '989555666'),
(4, 'Luis', 'Castillo', 'Av. Las Torres 890', '990777888'),
(5, 'Rosa', 'Valdez', 'Psje. Olivos 410', '991999000');

-- 6) INSERT – FACTURA
-- Usamos IGV 18% sobre subtotal
INSERT INTO FACTURA (empleado_codigoe, cliente_codigoc, fecha, hora, subtotal, igv, total) VALUES
(1, 1, '2025-01-10', '10:30:00', 3200.00, 576.00, 3776.00),
(2, 3, '2025-01-12', '15:45:00', 1160.00, 208.80, 1368.80),
(3, 2, '2025-01-15', '09:10:00', 600.00, 108.00, 708.00);

-- 7) INSERT – DETALLEV
-- Los precios registrados aquí coinciden con PRODUCTO.precio.
INSERT INTO DETALLEV
(factura_codigof, producto_codigop, cantidad, precio, totalp)
VALUES
(1, 1, 1, 3200.00, 3200.00),
(2, 2, 2, 80.00, 160.00),
(2, 3, 1, 150.00, 150.00),
(2, 5, 1, 250.00, 250.00),
(2, 4, 1, 600.00, 600.00),
(3, 4, 1, 600.00, 600.00);

-- ===============================
-- RESTABLECER CLAVES EN TEXTO PLANO
-- (util si antes arranco el backend con BCrypt y las claves quedaron encriptadas)
-- ===============================
UPDATE USUARIO SET clave = 'admin123',  rol = 'ADMIN'    WHERE nombreu = 'admin';
UPDATE USUARIO SET clave = 'venta2024', rol = 'VENDEDOR' WHERE nombreu = 'vendedor';
UPDATE USUARIO SET clave = 'helpme',    rol = 'SOPORTE'  WHERE nombreu = 'soporte';