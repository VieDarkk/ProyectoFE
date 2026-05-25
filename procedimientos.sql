USE alquilaria;

DELIMITER //

CREATE PROCEDURE sp_insert_propietario(

    IN p_dni VARCHAR(9),
    IN p_nombre VARCHAR(100),
    IN p_email VARCHAR(100),
    IN p_telefono VARCHAR(20)

)
BEGIN

    INSERT INTO propietario
    (dni, nombre, email, telefono)

    VALUES
    (p_dni, p_nombre, p_email, p_telefono);

END //

CREATE PROCEDURE sp_list_propietarios()
BEGIN

    SELECT * FROM propietario;

END //

CREATE PROCEDURE sp_update_propietario(

    IN p_id INT,
    IN p_nombre VARCHAR(100),
    IN p_email VARCHAR(100),
    IN p_telefono VARCHAR(20)

)
BEGIN

    UPDATE propietario

    SET
    nombre = p_nombre,
    email = p_email,
    telefono = p_telefono

    WHERE id = p_id;

END //

CREATE PROCEDURE sp_delete_propietario(

    IN p_id INT

)
BEGIN

    DELETE FROM propietario
    WHERE id = p_id;

END //

CREATE PROCEDURE sp_insert_inquilino(

    IN p_dni VARCHAR(9),
    IN p_nombre VARCHAR(100),
    IN p_email VARCHAR(100),
    IN p_telefono VARCHAR(20),
    IN p_mascota BOOLEAN

)
BEGIN

    INSERT INTO inquilino
    (dni, nombre, email, telefono, mascota)

    VALUES
    (p_dni, p_nombre, p_email, p_telefono, p_mascota);

END //

CREATE PROCEDURE sp_list_inquilinos()
BEGIN

    SELECT * FROM inquilino;

END //

CREATE PROCEDURE sp_insert_vivienda(

    IN p_codigo VARCHAR(20),
    IN p_direccion VARCHAR(255),
    IN p_precio DECIMAL(10,2),
    IN p_superficie DECIMAL(6,2),
    IN p_descripcion TEXT,
    IN p_acepta_mascota BOOLEAN,
    IN p_tipo_vivienda_id INT,
    IN p_id_propietario INT

)
BEGIN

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
        p_codigo,
        p_direccion,
        p_precio,
        p_superficie,
        p_descripcion,
        p_acepta_mascota,
        p_tipo_vivienda_id,
        p_id_propietario
    );

END //

CREATE PROCEDURE sp_list_viviendas()
BEGIN

    SELECT

        v.codigo,
        v.direccion,
        v.precio,
        v.superficie,
        v.descripcion,
        v.acepta_mascota,

        t.descripcion AS tipo_vivienda,

        p.nombre AS propietario

    FROM vivienda v

    INNER JOIN tipo_vivienda t
    ON v.tipo_vivienda_id = t.id

    INNER JOIN propietario p
    ON v.id_propietario = p.id;

END //

CREATE PROCEDURE sp_insert_contrato(

    IN p_fecha_inicio DATE,
    IN p_fecha_fin DATE,
    IN p_precio DECIMAL(10,2),
    IN p_id_estado INT,
    IN p_id_inquilino INT,
    IN p_codigo_vivienda VARCHAR(20)

)
BEGIN

    IF EXISTS (

        SELECT 1

        FROM contrato

        WHERE codigo_vivienda = p_codigo_vivienda

        AND id_estado = 1

        AND (

            (p_fecha_inicio BETWEEN fecha_inicio AND fecha_fin)

            OR

            (p_fecha_fin BETWEEN fecha_inicio AND fecha_fin)

            OR

            (fecha_inicio BETWEEN p_fecha_inicio AND p_fecha_fin)

        )

    )

    THEN

        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'La vivienda ya tiene un contrato activo en esas fechas';

    ELSE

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
            p_fecha_inicio,
            p_fecha_fin,
            p_precio,
            p_id_estado,
            p_id_inquilino,
            p_codigo_vivienda
        );

    END IF;

END //

CREATE PROCEDURE sp_list_contratos()
BEGIN

    SELECT

        c.id_contrato,
        c.fecha_inicio,
        c.fecha_fin,
        c.precio,

        e.descripcion AS estado,

        i.nombre AS inquilino,

        v.direccion AS vivienda

    FROM contrato c

    INNER JOIN estado e
    ON c.id_estado = e.id

    INNER JOIN inquilino i
    ON c.id_inquilino = i.id

    INNER JOIN vivienda v
    ON c.codigo_vivienda = v.codigo;

END //

CREATE PROCEDURE sp_contratos_activos()
BEGIN

    SELECT

        c.id_contrato,
        c.fecha_inicio,
        c.fecha_fin,
        c.precio,

        i.nombre AS inquilino,

        v.codigo,
        v.direccion

    FROM contrato c

    INNER JOIN inquilino i
    ON c.id_inquilino = i.id

    INNER JOIN vivienda v
    ON c.codigo_vivienda = v.codigo

    WHERE c.id_estado = 1;

END //

CREATE PROCEDURE sp_viviendas_por_propietario(

    IN p_id_propietario INT

)
BEGIN

    SELECT

        v.codigo,
        v.direccion,
        v.precio,
        v.superficie,

        t.descripcion AS tipo_vivienda

    FROM vivienda v

    INNER JOIN tipo_vivienda t
    ON v.tipo_vivienda_id = t.id

    WHERE v.id_propietario = p_id_propietario;

END //

CREATE PROCEDURE sp_ingresos_vivienda(

    IN p_codigo VARCHAR(20)

)
BEGIN

    SELECT

        v.codigo,
        v.direccion,

        SUM(c.precio) AS ingresos_totales

    FROM vivienda v

    INNER JOIN contrato c
    ON v.codigo = c.codigo_vivienda

    WHERE v.codigo = p_codigo

    GROUP BY
    v.codigo,
    v.direccion;

END //

DELIMITER ;