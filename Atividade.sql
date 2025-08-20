CREATE TABLE Atores(
    id INT PRIMARY KEY,
    PrimeiroNome VARCHAR(20) NULL,
    UltimoNome VARCHAR(20) NULL,
    Genero VARCHAR(1) NULL
);
INSERT INTO Atores (id, PrimeiroNome, UltimoNome, Genero) VALUES
(1, 'Marcos', 'Oliveira', 'M'),
(2, 'Beatriz', 'Fernandes', 'F'),
(3, 'Ricardo', 'Melo', 'M'),
(4, 'Larissa', 'Gomes', 'F'),
(5, 'Felipe', 'Carvalho', 'M');

CREATE TABLE ElencoFilme(
    id INT PRIMARY KEY,
    idAtor INT,
    idFilme INT,
    Papel VARCHAR(30)
);
INSERT INTO ElencoFilme (id, idAtor, idFilme, Papel) VALUES
(1, 1, 201, 'Protagonista'),
(2, 2, 201, 'Co-Protagonista'),
(3, 3, 202, 'Antagonista'),
(4, 4, 203, 'Coadjuvante'),
(5, 5, 204, 'Figurante');

CREATE TABLE Filmes(
    id INT PRIMARY KEY,
    Nome VARCHAR(50),
    Ano INT,
    Duracao INT
);
INSERT INTO Filmes (id, Nome, Ano, Duracao) VALUES
(201, 'Além do Horizonte', 2010, 120),
(202, 'Noite de Mistério', 2015, 130),
(203, 'O Último Guardião', 2012, 140),
(204, 'Sombras do Passado', 2018, 125),
(205, 'A Lenda do Vale', 2020, 135);

CREATE TABLE FilmesGenero(
    id INT PRIMARY KEY,
    idGenero INT,
    idFilme INT
);
INSERT INTO FilmesGenero (id, idGenero, idFilme) VALUES
(1, 1, 201),  -- Ex: 1 = Ficção Científica, filme 201
(2, 2, 202),  -- Ex: 2 = Romance, filme 202
(3, 3, 203),  -- Ex: 3 = Ação, filme 203
(4, 4, 204),  -- Ex: 4 = Drama, filme 204
(5, 1, 205);  -- Ex: 1 = Ficção Científica, filme 205

CREATE TABLE Generos(
    id INT PRIMARY KEY,
    Genero VARCHAR(20)
);
INSERT INTO Generos (id, Genero) VALUES
(1, 'Ficção Científica'),
(2, 'Romance'),
(3, 'Ação'),
(4, 'Drama'),
(5, 'Mistério');

-- 1 - Buscar o nome e ano dos filmes
SELECT Nome, Ano FROM Filmes;
 
-- 2 - Buscar o nome e ano dos filmes, ordenados por ordem crescente pelo ano
SELECT Nome, Ano FROM Filmes ORDER BY Ano ASC;

-- 3 - Buscar pelo filme de volta para o futuro, trazendo o nome, ano e a duração
SELECT Nome, Ano, Duracao 
FROM Filmes 
WHERE Nome = 'Além do Horizonte';

-- 4 - Buscar os filmes lançados em 1997
SELECT Nome, Ano 
FROM Filmes 
WHERE Ano = 1997;

-- 5 - Buscar os filmes lançados APÓS o ano 2000
SELECT Nome, Ano 
FROM Filmes 
WHERE Ano > 2000;

-- 6 - Buscar os filmes com a duracao maior que 100 e menor que 150, ordenando pela duracao em ordem crescente
SELECT Nome, Duracao 
FROM Filmes 
WHERE Duracao > 100 AND Duracao < 150 
ORDER BY Duracao ASC;

-- 7 - Buscar a quantidade de filmes lançadas no ano, agrupando por ano, ordenando pela duracao em ordem decrescente
SELECT Ano, COUNT(*) AS QuantidadeFilmes 
FROM Filmes 
GROUP BY Ano 
ORDER BY QuantidadeFilmes DESC;

-- 8 - Buscar os Atores do gênero masculino, retornando o PrimeiroNome, UltimoNome
SELECT PrimeiroNome, UltimoNome 
FROM Atores 
WHERE Genero = 'M';

-- 9 - Buscar os Atores do gênero feminino, retornando o PrimeiroNome, UltimoNome, e ordenando pelo PrimeiroNome
SELECT PrimeiroNome, UltimoNome 
FROM Atores 
WHERE Genero = 'F' 
ORDER BY PrimeiroNome ASC;

-- 10 - Buscar o nome do filme e o gênero
SELECT f.Nome AS Filme, g.Genero AS Genero 
FROM Filmes f
JOIN FilmesGenero fg ON f.id = fg.idFilme
JOIN Generos g ON fg.idGenero = g.id;

-- 11 - Buscar o nome do filme e o gênero do tipo "Mistério"
SELECT f.Nome AS Filme, g.Genero AS Genero 
FROM Filmes f
JOIN FilmesGenero fg ON f.id = fg.idFilme
JOIN Generos g ON fg.idGenero = g.id
WHERE g.Genero = 'Mistério';

-- 12 - Buscar o nome do filme e os atores, trazendo o PrimeiroNome, UltimoNome e seu Papel
SELECT f.Nome AS Filme, a.PrimeiroNome, a.UltimoNome, e.Papel
FROM Filmes f
JOIN ElencoFilme e ON f.id = e.idFilme
JOIN Atores a ON e.idAtor = a.id;