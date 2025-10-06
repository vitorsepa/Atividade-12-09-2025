-- BANCO --
CREATE TABLE BANCO (
    Cod_banco INT PRIMARY KEY,
    Nome_banco VARCHAR(100) NOT NULL
);
-- AGENCIA ---
CREATE TABLE AGENCIA (
    Cod_banco INT,
    Numero_agencia INT PRIMARY KEY,
    FOREIGN KEY (Cod_banco) REFERENCES BANCO(Cod_banco)
        ON DELETE RESTRICT
        ON UPDATE CASCADE
);

-- CLIENTE --
CREATE TABLE CLIENTE (
    Cpf_cli CHAR(11) PRIMARY KEY,
    Nome VARCHAR(100) NOT NULL,
    Sexo CHAR(1) CHECK (Sexo IN ('M', 'F')),
    Endereco VARCHAR(255)
);

-- TELEFONE_CLIENTE --
CREATE TABLE TELEFONE_CLIENTE (
    Cpf_cli CHAR(11),
    Telefone VARCHAR(15) NOT NULL,
    FOREIGN KEY (Cpf_cli) REFERENCES CLIENTE(Cpf_cli)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

-- CONTA --
CREATE TABLE CONTA (
    Numero_conta INT PRIMARY KEY,
    Saldo DECIMAL(10,2) NOT NULL CHECK (Saldo >= 0),
    Tipo_Conta VARCHAR(20) NOT NULL CHECK (Tipo_Conta IN ('Corrente', 'Poupança')),
    Cpf_cli CHAR(11),
    Numero_agencia INT,
    FOREIGN KEY (Cpf_cli) REFERENCES CLIENTE(Cpf_cli)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    FOREIGN KEY (Numero_agencia) REFERENCES AGENCIA(Numero_agencia)
        ON DELETE SET NULL
        ON UPDATE CASCADE
);

-- HISTORICO --
CREATE TABLE HISTORICO (
    Numero_conta INT,
    Data_inicio DATE NOT NULL,
    FOREIGN KEY (Numero_conta) REFERENCES CONTA(Numero_conta)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);
