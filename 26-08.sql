CREATE DATABASE caixa;
USE caixa;

CREATE TABLE clientes(
id INT PRIMARY KEY IDENTITY (1,1),
nome VARCHAR (255),
cpf VARCHAR (255),
data_nascimento DATE
); 

SELECT * FROM clientes;

INSERT INTO clientes (nome, cpf, data_nascimento)
VALUES ('João da Silva', '123.456.789-00', '1990-03-15'),
('Maria Oliveira', '111.222.333-44', '1985-07-22'),
('Carlos Souza', '000.111.222-33', '2000-11-09'),
('Ana Beatriz Lima', '999.888.777-66', '1993-01-30'),
('Pedro Henrique Rocha', '321.654.987-00', '1998-12-05'),
('Larissa Martins',	'101.202.303-40', '1979-08-17'),
('Lucas Almeida', '404.505.606-70', '1988-04-01'),
('Juliana Costa', '707.808.909-80', '1995-09-24'),
('Rafael Mendes', '555.444.333-22', '2002-06-12'),
('Camila Freitas', '234.567.890-12', '1991-02-03')


CREATE TABLE contas(
numero_conta VARCHAR (255) PRIMARY KEY,
id_cliente INT NOT NULL,
tipo_conta VARCHAR (255),
saldo DECIMAL (20,0) NOT NULL
FOREIGN KEY (id_cliente) REFERENCES clientes(id)
);

INSERT INTO contas (numero_conta, id_cliente, tipo_conta, saldo)
VALUES(000111222333, 1, 'Corrente', '2500'), 
(111222333444, 2, 'Poupança', '5000'),
(222333444555, 3, 'Salário', '1800'),
(333444555666, 4, 'Corrente', '1200'),
(444555666777, 5, 'Poupança', '780'),
(555666777888, 6, 'Corrente', '9650'),
(666777888999, 7, 'Salário', '15200'), 
(777888999000, 8, 'Corrente', '845'),
(888999000111, 9, 'Poupança', '3040'),
(999000111222, 10, 'Corrente', '1299');

SELECT * FROM contas;

DROP TABLE clientes;

CREATE TABLE transacoes(
id INT PRIMARY KEY IDENTITY (1,1),
conta_origem VARCHAR (255) NOT NULL,
conta_destino VARCHAR (255),
valor DECIMAL (20,0) NOT NULL,
data_hora DATETIME NOT NULL
);

SELECT * FROM transacoes;

INSERT INTO transacoes (conta_origem, conta_destino, valor, data_hora)
VALUES('111222333444', '333444555666', 300.00, '2025-08-20T14:15:00'),
('222333444555', '444555666777', 250.75, '2025-08-21T09:00:00'),
('333444555666', '555666777888', 1000.00, '2025-08-21T16:45:00'),
('444555666777', '666777888999', 150.25, '2025-08-22T11:20:00'),
('555666777888', '777888999000', 2000.00, '2025-08-22T17:10:00'),
('666777888999', '888999000111', 850.00, '2025-08-23T08:40:00'),
('777888999000', '999000111222', 120.00, '2025-08-23T19:30:00'),
('888999000111', '000111222333', 75.50, '2025-08-24T13:10:00'),
('999000111222', '222333444555', 600.00, '2025-08-24T21:55:00')