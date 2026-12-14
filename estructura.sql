
DROP DATABASE IF EXISTS capstone_project;
CREATE DATABASE capstone_project;

CREATE SCHEMA IF NOT EXISTS public;
SET search_path TO public;

DROP TABLE IF EXISTS pedidos;
DROP TABLE IF EXISTS productos;
DROP TABLE IF EXISTS clientes;


CREATE TABLE clientes (
    id_cliente      INT	GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    nombre          VARCHAR(100) NOT NULL,
    email           VARCHAR(150) UNIQUE,
    comuna			VARCHAR (100),
    fecha_registro  DATE NOT NULL DEFAULT CURRENT_DATE --Registra la fecha que el cliente se registro en el sistema. 
);

CREATE TABLE productos (
    id_producto  INT	GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    nombre       VARCHAR(150) NOT NULL,
    categoria    VARCHAR(80),
    precio       NUMERIC(10,2) CHECK (precio >= 0)
);

CREATE TABLE pedidos (
    id_pedido        INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    id_cliente       INT NOT NULL REFERENCES clientes(id_cliente),
    id_producto      INT NOT NULL REFERENCES productos(id_producto),
    plataforma       VARCHAR(50) NOT NULL,          
    cantidad         INT NOT NULL CHECK (cantidad > 0),
    precio_unitario  NUMERIC(10,2) CHECK (precio_unitario >= 0),
    fecha_pedido     DATE
);

BEGIN;

--Clientes registrados en el sistema, algunos con nulls para realizar limpieza.
INSERT INTO clientes (nombre, email, comuna) VALUES
('Sofía Fernández',   'sofia.fernandez@mail.com',   'Comuna 14'),
('Mateo Rodríguez',   'mateo.rodriguez@mail.com',   NULL),
('Valentina López',   'valentina.lopez@mail.com',   'Comuna 3'),
('Joaquín Martínez',  NULL,                         'Comuna 4'),
('Camila Sánchez',    'camila.sanchez@mail.com',    'Comuna 13'),
('Lucas Romero',      'lucas.romero@mail.com',      NULL),
('Martina Álvarez',   'martina.alvarez@mail.com',   'Comuna 7'),
('Tomás Torres',      NULL,                         'Comuna 8'),
('Julieta Ramírez',   'julieta.ramirez@mail.com',   NULL),
('Nicolás Flores',    'nicolas.flores@mail.com',    'Comuna 10'),
('Agustina Benítez',  NULL,                         'Comuna 11'),
('Facundo Acosta',    'facundo.acosta@mail.com',    'Comuna 2'),
('Lucía Medina',      'lucia.medina@mail.com',      NULL),
('Santiago Herrera',  'santiago.herrera@mail.com',  'Comuna 1'),
('Florencia Castro',  NULL,                         'Comuna 15'),
('Bruno Giménez',     'bruno.gimenez@mail.com',     'Comuna 9'),
('Milagros Ortiz',    'milagros.ortiz@mail.com',    NULL),
('Franco Silva',      'franco.silva@mail.com',      'Comuna 12'),
('Rocío Domínguez',   NULL,                         'Comuna 6'),
('Ezequiel Vega',     'ezequiel.vega@mail.com',     NULL);

--Platos del menu dividos en dos categorias, algunos precios y categoria con null para limpieza. 

INSERT INTO productos (nombre, categoria, precio) VALUES
('Ummi Teppan',              NULL, 	  14500),
('Ebi Yakimeshi',           'Teppan', 12500),
('Ebi Furoi',               'Teppan', 13500),
('Yaki Sakana',             'Teppan', 15500),
('Lomo Salteado',           'Teppan', 14000),
('Pollo Salteado',          'Teppan', 12500),
('Shogun de Pollo',         'Teppan', 12500),
('Shogun de Lomo',          'Teppan', 14500),
('Shogun de Langostinos',   'Teppan', 15500),
('Shogun de Cerdo',         'Teppan', 12500),
('Shogun Mixto',            'Teppan', 15000),
('Yaki Udon de Pollo',      'Teppan', 12000),
('Yaki Udon de Lomo',       'Teppan', 14000),
('Yaki Udon de Camarones',  'Teppan', 14500),
('Yaki Udon de Cerdo',      'Teppan', 12000),
('Yamaní',                  'Teppan', 13000),
('Pollo Teriyaki',          'Teppan', 12500),
('Hot Surimi',              'Sushi', NULL),
('Ebi Alaska Crispy',       'Sushi', 24000),
('Sake Alaska Crispy',      'Sushi', 24500),
('Kazuma',                  'Sushi', 26000),
('Veggie',                  'Sushi', 18000),
('Fuyu',                    'Sushi', 22000),
('Sushi Surtido',            NULL,   28000),
('New Tokio',               'Sushi', 25000),
('Kawaii',                  'Sushi', 23000),
('Ishikari',                'Sushi', 27000),
('Sakai',                   'Sushi', 29000),
('Iwaki',                   'Sushi', 30000),
('Tenysu',                  'Sushi', NULL),
('Salmon Premium',          'Sushi', 35000),
('Go Pop',                  'Sushi', 21000);

