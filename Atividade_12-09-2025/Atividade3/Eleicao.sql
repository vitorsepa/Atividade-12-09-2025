
-- Tabela PARTIDO
CREATE TABLE PARTIDO (
    nome_partido VARCHAR(30) PRIMARY KEY,
    numero_partido INTEGER NOT NULL
);

-- Tabela CARGO
CREATE TABLE CARGO (
    codigo_cargo INTEGER UNIQUE NOT NULL,
    nome_cargo VARCHAR(30) NOT NULL CHECK (nome_cargo NOT IN ('Prefeito', 'Vereador')),
    numero_cargo INTEGER NOT NULL DEFAULT 0,
    PRIMARY KEY (nome_cargo)
);

-- Tabela CANDIDATO
CREATE TABLE CANDIDATO (
    numero_candidato INTEGER PRIMARY KEY,
    nome_candidato VARCHAR(30) NOT NULL,
    partido VARCHAR(30) NOT NULL,
    cargo VARCHAR(30) NOT NULL,
    FOREIGN KEY (partido) REFERENCES PARTIDO(nome_partido),
    FOREIGN KEY (cargo) REFERENCES CARGO(nome_cargo)
);

-- Tabela ELEITOR
CREATE TABLE ELEITOR (
    titulo_eleitor INTEGER PRIMARY KEY,
    nome_eleitor VARCHAR(30) NOT NULL,
    zona INTEGER NOT NULL,
    secao INTEGER NOT NULL
);

-- Tabela VOTO
CREATE TABLE VOTO (
    titulo_eleitor INTEGER NOT NULL,
    numero_candidato INTEGER NOT NULL,
    data_voto DATE NOT NULL,
    PRIMARY KEY (titulo_eleitor, numero_candidato),
    FOREIGN KEY (titulo_eleitor) REFERENCES ELEITOR(titulo_eleitor),
    FOREIGN KEY (numero_candidato) REFERENCES CANDIDATO(numero_candidato)
);

----------------------------------------------------------------------------------

INSERT INTO PARTIDO (nome_partido, numero_partido) VALUES
('Partido Verde', 10),
('Partido Azul', 20),
('Partido Amarelo', 30);

INSERT INTO CARGO (codigo_cargo, nome_cargo, numero_cargo) VALUES
(1, 'Governador', 100),
(2, 'Senador', 200),
(3, 'Deputado Estadual', 300);

INSERT INTO CANDIDATO (numero_candidato, nome_candidato, partido, cargo) VALUES
(101, 'Carlos Silva', 'Partido Verde', 'Governador'),
(202, 'Ana Lima', 'Partido Azul', 'Senador'),
(303, 'João Souza', 'Partido Amarelo', 'Deputado Estadual');

INSERT INTO ELEITOR (titulo_eleitor, nome_eleitor, zona, secao) VALUES
(10001, 'Mariana Costa', 1, 101),
(10002, 'Pedro Alves', 2, 202),
(10003, 'Lucia Rocha', 3, 303);

INSERT INTO VOTO (titulo_eleitor, numero_candidato, data_voto) VALUES
(10001, 101, '2025-10-06'),
(10002, 202, '2025-10-06'),
(10003, 303, '2025-10-06');

