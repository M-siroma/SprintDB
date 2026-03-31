SELECT table_name FROM user_tables;
DESC PACIENTE;
DESC MEDICO;
DESC AGENDAMENTO;

SELECT * FROM PACIENTE;
SELECT * FROM MEDICO;

INSERT INTO PACIENTE (nome, cpf, data_nascimento)
VALUES ('Teste', '12345678901', DATE '2000-01-01');

INSERT INTO AGENDAMENTO (data_agendamento, status, id_paciente, id_medico)
VALUES (SYSDATE, 'AGENDADO', 999, 999);

UPDATE AGENDAMENTO
SET status = 'ATENDIDO'
WHERE id_agendamento = 1;

SELECT * FROM AGENDAMENTO;

DELETE FROM AGENDAMENTO
WHERE id_agendamento = 1;
SELECT * FROM AGENDAMENTO;

SELECT 
    p.nome AS paciente,
    m.nome AS medico,
    a.status
FROM AGENDAMENTO a
JOIN PACIENTE p ON a.id_paciente = p.id_paciente
JOIN MEDICO m ON a.id_medico = m.id_medico;