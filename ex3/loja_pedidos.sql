-- =====================================================
-- Exercício 3 - Loja: clientes e pedidos
-- SQL Server / SSMS 22
-- =====================================================

-- Criação do banco de dados
IF DB_ID('LojaVirtual') IS NULL
    CREATE DATABASE LojaVirtual;
GO

USE LojaVirtual;
GO

-- Remove tabelas se já existirem (filha primeiro)
IF OBJECT_ID('dbo.PEDIDOS', 'U') IS NOT NULL DROP TABLE dbo.PEDIDOS;
IF OBJECT_ID('dbo.CLIENTES', 'U') IS NOT NULL DROP TABLE dbo.CLIENTES;
GO

-- Tabela CLIENTES
CREATE TABLE dbo.CLIENTES (
    id_cliente INT IDENTITY(1,1) NOT NULL,
    nome       VARCHAR(100)      NOT NULL,
    email      VARCHAR(120)      NOT NULL,
    CONSTRAINT PK_CLIENTES PRIMARY KEY (id_cliente),
    CONSTRAINT UQ_CLIENTES_email UNIQUE (email)
);
GO

-- Tabela PEDIDOS
-- O SQL Server não possui ENUM: usamos VARCHAR + CHECK para limitar os valores
CREATE TABLE dbo.PEDIDOS (
    id_pedido   INT IDENTITY(1,1) NOT NULL,
    data_pedido DATETIME          NOT NULL CONSTRAINT DF_PEDIDOS_data DEFAULT (GETDATE()),
    valor_total DECIMAL(10,2)     NOT NULL,
    status      VARCHAR(20)       NOT NULL CONSTRAINT DF_PEDIDOS_status DEFAULT ('Pendente'),
    id_cliente  INT               NOT NULL,
    CONSTRAINT PK_PEDIDOS PRIMARY KEY (id_pedido),
    CONSTRAINT FK_PEDIDOS_CLIENTES FOREIGN KEY (id_cliente)
        REFERENCES dbo.CLIENTES (id_cliente),
    CONSTRAINT CK_PEDIDOS_status CHECK (status IN ('Pendente', 'Pago', 'Enviado', 'Concluído')),
    CONSTRAINT CK_PEDIDOS_valor  CHECK (valor_total >= 0)
);
GO

-- Dados de exemplo: clientes
INSERT INTO dbo.CLIENTES (nome, email) VALUES
('Ana Souza',    'ana.souza@email.com'),
('Bruno Lima',   'bruno.lima@email.com'),
('Carla Mendes', 'carla.mendes@email.com');
GO

-- Dados de exemplo: pedidos
INSERT INTO dbo.PEDIDOS (valor_total, status, id_cliente) VALUES
(150.00, 'Pendente',  1),
(320.50, 'Pago',      1),
(89.90,  'Enviado',   2),
(210.00, 'Concluído', 3),
(75.30,  'Pendente',  3);
GO

-- =====================================================
-- Operações do sistema
-- =====================================================

-- Cadastrar cliente
-- INSERT INTO dbo.CLIENTES (nome, email) VALUES ('Nome', 'email@exemplo.com');

-- Registrar pedido vinculado a um cliente
-- INSERT INTO dbo.PEDIDOS (valor_total, id_cliente) VALUES (100.00, 1);

-- Listar pedidos com o nome do cliente
SELECT p.id_pedido, c.nome AS cliente, p.data_pedido, p.valor_total, p.status
FROM dbo.PEDIDOS p
INNER JOIN dbo.CLIENTES c ON c.id_cliente = p.id_cliente
ORDER BY p.data_pedido DESC;

-- Alterar o status de um pedido
-- UPDATE dbo.PEDIDOS SET status = 'Pago' WHERE id_pedido = 1;

-- Excluir um pedido
-- DELETE FROM dbo.PEDIDOS WHERE id_pedido = 5;

-- Total geral dos pedidos
SELECT COUNT(*) AS qtd_pedidos, SUM(valor_total) AS total_geral
FROM dbo.PEDIDOS;

-- Total comprado por cliente
SELECT c.id_cliente, c.nome, COUNT(p.id_pedido) AS qtd_pedidos,
       ISNULL(SUM(p.valor_total), 0) AS total_comprado
FROM dbo.CLIENTES c
LEFT JOIN dbo.PEDIDOS p ON p.id_cliente = c.id_cliente
GROUP BY c.id_cliente, c.nome
ORDER BY total_comprado DESC;