INSERT INTO pedidos (id_cliente, id_producto, plataforma, cantidad, precio_unitario, fecha_pedido)
SELECT v.id_cliente,
       p.id_producto,
       v.plataforma,
       v.cantidad,
       p.precio,
       v.fecha_pedido::timestamp
FROM (VALUES
    
--Pedidos de distintas plataformas periodo julio hasta diciembre del 2026.
--Fechas con nulls para realizar limpieza.
    (3,  'Shogun de Pollo',        'PedidosYa',    2, '2026-07-03 20:15'),
    (7,  'Sushi Surtido',          'Rappi',        1, '2026-07-05 21:10'),
    (1,  'Pollo Teriyaki',         'Sucursal',     1, '2026-07-08 13:30'),
    (12, 'Kazuma',                 'PedidosYa',    1, '2026-07-11 22:05'),
    (5,  'Ummi Teppan',            'Mercado Dely', 2, '2026-07-14 20:40'),
    (9,  'Yaki Udon de Lomo',      'Rappi',        1, '2026-07-17 14:00'),
    (2,  'New Tokio',              'Sucursal',     1, '2026-07-20 21:45'),
    (14, 'Shogun Mixto',           'PedidosYa',    3, '2026-07-23 20:20'),
    (7,  'Lomo Salteado',          'Rappi',        2, '2026-07-26 19:55'),
    (18, 'Fuyu',                   'Mercado Dely', 1, '2026-07-29 21:30'),
    (4,  'Sushi Surtido',          'PedidosYa',    2, '2026-08-02 21:00'),
    (10, 'Yamaní',                 'Sucursal',     1, '2026-08-04 13:15'),
    (7,  'Shogun de Lomo',         'Rappi',        1, '2026-08-06 20:50'),
    (16, 'Go Pop',                 'PedidosYa',    1, '2026-08-09 22:10'),
    (1,  'Ebi Yakimeshi',          'Mercado Dely', 2, '2026-08-12 20:05'),
    (13, 'Kawaii',                 'Rappi',        1, NULL),
    (3,  'Yaki Udon de Pollo',     'PedidosYa',    1, '2026-08-17 14:20'),
    (20, 'Salmon Premium',         'Sucursal',     1, '2026-08-19 22:00'),
    (5,  'Shogun de Langostinos',  'PedidosYa',    2, '2026-08-22 20:35'),
    (8,  'Ishikari',               'Rappi',        1, '2026-08-25 21:50'),
    (12, 'Pollo Salteado',         'Mercado Dely', 1, '2026-08-28 13:45'),
    (7,  'Kazuma',                 'PedidosYa',    2, '2026-09-01 21:15'),
    (2,  'Ummi Teppan',            'Sucursal',     1, '2026-09-03 20:00'),
    (15, 'Sakai',                  'Rappi',        1, '2026-09-05 22:20'),
    (4,  'Shogun de Cerdo',        'PedidosYa',    2, '2026-09-08 20:30'),
    (11, 'Sushi Surtido',          'Mercado Dely', 1, '2026-09-10 21:40'),
    (6,  'Yaki Udon de Camarones', 'Rappi',        1, '2026-09-12 14:10'),
    (1,  'New Tokio',              'PedidosYa',    2, '2026-09-15 21:05'),
    (9,  'Lomo Salteado',          'Sucursal',     1, '2026-09-17 13:50'),
    (14, 'Veggie',                 'Rappi',        1, '2026-09-19 20:45'),
    (10, 'Pollo Teriyaki',         'PedidosYa',    3, '2026-09-22 20:25'),
    (3,  'Salmon Premium',         'Mercado Dely', 1, '2026-09-25 22:15'),
    (7,  'Yaki Udon de Cerdo',     'Rappi',        2, '2026-09-28 19:40'),
    (5,  'Kawaii',                 'PedidosYa',    2, '2026-10-01 21:20'),
    (12, 'Shogun Mixto',           'Sucursal',     1, '2026-10-03 20:10'),
    (2,  'Go Pop',                 'Rappi',        1, '2026-10-05 22:30'),
    (8,  'Ummi Teppan',            'PedidosYa',    2, '2026-10-07 20:55'),
    (7,  'Sushi Surtido',          'PedidosYa',    3, '2026-10-09 21:35'),
    (16, 'Yamaní',                 'Mercado Dely', 1, '2026-10-11 13:20'),
    (1,  'Ishikari',               'Rappi',        1, '2026-10-13 21:55'),
    (13, 'Shogun de Pollo',        'PedidosYa',    2, '2026-10-15 20:15'),
    (4,  'Fuyu',                   'Sucursal',     1, '2026-10-18 21:10'),
    (20, 'Ebi Yakimeshi',          'Rappi',        1, '2026-10-20 14:05'),
    (10, 'Kazuma',                 'PedidosYa',    1, NULL),
    (6,  'Yaki Udon de Lomo',      'Mercado Dely', 2, '2026-10-26 20:45'),
    (18, 'Sakai',                  'Rappi',        1, '2026-10-29 21:30'),
    (7,  'Sushi Surtido',          'Rappi',        2, '2026-11-01 21:05'),
    (3,  'Shogun de Lomo',         'PedidosYa',    2, '2026-11-02 20:20'),
    (1,  'Kazuma',                 'PedidosYa',    2, '2026-11-04 21:40'),
    (14, 'Pollo Teriyaki',         'Sucursal',     1, '2026-11-05 13:35'),
    (9,  'New Tokio',              'Rappi',        1, '2026-11-07 22:10'),
    (5,  'Shogun Mixto',           'PedidosYa',    3, '2026-11-08 20:50'),
    (12, 'Salmon Premium',         'Mercado Dely', 2, '2026-11-10 21:15'),
    (2,  'Lomo Salteado',          'PedidosYa',    2, '2026-11-11 20:00'),
    (7,  'Tenysu',                 'Rappi',        1, '2026-11-13 21:45'),
    (16, 'Ummi Teppan',            'PedidosYa',    2, '2026-11-14 20:30'),
    (10, 'Sushi Surtido',          'Sucursal',     2, '2026-11-16 21:25'),
    (4,  'Shogun de Langostinos',  'Rappi',        2, '2026-11-17 20:40'),
    (20, 'Kawaii',                 'PedidosYa',    1, '2026-11-19 22:05'),
    (8,  'Yaki Udon de Pollo',     'Mercado Dely', 2, '2026-11-20 14:15'),
    (1,  'Go Pop',                 'PedidosYa',    2, '2026-11-22 21:50'),
    (13, 'Ebi Alaska Crispy',      'Rappi',        1, '2026-11-24 21:00'),
    (6,  'Shogun de Cerdo',        'PedidosYa',    1, '2026-11-25 19:50'),
    (15, 'Ishikari',               'Sucursal',     1, '2026-11-27 22:25'),
    (7,  'Ummi Teppan',            'Rappi',        3, '2026-11-28 20:10'),
    (11, 'Sake Alaska Crispy',     'PedidosYa',    2, '2026-11-30 21:35'),
    (7,  'Sushi Surtido',          'PedidosYa',    2, '2026-12-01 21:10'),
    (2,  'Kazuma',                 'Rappi',        1, '2026-12-01 22:00'),
    (5,  'Pollo Salteado',         'Sucursal',     2, '2026-12-02 13:40'),
    (3,  'Fuyu',                   'Mercado Dely', 1, '2026-12-03 21:20'),
    (18, 'Yaki Udon de Lomo',      'PedidosYa',    1, '2026-12-03 20:30'),
    (9,  'Shogun de Pollo',        'Rappi',        2, '2026-12-04 20:15'),
    (1,  'New Tokio',              'PedidosYa',    1, '2026-12-05 21:45'),
    (14, 'Salmon Premium',         'PedidosYa',    1, '2026-12-05 22:10'),
    (12, 'Yamaní',                 'Sucursal',     1, '2026-12-06 13:25'),
    (7,  'Lomo Salteado',          'PedidosYa',    2, '2026-12-06 20:55'),
    (4,  'Sakai',                  'Rappi',        1, '2026-12-07 21:35'),
    (20, 'Veggie',                 'Mercado Dely', 1, '2026-12-07 20:05'),
    (10, 'Shogun Mixto',           'PedidosYa',    2, NULL),
    (16, 'Ebi Yakimeshi',          'Rappi',        1, '2026-12-08 14:30'),
    (2,  'Pollo Teriyaki',         'Sucursal',     2, '2026-12-08 19:30'),
    (6,  'Go Pop',                 'PedidosYa',    1, '2026-12-09 21:00'),
    (8,  'Ishikari',               'Rappi',        1, '2026-12-09 22:15'),
    (13, 'Yaki Udon de Camarones', 'Mercado Dely', 1, '2026-12-09 20:20'),
    (1,  'Shogun de Lomo',         'PedidosYa',    2, '2026-12-09 20:50')
) AS v(id_cliente, producto, plataforma, cantidad, fecha_pedido)
JOIN productos p ON p.nombre = v.producto;

COMMIT; 

select * from clientes;
select * from productos;
select * from pedidos;

