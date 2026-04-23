CREATE DATABASE PI;
USE PI;

CREATE TABLE motoristas (
    id_motorista INT PRIMARY KEY AUTO_INCREMENT,
    nome_motorista VARCHAR(50) NOT NULL,
    email_motorista VARCHAR(50) UNIQUE,
    senha_motorista VARCHAR(255) NOT NULL
);
CREATE TABLE usuario (
    id_usuario INT PRIMARY KEY AUTO_INCREMENT,
    nome_usuario VARCHAR(50) NOT NULL,
    email_usuario VARCHAR(50) UNIQUE,
    senha_usuario VARCHAR(255) NOT NULL,
    endereco_usuario VARCHAR(100) NOT NULL
);

CREATE TABLE pedido (
    id_pedido INT PRIMARY KEY AUTO_INCREMENT,
    id_usuario INT,
    endereco_usuario VARCHAR(100),
    FOREIGN KEY (id_usuario) REFERENCES usuario(id_usuario)
);

CREATE TABLE pontos_de_coleta (
    id_ponto_de_coleta INT PRIMARY KEY AUTO_INCREMENT,
    nome_ponto_de_coleta VARCHAR(50) NOT NULL,
    endereco_ponto_de_coleta VARCHAR(100) UNIQUE,
    cnpj_ponto_de_coleta VARCHAR(20) UNIQUE
);

CREATE TABLE coleta (
    id_coleta INT PRIMARY KEY AUTO_INCREMENT,
    id_pedido INT,
    id_motorista INT,
    coletado BOOLEAN NOT NULL,
    entregue BOOLEAN NOT NULL,
    FOREIGN KEY (id_pedido) REFERENCES pedido(id_pedido),
    FOREIGN KEY (id_motorista) REFERENCES motoristas(id_motorista)
);