-- =====================================================
-- Exercício 1 - Jogo de perguntas e respostas (escola)
-- SQL Server / SSMS 22
-- =====================================================

-- Criação do banco de dados
IF DB_ID('JogoPerguntas') IS NULL
    CREATE DATABASE JogoPerguntas;
GO

USE JogoPerguntas;
GO

-- Remove tabelas se já existirem (filha primeiro)
IF OBJECT_ID('dbo.PERGUNTAS', 'U') IS NOT NULL DROP TABLE dbo.PERGUNTAS;
IF OBJECT_ID('dbo.CATEGORIAS', 'U') IS NOT NULL DROP TABLE dbo.CATEGORIAS;
GO

-- Tabela CATEGORIAS
CREATE TABLE dbo.CATEGORIAS (
    id_categoria INT IDENTITY(1,1) NOT NULL,
    descricao    VARCHAR(60)       NOT NULL,
    CONSTRAINT PK_CATEGORIAS PRIMARY KEY (id_categoria)
);
GO

-- Tabela PERGUNTAS
CREATE TABLE dbo.PERGUNTAS (
    id_pergunta      INT IDENTITY(1,1) NOT NULL,
    pergunta         VARCHAR(255)      NOT NULL,
    alternativa_a    VARCHAR(150)      NOT NULL,
    alternativa_b    VARCHAR(150)      NOT NULL,
    alternativa_c    VARCHAR(150)      NOT NULL,
    resposta_correta CHAR(1)           NOT NULL,
    id_categoria     INT               NOT NULL,
    CONSTRAINT PK_PERGUNTAS PRIMARY KEY (id_pergunta),
    CONSTRAINT FK_PERGUNTAS_CATEGORIAS FOREIGN KEY (id_categoria)
        REFERENCES dbo.CATEGORIAS (id_categoria),
    CONSTRAINT CK_PERGUNTAS_RESPOSTA CHECK (resposta_correta IN ('A', 'B', 'C'))
);
GO

-- Dados de exemplo: categorias
INSERT INTO dbo.CATEGORIAS (descricao) VALUES
('Matemática'),
('Geografia'),
('História'),
('Ciências');
GO

-- Dados de exemplo: perguntas
INSERT INTO dbo.PERGUNTAS
    (pergunta, alternativa_a, alternativa_b, alternativa_c, resposta_correta, id_categoria)
VALUES
('Quanto é 7 x 8?', '54', '56', '64', 'B', 1),
('Qual é a raiz quadrada de 81?', '7', '8', '9', 'C', 1),
('Qual é a capital do Brasil?', 'Brasília', 'Rio de Janeiro', 'São Paulo', 'A', 2),
('Qual é o maior oceano do planeta?', 'Atlântico', 'Pacífico', 'Índico', 'B', 2),
('Em que ano o Brasil foi proclamado república?', '1822', '1889', '1930', 'B', 3),
('Quem descobriu o Brasil, segundo a história oficial?', 'Pedro Álvares Cabral', 'Cristóvão Colombo', 'Dom Pedro I', 'A', 3),
('Qual planeta é conhecido como planeta vermelho?', 'Vênus', 'Júpiter', 'Marte', 'C', 4),
('Qual gás as plantas absorvem na fotossíntese?', 'Gás carbônico', 'Oxigênio', 'Nitrogênio', 'A', 4);
GO

-- =====================================================
-- Consultas úteis para o jogo
-- =====================================================

-- Todas as perguntas com sua categoria
SELECT p.id_pergunta, c.descricao AS categoria, p.pergunta,
       p.alternativa_a, p.alternativa_b, p.alternativa_c, p.resposta_correta
FROM dbo.PERGUNTAS p
INNER JOIN dbo.CATEGORIAS c ON c.id_categoria = p.id_categoria;

-- Uma pergunta aleatória de uma categoria (ex.: id_categoria = 1)
SELECT TOP 1 *
FROM dbo.PERGUNTAS
WHERE id_categoria = 1
ORDER BY NEWID();

-- Uma pergunta aleatória de qualquer categoria (jogar com todas)
SELECT TOP 1 *
FROM dbo.PERGUNTAS
ORDER BY NEWID();
