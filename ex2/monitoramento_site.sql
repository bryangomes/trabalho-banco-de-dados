-- =====================================================
-- Exercício 2 - Monitoramento de acessos do site
-- SQL Server / SSMS 22
-- =====================================================

-- Criação do banco de dados
IF DB_ID('MonitoramentoSite') IS NULL
    CREATE DATABASE MonitoramentoSite;
GO

USE MonitoramentoSite;
GO

-- Remove tabelas se já existirem (filha primeiro)
IF OBJECT_ID('dbo.ACESSOS', 'U') IS NOT NULL DROP TABLE dbo.ACESSOS;
IF OBJECT_ID('dbo.VISITANTES', 'U') IS NOT NULL DROP TABLE dbo.VISITANTES;
GO

-- Tabela VISITANTES
CREATE TABLE dbo.VISITANTES (
    id_visitante         INT IDENTITY(1,1) NOT NULL,
    identificador        CHAR(32)          NOT NULL,   -- código aleatório guardado no cookie
    data_primeiro_acesso DATETIME          NOT NULL CONSTRAINT DF_VISITANTES_data DEFAULT (GETDATE()),
    CONSTRAINT PK_VISITANTES PRIMARY KEY (id_visitante),
    CONSTRAINT UQ_VISITANTES_identificador UNIQUE (identificador)
);
GO

-- Tabela ACESSOS
CREATE TABLE dbo.ACESSOS (
    id_acesso        INT IDENTITY(1,1) NOT NULL,
    id_visitante     INT               NOT NULL,
    pagina_acessada  VARCHAR(100)      NOT NULL,
    termo_pesquisado VARCHAR(150)      NULL,           -- só preenchido quando houve pesquisa
    data_acesso      DATETIME          NOT NULL CONSTRAINT DF_ACESSOS_data DEFAULT (GETDATE()),
    CONSTRAINT PK_ACESSOS PRIMARY KEY (id_acesso),
    CONSTRAINT FK_ACESSOS_VISITANTES FOREIGN KEY (id_visitante)
        REFERENCES dbo.VISITANTES (id_visitante)
);
GO

-- Dados de exemplo: visitantes
INSERT INTO dbo.VISITANTES (identificador) VALUES
('a1b2c3d4e5f60718293a4b5c6d7e8f90'),
('0f9e8d7c6b5a49382716a5b4c3d2e1f0'),
('1234567890abcdef1234567890abcdef');
GO

-- Dados de exemplo: acessos
INSERT INTO dbo.ACESSOS (id_visitante, pagina_acessada, termo_pesquisado) VALUES
(1, 'inicio.php',   NULL),
(1, 'produtos.php', NULL),
(1, 'busca.php',    'notebook'),
(2, 'inicio.php',   NULL),
(2, 'contato.php',  NULL),
(3, 'inicio.php',   NULL),
(3, 'busca.php',    'suporte'),
(3, 'produtos.php', NULL);
GO

-- =====================================================
-- Consultas para o painel de estatísticas
-- =====================================================

-- Total de visitantes
SELECT COUNT(*) AS total_visitantes FROM dbo.VISITANTES;

-- Total de acessos
SELECT COUNT(*) AS total_acessos FROM dbo.ACESSOS;

-- Páginas mais visitadas
SELECT pagina_acessada, COUNT(*) AS total
FROM dbo.ACESSOS
GROUP BY pagina_acessada
ORDER BY total DESC;

-- Termos mais pesquisados
SELECT termo_pesquisado, COUNT(*) AS total
FROM dbo.ACESSOS
WHERE termo_pesquisado IS NOT NULL
GROUP BY termo_pesquisado
ORDER BY total DESC;

-- Histórico recente (últimos 10 acessos)
SELECT TOP 10 a.id_acesso, v.identificador, a.pagina_acessada,
       a.termo_pesquisado, a.data_acesso
FROM dbo.ACESSOS a
INNER JOIN dbo.VISITANTES v ON v.id_visitante = a.id_visitante
ORDER BY a.data_acesso DESC, a.id_acesso DESC;
