PACIENTE (
    id_paciente PK,
    nome NOT NULL,
    cpf UNIQUE NOT NULL,
    data_nascimento NOT NULL,
    sexo,
    peso,
    altura,
    email UNIQUE,
    telefone,
    origem_conhecimento
)

MEDICO (
    id_medico PK,
    nome NOT NULL,
    crm UNIQUE NOT NULL,
    telefone,
    email UNIQUE,
    data_nascimento
)

COLABORADOR (
    id_colaborador PK,
    nome NOT NULL,
    cpf UNIQUE NOT NULL,
    email UNIQUE,
    data_nascimento NOT NULL
)

PROCEDIMENTO (
    id_procedimento PK,
    nome NOT NULL,
    descricao,
    valor NOT NULL
)

MEDICO_PROCEDIMENTO (
    id_medico FK,
    id_procedimento FK,
    PRIMARY KEY (id_medico, id_procedimento)
)

AGENDAMENTO (
    id_agendamento PK,
    data_agendamento NOT NULL,
    status NOT NULL,
    id_paciente FK NOT NULL,
    id_medico FK NOT NULL
)

ATENDIMENTO (
    id_atendimento PK,
    id_agendamento FK UNIQUE,
    data_atendimento,
    observacoes,
    status
)

CREATE TABLE PACIENTE (
    id_paciente NUMBER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    nome VARCHAR2(100) NOT NULL,
    cpf VARCHAR2(11) UNIQUE NOT NULL,
    data_nascimento DATE NOT NULL,
    sexo VARCHAR2(10),
    peso NUMBER(5,2),
    altura NUMBER(4,2),
    email VARCHAR2(100) UNIQUE,
    telefone VARCHAR2(20),
    origem_conhecimento VARCHAR2(100)
);

CREATE TABLE MEDICO (
    id_medico NUMBER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    nome VARCHAR2(100) NOT NULL,
    crm VARCHAR2(20) UNIQUE NOT NULL,
    telefone VARCHAR2(20),
    email VARCHAR2(100) UNIQUE,
    data_nascimento DATE
);

CREATE TABLE COLABORADOR (
    id_colaborador NUMBER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    nome VARCHAR2(100) NOT NULL,
    cpf VARCHAR2(11) UNIQUE NOT NULL,
    email VARCHAR2(100) UNIQUE,
    data_nascimento DATE NOT NULL
);

CREATE TABLE PROCEDIMENTO (
    id_procedimento NUMBER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    nome VARCHAR2(100) NOT NULL,
    descricao VARCHAR2(200),
    valor NUMBER(10,2) NOT NULL
);

CREATE TABLE MEDICO_PROCEDIMENTO (
    id_medico NUMBER,
    id_procedimento NUMBER,
    PRIMARY KEY (id_medico, id_procedimento),
    FOREIGN KEY (id_medico) REFERENCES MEDICO(id_medico),
    FOREIGN KEY (id_procedimento) REFERENCES PROCEDIMENTO(id_procedimento)
);

CREATE TABLE AGENDAMENTO (
    id_agendamento NUMBER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    data_agendamento DATE NOT NULL,
    status VARCHAR2(20) NOT NULL,
    id_paciente NUMBER NOT NULL,
    id_medico NUMBER NOT NULL,
    FOREIGN KEY (id_paciente) REFERENCES PACIENTE(id_paciente),
    FOREIGN KEY (id_medico) REFERENCES MEDICO(id_medico)
);

CREATE TABLE ATENDIMENTO (
    id_atendimento NUMBER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    id_agendamento NUMBER UNIQUE,
    data_atendimento DATE,
    observacoes VARCHAR2(200),
    status VARCHAR2(20),
    FOREIGN KEY (id_agendamento) REFERENCES AGENDAMENTO(id_agendamento)
);

INSERT INTO PACIENTE (nome, cpf, data_nascimento, sexo, peso, altura, email, telefone)
VALUES ('Matheus Siroma', '12312312356', DATE '2006-05-05', 'M', 80, 1.82, 'matheus@email.com', '11999990000');

INSERT INTO MEDICO (nome, crm, telefone, email)
VALUES ('Dra. Ana', 'CRM12345', '119888888', 'ana@hospital.com');

INSERT INTO PROCEDIMENTO (nome, descricao, valor)
VALUES ('Consulta Geral', 'Consulta padrão', 150);

INSERT INTO MEDICO_PROCEDIMENTO VALUES (1,1);

INSERT INTO AGENDAMENTO (data_agendamento, status, id_paciente, id_medico)
VALUES (SYSDATE, 'AGENDADO', 1, 1);

UPDATE AGENDAMENTO
SET status = 'ATENDIDO'
WHERE id_agendamento = 1;

DELETE FROM AGENDAMENTO
WHERE id_agendamento = 1;
