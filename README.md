# Trabalho de Banco de Dados

**Aluno(a):** _seu nome aqui_
**Turma:** _sua turma aqui_
**Disciplina:** _nome da disciplina_

Repositório com as aplicações, os scripts de banco de dados (SQL Server) e os modelos conceitual e lógico dos três exercícios.

## Estrutura

```
├── exercicio1-quiz/
│   ├── index.php
│   └── jogo_perguntas.sql
├── exercicio2-cookies-sessions/
│   ├── index.php
│   └── monitoramento_site.sql
├── exercicio3-loja/
│   ├── index.php
│   └── loja_pedidos.sql
└── modelos/
    ├── ex1-conceitual.png
    ├── ex1-logico.png
    ├── ex2-conceitual.png
    ├── ex2-logico.png
    ├── ex3-conceitual.png
    └── ex3-logico.png
```

## Exercícios

### Exercício 1: Jogo de perguntas e respostas
Jogo de quiz escolar com perguntas organizadas por categorias.
- **Banco:** `JogoPerguntas`
- **Tabelas:** `CATEGORIAS` (1) — (N) `PERGUNTAS`
- **Script:** `exercicio1-quiz/jogo_perguntas.sql`

### Exercício 2: Cookies e sessions
Aplicação que identifica o visitante por cookie, registra páginas e termos pesquisados e exibe um painel de estatísticas.
- **Banco:** `MonitoramentoSite`
- **Tabelas:** `VISITANTES` (1) — (N) `ACESSOS`
- **Script:** `exercicio2-cookies-sessions/monitoramento_site.sql`

### Exercício 3: Loja virtual
Controle de clientes e pedidos, com acompanhamento de status.
- **Banco:** `LojaVirtual`
- **Tabelas:** `CLIENTES` (1) — (N) `PEDIDOS`
- **Script:** `exercicio3-loja/loja_pedidos.sql`
- **Observação:** o SQL Server não possui `ENUM`; o campo `status` foi implementado com `VARCHAR(20)` e restrição `CHECK` (Pendente, Pago, Enviado, Concluído).

## Como executar

1. Abra o SQL Server Management Studio (SSMS).
2. Abra o script `.sql` do exercício e execute (F5). Ele cria o banco, as tabelas e alguns dados de exemplo.
3. Coloque a pasta do exercício no servidor PHP e acesse o `index.php` pelo navegador.

## Modelos

Os modelos conceitual e lógico de cada exercício estão na pasta `modelos/`, com as chaves primárias (PK) e estrangeiras (FK) identificadas.
