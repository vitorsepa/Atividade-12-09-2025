-- Criação da tabela SALA
CREATE TABLE SALA (
    numero_sala INTEGER PRIMARY KEY,
    CHECK (numero_sala > 1 AND numero_sala < 50)
);

-- Criação da tabela MÉDICOS
CREATE TABLE MEDICOS (
    crm VARCHAR(15) PRIMARY KEY,
    nome VARCHAR(40) NOT NULL,
    idade INTEGER CHECK (idade > 23),
    especialidade VARCHAR(40) DEFAULT 'Ortopedia',
    salario DECIMAL(10,2),
    data_admissao DATE,
    numero_sala INTEGER,
    FOREIGN KEY (numero_sala) REFERENCES SALA(numero_sala)
);

-- Criação da tabela PACIENTES
CREATE TABLE PACIENTES (
    nc VARCHAR(40) PRIMARY KEY,
    nome VARCHAR(40) NOT NULL,
    idade INTEGER CHECK (idade > 0),
    doenca CHAR(30) DEFAULT 'Ltabuna',
    convenio VARCHAR(30) NOT NULL DEFAULT 'SUS'
);

-- Criação da tabela CONSULTA
CREATE TABLE CONSULTA (
    id SERIAL PRIMARY KEY,
    data_consulta DATE NOT NULL,
    crm_medico VARCHAR(15) NOT NULL,
    nc_paciente VARCHAR(40) NOT NULL,
    FOREIGN KEY (crm_medico) REFERENCES MEDICOS(crm),
    FOREIGN KEY (nc_paciente) REFERENCES PACIENTES(nc)
);


-- Inserindo SALAS
INSERT INTO SALA (numero_sala) VALUES (2), (10), (25);

-- Inserindo MÉDICOS
INSERT INTO MEDICOS (crm, nome, idade, especialidade, salario, data_admissao, numero_sala) VALUES
('CRM12345', 'Dra. Ana Souza', 35, 'Cardiologia', 15000.00, '2020-03-15', 2),
('CRM67890', 'Dr. João Lima', 45, 'Ortopedia', 18000.00, '2018-07-22', 10),
('CRM54321', 'Dra. Carla Mendes', 30, 'Pediatria', 14000.00, '2022-01-10', 25);

-- Inserindo PACIENTES
INSERT INTO PACIENTES (nc, nome, idade, doenca, convenio) VALUES
('NC001', 'Lucas Pereira', 28, 'Gripe', 'SUS'),
('NC002', 'Mariana Silva', 34, 'Diabetes', 'Unimed'),
('NC003', 'Carlos Oliveira', 12, DEFAULT, DEFAULT);

-- Inserindo CONSULTAS
INSERT INTO CONSULTA (data_consulta, crm_medico, nc_paciente) VALUES
('2025-10-01', 'CRM12345', 'NC001'),
('2025-10-02', 'CRM67890', 'NC002'),
('2025-10-03', 'CRM54321', 'NC003');

