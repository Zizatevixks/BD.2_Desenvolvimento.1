-- 1. No SQLite, você não precisa criar o banco de dados via SQL. 
-- O arquivo é criado automaticamente ao abrir a conexão.

-- 1. Mas, de todo modo, aqui criamos uma base de dados

CREATE DATABASE MercadoDoLuiz;
USE MercadoDoLuiz;


-- 2. Criação das tabelas
-- Nota: No SQLite, usamos INTEGER PRIMARY KEY para o incremento automático (AUTOINCREMENT).
CREATE TABLE Clientes (
    cliente_id INTEGER PRIMARY KEY AUTOINCREMENT,
    nome TEXT NOT NULL,
    email TEXT UNIQUE
);

CREATE TABLE Pedidos (
    pedido_id INTEGER PRIMARY KEY AUTOINCREMENT,
    data_pedido DATE,
    valor_total DECIMAL(10, 2),
    cliente_id INTEGER,
    FOREIGN KEY (cliente_id) REFERENCES Clientes(cliente_id)
);

-- 3. Inserção de dados (a sintaxe é compatível)
INSERT INTO Clientes (nome, email) VALUES 
('Ana Clara da Silva', 'anasilva@email.com'),
('Bruno Carlos Costa', 'brunoc.costa@email.com'),
('Carla Souza', 'souza.carla@email.com');

INSERT INTO Pedidos (data_pedido, valor_total, cliente_id) VALUES 
('2026-05-26', 250.00, 1),
('2023-06-02', 120.50, 1),
('2023-06-03', 436.45, 2);

-- 4. Consulta (a sintaxe de JOIN é idêntica)
SELECT 
    Clientes.nome, 
    Pedidos.pedido_id, 
    Pedidos.data_pedido, 
    Pedidos.valor_total
FROM Clientes
INNER JOIN Pedidos ON Clientes.cliente_id = Pedidos.cliente_id;