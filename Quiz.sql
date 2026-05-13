use cleaner;

show tables;

describe pago;

select * from pago;
select * from cliente;
select  distinct forma_pago  

DELIMITER //

CREATE PROCEDURE SP_INSERTAR_PAGO
(
    IN p_id_transaccion VARCHAR(50),
    IN p_codigo_cliente INT,
    IN p_forma_pago VARCHAR(50),
    IN p_fecha_pago DATE,
    IN p_total DECIMAL(10,2)
)
BEGIN

    DECLARE v_existe_id_tran INT;

    SELECT COUNT(*)
    INTO v_existe_id_tran
    FROM PAGO
    WHERE ID_TRANSACCION = p_id_transaccion;

    IF v_existe_id_tran = 0 THEN

        INSERT INTO pago
        (id_transaccion,codigo_cliente,forma_pago,fecha_pago,total)
        VALUES
        (p_id_transaccion,p_codigo_cliente,p_forma_pago,p_fecha_pago,p_total);

    END IF;

END ;

DELIMITER ;




DROP PROCEDURE SP_INSERTAR_PAGO;

/************************JOB************************/

CREATE TABLE LOGS(
   
    ID INT AUTO_INCREMENT PRIMARY KEY,
   
    MENSAJE VARCHAR(100),
   
    FECHA TIMESTAMP DEFAULT CURRENT_TIMESTAMP
   
);

CREATE EVENT REVISION_JUAN
ON SCHEDULE EVERY 1 MINUTE
DO

    INSERT INTO LOGS(MENSAJE)
    VALUES ('evento ejecutado automaticamente');
   

SHOW VARIABLES LIKE 'EVENT_SCHEDULER';

SHOW EVENTS;

SELECT * FROM LOGS;

SET GLOBAL EVENT_SCHEDULER = ON;

USE cleaner;



DROP EVENT IF EXISTS Auditoria_Juan;

DROP PROCEDURE IF EXISTS Sp_Insertar_pago;

DROP TABLE IF EXISTS auditoria_juan;



CREATE TABLE auditoria_juan (

    id INT AUTO_INCREMENT PRIMARY KEY,

    mensaje VARCHAR(200),

    fecha TIMESTAMP DEFAULT CURRENT_TIMESTAMP

);


DELIMITER //

CREATE PROCEDURE Sp_Insertar_pago()

BEGIN

    INSERT INTO auditoria_juan (mensaje)
    VALUES ('Ejecutado desde Juan');

END //

DELIMITER ;



DELIMITER //

CREATE EVENT Auditoria_Juan

ON SCHEDULE EVERY 1 MINUTE

STARTS NOW()

DO

BEGIN

    INSERT INTO auditoria_juan (mensaje)
    VALUES ('Ejecutado desde Evento');

    CALL Sp_Insertar_pago();

END //

DELIMITER ;



SET GLOBAL event_scheduler = ON;



SHOW EVENTS;

SHOW VARIABLES LIKE 'event_scheduler';



SELECT * 
FROM auditoria_juan
ORDER BY fecha DESC;



ALTER EVENT Auditoria_Juan DISABLE;

ALTER EVENT Auditoria_Juan ENABLE;

DROP EVENT Auditoria_Juan;gi