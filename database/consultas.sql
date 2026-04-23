#mostra id do pedido so acima do id 5 
SELECT * FROM pedido
WHERE id_usuario >= 5;

#coloca em ordem decrescente os pedidos de acordo com o id do pedido
SELECT *
FROM pedido
ORDER BY id_pedido DESC;

#mostra os produtos que ainda não foram coletados 
SELECT 
    p.id_pedido,
    u.nome_usuario
FROM pedido p
JOIN usuario u ON p.id_usuario = u.id_usuario
LEFT JOIN coleta c ON p.id_pedido = c.id_pedido
WHERE c.coletado = 0 OR c.coletado IS NULL;

#mostra o tanto que o motorista ja fez de coleta 
SELECT 
    m.nome_motorista,
    COUNT(c.id_coleta) AS total_coletas
FROM motoristas m
JOIN coleta c ON m.id_motorista = c.id_motorista
GROUP BY m.nome_motorista
ORDER BY total_coletas DESC;

#motorista que ainda nao fizeram nenhuma coleta 
SELECT 
    m.nome_motorista
FROM motoristas m
LEFT JOIN coleta c ON m.id_motorista = c.id_motorista
WHERE c.id_coleta IS NULL;