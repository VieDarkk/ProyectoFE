USE alquilaria;

INSERT INTO tipo_vivienda (id, descripcion) VALUES
(1, 'Apartamento'),
(2, 'Casa'),
(3, 'Ático'),
(4, 'Estudio'),
(5, 'Dúplex');

INSERT INTO estado (id, descripcion) VALUES
(1, 'Activo'),
(2, 'Pendiente'),
(3, 'Finalizado'),
(4, 'Cancelado');

INSERT INTO propietario
(dni, nombre, email, telefono)
VALUES

('12345678Z', 'Pepe Jimenez', 'pepejimenez@email.com', '645462234'),

('87654321L', 'Anastasia Lopez Juarez', 'anastasia.lopez@email.com', '632333444'),

('45678959C', 'Juan Lopezillo', 'juanlopezillo@email.com', '600553136');

INSERT INTO inquilino
(dni, nombre, email, telefono, mascota)
VALUES

('11111111P', 'Thresh Cabral', 'threshcabral@email.com', '609011111', TRUE),

('22222222E', 'Pedro Pascote', 'pedropascote@email.com', '699222222', FALSE),

('33333333F', 'Lucia Cosas', 'luciacosas@email.com', '648633333', TRUE);

INSERT INTO vivienda
(
    codigo,
    direccion,
    precio,
    superficie,
    descripcion,
    acepta_mascota,
    tipo_vivienda_id,
    id_propietario
)

VALUES

(
    'VIV001',
    'Calle de Quart 48, 3º',
    920.00,
    78.40,
    'Piso reformado en el centro histórico',
    TRUE,
    1,
    1
),

(
    'VIV002',
    'Avenida del Puerto 132, bajo',
    1350.00,
    112.00,
    'Vivienda amplia con terraza y trastero',
    FALSE,
    2,
    2
),

(
    'VIV003',
    'Calle Sueca 19, 5º',
    870.00,
    65.30,
    'Ático acogedor en Ruzafa',
    TRUE,
    3,
    3
);

INSERT INTO contrato
(
    fecha_inicio,
    fecha_fin,
    precio,
    id_estado,
    id_inquilino,
    codigo_vivienda
)

VALUES

(
    '2025-09-15',
    '2026-09-14',
    890.00,
    1,
    1,
    'VIV001'
),

(
    '2026-03-01',
    '2026-09-01',
    1325.00,
    2,
    2,
    'VIV002'
),

(
    '2024-10-01',
    '2025-09-30',
    860.00,
    3,
    3,
    'VIV003'
);