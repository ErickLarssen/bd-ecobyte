DELIMITER $$

CREATE PROCEDURE cliente_mais_pedidos()
BEGIN
    SELECT id_usuario, COUNT(*) AS total_pedidos
    FROM pedido
    GROUP BY id_usuario
    ORDER BY total_pedidos DESC
    LIMIT 1;
END $$

DELIMITER ;
drop procedure atualizar_status_pedido;


DELIMITER $$

CREATE PROCEDURE atualizar_status_pedido(
    IN coleta_id INT,
    IN status_entregue BOOLEAN
)
BEGIN
    UPDATE coleta
    SET entregue = status_entregue
    WHERE id_coleta = coleta_id;
END $$

DELIMITER ;

CALL atualizar_status_pedido(4, 1);