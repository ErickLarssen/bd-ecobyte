
DELIMITER $$

CREATE FUNCTION total_pedidos(usuario INT)
RETURNS int
DETERMINISTIC
BEGIN
    DECLARE total int;

    SELECT count(id_usuario)
    INTO total
    FROM pedido
    WHERE id_usuario = usuario;

    RETURN total;
END $$

DELIMITER ;

SELECT total_pedidos(1);