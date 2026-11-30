CREATE TABLE Tutor (
id_tutor SERIAL PRIMARY KEY,
nome VARCHAR(100) NOT NULL,
idade VARCHAR(100) NOT NULL
);

CREATE TABLE Animal (
id_animal SERIAL PRIMARY KEY,
nome VARCHAR(100) NOT NULL,
data_nascimento DATE
id_tutor INT NOT NULL REFERENCES Tutor(id_tutor)
id_ficha INT NOT NULL REFERENCES Ficha (id_ficha)
);

CREATE TABLE Ficha (
id_ficha SERIAL PRIMARY KEY,
nome_medico VARCHAR(100) NOT NULL,
data_consulta DATE
);

CREATE TABLE Consulta (
    id_consulta SERIAL PRIMARY KEY,
    data_consulta DATE,
    nome_clinica VARCHAR(100)
    id_animal INT NOT NULL REFERENCES Animal (id_animal)
)

CREATE TABLE Procedimento (
    id_procedimento SERIAL PRIMARY KEY,
    data_procedimento DATE,
    localizacao VARCHAR(100)

);

CREATE TABLE Procedimento_Consultas (
    id_consulta INT NOT NULL REFERENCES Consulta (id_consulta)
    id_procedimento INT NOT NULL REFERENCES Procedimento (id_procedimento)
)