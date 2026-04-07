CREATE SCHEMA academico;
CREATE SCHEMA financeiro;
CREATE SCHEMA suporte;

CREATE VIEW academico.alunos AS
SELECT
    b.id_aluno,
    b.nome,
    m.curso,
    m.nota
FROM base_alunos b
JOIN matriculas m ON b.id_aluno = m.id_aluno;

CREATE VIEW financeiro.alunos AS
SELECT
    b.id_aluno,
    b.nome,
    p.valor,
    p.data_pagamento,
    (p.valor * 0.1) AS multa
FROM base_alunos b
JOIN pagamentos p ON b.id_aluno = p.id_aluno;

CREATE VIEW suporte.alunos AS
SELECT
    b.id_aluno,
    b.nome,
    b.email,
    b.telefone
FROM base_alunos b;