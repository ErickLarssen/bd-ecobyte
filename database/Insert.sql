INSERT INTO motoristas (nome_motorista, email_motorista, senha_motorista) VALUES
('Carlos Silva', 'carlos@gmail.com', '123456'),
('Ana Souza', 'ana@gmail.com', '123456'),
('João Pereira', 'joao@gmail.com', '123456'),
('Marcos Lima', 'marcos@gmail.com', '123456'),
('Fernanda Costa', 'fernanda@gmail.com', '123456');

INSERT INTO usuario (nome_usuario, email_usuario, senha_usuario, endereco_usuario) VALUES
('Lucas Alves', 'lucas@gmail.com', '123456', 'Rua A, 123'),
('Mariana Rocha', 'mariana@gmail.com', '123456', 'Rua B, 456'),
('Pedro Santos', 'pedro@gmail.com', '123456', 'Rua C, 789'),
('Juliana Mendes', 'juliana@gmail.com', '123456', 'Rua D, 101'),
('Rafael Gomes', 'rafael@gmail.com', '123456', 'Rua E, 202');

INSERT INTO pedido (id_usuario, endereco_usuario) VALUES
(1, 'Rua A, 123'),
(1, 'Rua A, 123'),
(2, 'Rua B, 456'),
(3, 'Rua C, 789'),
(4, 'Rua D, 101'),
(5, 'Rua E, 202');

INSERT INTO pontos_de_coleta (nome_ponto_de_coleta, endereco_ponto_de_coleta, cnpj_ponto_de_coleta) VALUES
('Eco Ponto Centro', 'Av. Central, 100', '12345678000101'),
('Coleta Verde', 'Rua Verde, 200', '12345678000102'),
('Recicla SP', 'Av. Paulista, 300', '12345678000103'),
('Ponto Limpo', 'Rua Limpa, 400', '12345678000104'),
('Eco Vida', 'Av. Vida, 500', '12345678000105');

INSERT INTO coleta (id_pedido, id_motorista, coletado, entregue) VALUES
(1, 1, TRUE, FALSE),
(2, 2, TRUE, TRUE),
(3, 3, FALSE, FALSE),
(4, 4, TRUE, FALSE),
(5, 5, TRUE, TRUE);

select * from motoristas;