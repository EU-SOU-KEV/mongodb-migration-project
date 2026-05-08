-- ==========================================
-- BASE DE DATOS MONOLITICA E-COMMERCE
-- ==========================================

-- ==========================================
-- TABLA USUARIOS
-- ==========================================

CREATE TABLE usuarios (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100),
    correo VARCHAR(100),
    telefono VARCHAR(20),
    ciudad VARCHAR(50),
    fecha_registro TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- ==========================================
-- TABLA CATEGORIAS
-- ==========================================

CREATE TABLE categorias (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100)
);

-- ==========================================
-- TABLA PRODUCTOS
-- ==========================================

CREATE TABLE productos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100),
    precio DECIMAL(10,2),
    stock INT,
    categoria_id INT,
    FOREIGN KEY (categoria_id) REFERENCES categorias(id)
);

-- ==========================================
-- TABLA PEDIDOS
-- ==========================================

CREATE TABLE pedidos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    usuario_id INT,
    fecha TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    estado VARCHAR(50),

    FOREIGN KEY (usuario_id) REFERENCES usuarios(id)
);

-- ==========================================
-- TABLA DETALLE PEDIDOS
-- ==========================================

CREATE TABLE detalle_pedidos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    pedido_id INT,
    producto_id INT,
    cantidad INT,
    subtotal DECIMAL(10,2),

    FOREIGN KEY (pedido_id) REFERENCES pedidos(id),
    FOREIGN KEY (producto_id) REFERENCES productos(id)
);

-- ==========================================
-- TABLA PAGOS
-- ==========================================

CREATE TABLE pagos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    pedido_id INT,
    metodo_pago VARCHAR(50),
    monto DECIMAL(10,2),
    estado VARCHAR(50),

    FOREIGN KEY (pedido_id) REFERENCES pedidos(id)
);

-- ==========================================
-- INSERTAR CATEGORIAS
-- ==========================================

INSERT INTO categorias(nombre) VALUES
('Tecnologia'),
('Hogar'),
('Deportes'),
('Ropa'),
('Videojuegos');

-- ==========================================
-- INSERTAR USUARIOS
-- ==========================================

INSERT INTO usuarios(nombre, correo, telefono, ciudad) VALUES
('Kevin Saenz', 'kevin@test.com', '3001111111', 'Bogota'),
('Laura Gomez', 'laura@test.com', '3002222222', 'Medellin'),
('Carlos Ruiz', 'carlos@test.com', '3003333333', 'Cali'),
('Ana Torres', 'ana@test.com', '3004444444', 'Barranquilla'),
('Miguel Castro', 'miguel@test.com', '3005555555', 'Cartagena');

-- ==========================================
-- INSERTAR PRODUCTOS
-- ==========================================

INSERT INTO productos(nombre, precio, stock, categoria_id) VALUES
('Laptop Gamer', 4500.00, 10, 1),
('Mouse Logitech', 120.00, 50, 1),
('Silla Oficina', 800.00, 20, 2),
('Balon Futbol', 90.00, 35, 3),
('Camiseta Nike', 150.00, 40, 4),
('PlayStation 5', 3200.00, 8, 5);

-- ==========================================
-- INSERTAR PEDIDOS
-- ==========================================

INSERT INTO pedidos(usuario_id, estado) VALUES
(1, 'Enviado'),
(2, 'Pendiente'),
(3, 'Entregado'),
(4, 'Cancelado'),
(5, 'Enviado');

-- ==========================================
-- INSERTAR DETALLE PEDIDOS
-- ==========================================

INSERT INTO detalle_pedidos(pedido_id, producto_id, cantidad, subtotal) VALUES
(1, 1, 1, 4500.00),
(1, 2, 2, 240.00),
(2, 6, 1, 3200.00),
(3, 4, 3, 270.00),
(4, 5, 2, 300.00),
(5, 3, 1, 800.00);

-- ==========================================
-- INSERTAR PAGOS
-- ==========================================

INSERT INTO pagos(pedido_id, metodo_pago, monto, estado) VALUES
(1, 'Tarjeta', 4740.00, 'Aprobado'),
(2, 'PSE', 3200.00, 'Pendiente'),
(3, 'Efectivo', 270.00, 'Aprobado'),
(4, 'Tarjeta', 300.00, 'Rechazado'),
(5, 'PSE', 800.00, 'Aprobado');