
CREATE TABLE Cliente (
    idCliente SERIAL PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL
);

CREATE TABLE Filme (
    idFilme SERIAL PRIMARY KEY,
    titulo VARCHAR(100) NOT NULL,
    genero VARCHAR(50),
    ano INT
);


CREATE TABLE Funcionario (
    idFuncionario SERIAL PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    cargo VARCHAR(50)
);


CREATE TABLE Locacao (
    idLocacao SERIAL PRIMARY KEY,
    idCliente INT NOT NULL,
    idFuncionario INT NOT NULL,
    dataLocacao DATE NOT NULL,
    FOREIGN KEY (idCliente) REFERENCES Cliente(idCliente) ON DELETE CASCADE,
    FOREIGN KEY (idFuncionario) REFERENCES Funcionario(idFuncionario) ON DELETE SET NULL
);

CREATE TABLE LocacaoFilme (
    idLocacao INT NOT NULL,
    idFilme INT NOT NULL,
    PRIMARY KEY (idLocacao, idFilme),
    FOREIGN KEY (idLocacao) REFERENCES Locacao(idLocacao) ON DELETE CASCADE,
    FOREIGN KEY (idFilme) REFERENCES Filme(idFilme) ON DELETE RESTRICT
);


INSERT INTO Cliente (nome, email) VALUES
('Thiago Silva', 'thiago@email.com'),
('Maria Souza', 'maria@email.com'),
('Carlos Lima', 'carlos@email.com');

INSERT INTO Filme (titulo, genero, ano) VALUES
('Matrix', 'Ficção', 1999),
('Vingadores', 'Ação', 2012),
('Toy Story', 'Animação', 1995);

INSERT INTO Funcionario (nome, cargo) VALUES
('Ana Paula', 'Atendente'),
('João Pedro', 'Gerente'),
('Clara Silva', 'Atendente');

INSERT INTO Locacao (idCliente, idFuncionario, dataLocacao) VALUES
(1, 1, '2025-01-10'),
(2, 2, '2025-01-12'),
(3, 1, '2025-01-15');

INSERT INTO LocacaoFilme (idLocacao, idFilme) VALUES
(1, 1),
(1, 2),
(2, 3);

UPDATE Cliente 
SET email = 'thiagrique885@email.com'
WHERE idCliente = 1;

SELECT nome FROM Cliente;

SELECT titulo, ano FROM Filme
WHERE genero = 'Ação';

SELECT c.nome AS cliente, f.titulo AS filme
FROM Cliente c
JOIN Locacao l ON c.idCliente = l.idCliente
JOIN LocacaoFilme lf ON l.idLocacao = lf.idLocacao
JOIN Filme f ON lf.idFilme = f.idFilme;

SELECT genero, COUNT(*) AS total
FROM Filme
GROUP BY genero;

SELECT nome
FROM Cliente
WHERE nome ILIKE '%a%';

SELECT titulo, ano
FROM Filme
ORDER BY ano DESC;

SELECT DISTINCT genero
FROM Filme;