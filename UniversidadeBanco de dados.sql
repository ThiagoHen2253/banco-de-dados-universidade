

CREATE TABLE Departamento (
    Codigo SERIAL PRIMARY KEY,
    Nome VARCHAR(100) NOT NULL
);

CREATE TABLE Professor (
    NumCadastro SERIAL PRIMARY KEY,
    Nome VARCHAR(100) NOT NULL,
    CodDepto INT NOT NULL,
    FOREIGN KEY (CodDepto) REFERENCES Departamento (Codigo)
);

CREATE TABLE Disciplina (
    Codigo SERIAL PRIMARY KEY,
    Nome VARCHAR(100) NOT NULL,
    Ementa TEXT,
    NumCreditos INT NOT NULL,
    CodDepto INT NOT NULL,
    CodProfessor INT,
    FOREIGN KEY (CodDepto) REFERENCES Departamento (Codigo),
    FOREIGN KEY (CodProfessor) REFERENCES Professor (NumCadastro)
);

CREATE TABLE Aluno (
    Codigo SERIAL PRIMARY KEY,
    Nome VARCHAR(100) NOT NULL,
    Endereco VARCHAR(200)
);

CREATE TABLE AlunoGraduacao (
    Codigo INT PRIMARY KEY,
    Ano_Ingresso INT NOT NULL,
    FOREIGN KEY (Codigo) REFERENCES Aluno (Codigo)
);

CREATE TABLE AlunoPosGraduacao (
    Codigo INT PRIMARY KEY,
    Formacao VARCHAR(100),
    CodProfessor INT,
    FOREIGN KEY (Codigo) REFERENCES Aluno (Codigo),
    FOREIGN KEY (CodProfessor) REFERENCES Professor (NumCadastro)
);

CREATE TABLE Cursa (
    CodigoDisciplina INT NOT NULL,
    CodAluno INT NOT NULL,
    Media FLOAT,
    Frequencia FLOAT,
    PRIMARY KEY (CodigoDisciplina, CodAluno),
    FOREIGN KEY (CodigoDisciplina) REFERENCES Disciplina (Codigo),
    FOREIGN KEY (CodAluno) REFERENCES Aluno (Codigo)
);

CREATE TABLE PreRequisito (
    CodigoDisciplina INT NOT NULL,
    CodigoPreRequisito INT NOT NULL,
    PRIMARY KEY (CodigoDisciplina, CodigoPreRequisito),
    FOREIGN KEY (CodigoDisciplina) REFERENCES Disciplina (Codigo),
    FOREIGN KEY (CodigoPreRequisito) REFERENCES Disciplina (Codigo)
);

CREATE TABLE TelefonesAluno (
    Codigo SERIAL PRIMARY KEY,
    Numero VARCHAR(20) NOT NULL,
    CodigoAluno INT NOT NULL,
    FOREIGN KEY (CodigoAluno) REFERENCES Aluno (Codigo)
);



insert into Departamento (Nome) values ('Computação');
insert into Departamento (Nome) values ('Administração');

insert into Professor(nome, codDepto) values ('Alan dos Santos', 1);
insert into Professor(nome, codDepto) values ('Paula de Souza', 1);
insert into Professor(nome, codDepto) values ('Camila Ferreira', 2);
insert into Professor(nome, codDepto) values ('Sergio Lima', 1);

insert into Disciplina (nome, ementa, NumCreditos, codDepto, codProfessor)
values ('Programação I', 'Variáveis, expressões, condicionais e laço de repetição', 4, 1, 1);

insert into Disciplina (nome, ementa, NumCreditos, codDepto, codProfessor)
values ('Programação II', 'Algoritmos de busca e ordenação', 4, 1, 2);

insert into Disciplina (nome, ementa, NumCreditos, codDepto, codProfessor)
values ('Introdução à Administração', 'Conceitos iniciais de ADM', 4, 2, 3);

insert into Disciplina (nome, ementa, NumCreditos, codDepto, codProfessor)
values ('Banco de Dados', 'Modelo relacional e SQL', 4, 1, 1);

insert into Aluno (nome, endereco) values ('João dos Santos', 'Rua da Lapa, 500');
insert into Aluno (nome, endereco) values ('Rosane Silva', 'Avenida JK, 1590');
insert into Aluno (nome, endereco) values ('Aline Camargo', 'Rua 2, 20');
insert into Aluno (nome, endereco) values ('Carlos Mendes', 'Rua Central, 101');
insert into Aluno (nome, endereco) values ('Júlia Torres', 'Rua Azul, 88');

insert into AlunoGraduacao values (1, 2021);
insert into AlunoGraduacao values (2, 2019);
insert into AlunoGraduacao values (4, 2020);
insert into AlunoGraduacao values (5, 2023);

insert into AlunoPosGraduacao values (3, 'Ciência da Computação', 1);

insert into Cursa values (1, 1, 8.5, 90);
insert into Cursa values (2, 2, 7.0, 85);

insert into PreRequisito values (2, 1);
insert into PreRequisito values (3, 1);

insert into TelefonesAluno (Numero, CodigoAluno) values ('99999-1111', 1);
insert into TelefonesAluno (Numero, CodigoAluno) values ('98888-2222', 2);



delete from AlunoGraduacao
where Ano_Ingresso = 2021;

select count(*) as Quantidade_Graduacao
from AlunoGraduacao;

select a.nome
from Aluno a
join AlunoPosGraduacao pg on a.codigo = pg.codigo;

select a.nome as Aluno
from Aluno a
join AlunoPosGraduacao pg on pg.Codigo = a.Codigo
join Professor p on p.NumCadastro = pg.CodProfessor
where p.Nome = 'Alan dos Santos';

select a.nome as Aluno
from Aluno a
join Cursa c on c.CodAluno = a.Codigo
join Disciplina d on d.Codigo = c.CodigoDisciplina
where d.Nome = 'Programação I';

select distinct d.Nome as Disciplina
from Disciplina d
join PreRequisito pr on pr.CodigoDisciplina = d.Codigo;
