CREATE VIEW vw_dados_motorista AS
SELECT nome_motorista, email_motorista
FROM motoristas;

CREATE VIEW vw_dados_usuarios AS
SELECT nome_usuario, email_usuario
FROM usuario;


SELECT * FROM vw_dados_usuarios;