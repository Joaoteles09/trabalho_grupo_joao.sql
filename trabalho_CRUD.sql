-- =================================================================
-- Script SQL: Plataforma de Streaming de Músicas
-- Trabalho em Grupo: Conceitos de Banco de Dados
-- Aluno: João Vitor Teles Bonardi RA: 194341
          -- Gustavo Santos de Aruajo RA: 194578
          -- Rafael Roela Barbosa RA: 194578
          -- Otávio Simões Santana
          -- Victor Hoffman 
-- =================================================================

-- ===============================================
-- 1. CRIAÇÃO DO BANCO DE DADOS
-- ===============================================
-- Garante que o banco de dados não existe antes de criá-lo
DROP DATABASE IF EXISTS MusicStreamDB;

-- Cria o banco de dados
CREATE DATABASE MusicStreamDB;

-- Seleciona o banco de dados para uso
USE MusicStreamDB;

-- ===============================================
-- 2. CRIAÇÃO DAS TABELAS
-- ===============================================

-- Tabela principal 1: Artista
-- Armazena informações sobre os artistas/bandas.
CREATE TABLE Artista (
    artista_id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    pais_origem VARCHAR(50),
    UNIQUE(nome) -- Garante que não haverá artistas com o mesmo nome
);

-- Tabela principal 2: Musica
-- Armazena informações sobre cada música, com uma chave estrangeira para o artista.
CREATE TABLE Musica (
    musica_id INT AUTO_INCREMENT PRIMARY KEY,
    titulo VARCHAR(150) NOT NULL,
    artista_id INT,
    album VARCHAR(100),
    duracao_segundos INT,
    ano_lancamento INT,
    FOREIGN KEY (artista_id) REFERENCES Artista(artista_id) ON DELETE SET NULL -- Se o artista for deletado, a música permanece sem artista
);

-- Tabela principal 3: Playlist
-- Armazena informações sobre as playlists criadas pelos usuários.
CREATE TABLE Playlist (
    playlist_id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    data_criacao DATE,
    descricao TEXT
);

-- Tabela de Associação (Junction Table): Playlist_Musica
-- Implementa o relacionamento Muitos-para-Muitos entre Musica e Playlist.
CREATE TABLE Playlist_Musica (
    playlist_id INT,
    musica_id INT,
    PRIMARY KEY (playlist_id, musica_id), -- Chave primária composta
    FOREIGN KEY (playlist_id) REFERENCES Playlist(playlist_id) ON DELETE CASCADE, -- Se a playlist for deletada, as associações somem
    FOREIGN KEY (musica_id) REFERENCES Musica(musica_id) ON DELETE CASCADE     -- Se a música for deletada, as associações somem
);

-- ===============================================
-- 3. INSERÇÃO DE DADOS FICTÍCIOS (POPULAR TABELAS)
-- ===============================================

-- Inserindo 10 Artistas
INSERT INTO Artista (nome, pais_origem) VALUES
('Legião Urbana', 'Brasil'),
('Queen', 'Reino Unido'),
('Daft Punk', 'França'),
('Metallica', 'Estados Unidos'),
('Milton Nascimento', 'Brasil'),
('Florence + The Machine', 'Reino Unido'),
('Dua Lipa', 'Reino Unido'),
('Red Hot Chili Peppers', 'Estados Unidos'),
('Skank', 'Brasil'),
('Coldplay', 'Reino Unido');

-- Inserindo 15 Músicas
INSERT INTO Musica (titulo, artista_id, album, duracao_segundos, ano_lancamento) VALUES
('Tempo Perdido', 1, 'Dois', 302, 1986),
('Faroeste Caboclo', 1, 'Que País É Este', 543, 1987),
('Bohemian Rhapsody', 2, 'A Night at the Opera', 355, 1975),
('Don''t Stop Me Now', 2, 'Jazz', 209, 1978),
('Get Lucky', 3, 'Random Access Memories', 369, 2013),
('Enter Sandman', 4, 'Metallica (The Black Album)', 331, 1991),
('Nothing Else Matters', 4, 'Metallica (The Black Album)', 388, 1991),
('Maria, Maria', 5, 'Clube da Esquina', 178, 1972),
('Dog Days Are Over', 6, 'Lungs', 252, 2008),
('Don''t Start Now', 7, 'Future Nostalgia', 183, 2019),
('Californication', 8, 'Californication', 329, 1999),
('Garota Nacional', 9, 'O Samba Poconé', 317, 1996),
('Resposta', 9, 'Siderado', 243, 1998),
('Yellow', 10, 'Parachutes', 266, 2000),
('Viva La Vida', 10, 'Viva la Vida or Death and All His Friends', 242, 2008);

-- Inserindo 10 Playlists
INSERT INTO Playlist (nome, data_criacao, descricao) VALUES
('Rock Clássico 80s', '2023-01-15', 'O melhor do rock nacional e internacional dos anos 80.'),
('Festa Animada', '2023-02-20', 'Músicas para levantar o astral em qualquer festa.'),
('Para Relaxar', '2023-03-10', 'Uma seleção tranquila para focar ou relaxar.'),
('Indie Pop Hits', '2023-04-05', 'Os maiores sucessos do pop alternativo.'),
('MPB Essencial', '2023-05-22', 'Clássicos da Música Popular Brasileira.'),
('Treino Pesado', '2023-06-30', 'Rock e eletrônico para dar energia no treino.'),
('Flashback Anos 90', '2023-07-11', 'Hits que marcaram os anos 90.'),
('Acústico Brasil', '2023-08-01', 'Grandes sucessos em versões acústicas.'),
('Top Hits Globais', '2023-09-15', 'As músicas mais tocadas no mundo atualmente.'),
('Viagem de Carro', '2023-10-02', 'A trilha sonora perfeita para a estrada.');

-- Relacionando Músicas e Playlists (pelo menos 15 relações)
INSERT INTO Playlist_Musica (playlist_id, musica_id) VALUES
(1, 1), (1, 2), (1, 3), (1, 4), (1, 6), -- Rock Clássico 80s
(2, 5), (2, 10), (2, 12), -- Festa Animada
(3, 8), (3, 13), (3, 14), -- Para Relaxar
(4, 9), (4, 15), -- Indie Pop Hits
(5, 1), (5, 8), (5, 13), -- MPB Essencial
(6, 6), (6, 7), (6, 5), -- Treino Pesado
(7, 11), (7, 12), -- Flashback Anos 90
(9, 10), (9, 15); -- Top Hits Globais

-- ===============================================
-- 4. OPERAÇÕES CRUD (CREATE, READ, UPDATE, DELETE)
-- ===============================================

-- -----------------------------------------------
-- CREATE: Inserção de novos registros
-- -----------------------------------------------
-- Inserir um novo artista
INSERT INTO Artista (nome, pais_origem) VALUES ('Charlie Brown Jr.', 'Brasil');

-- Inserir duas novas músicas para o novo artista
INSERT INTO Musica (titulo, artista_id, album, duracao_segundos, ano_lancamento) VALUES
('Papo Reto', 11, 'Bocas Ordinárias', 208, 2002),
('Céu Azul', 11, 'Música Popular Caiçara', 200, 2012);

-- Criar uma nova Playlist
INSERT INTO Playlist (nome, data_criacao, descricao) VALUES ('Rock Nacional BR', CURDATE(), 'O melhor do rock feito no Brasil.');

-- Adicionar músicas à nova playlist
INSERT INTO Playlist_Musica (playlist_id, musica_id) VALUES
(11, 1),  -- Tempo Perdido
(11, 12), -- Garota Nacional
(11, 16), -- Papo Reto
(11, 17); -- Céu Azul

-- -----------------------------------------------
-- READ: Consultas simples e complexas
-- -----------------------------------------------
-- a) Consulta Simples: Listar todos os artistas brasileiros
SELECT nome, pais_origem FROM Artista WHERE pais_origem = 'Brasil';

-- b) Consulta Simples: Listar todas as músicas lançadas após o ano 2000
SELECT titulo, ano_lancamento FROM Musica WHERE ano_lancamento > 2000 ORDER BY ano_lancamento DESC;

-- c) Consulta Complexa (JOIN): Listar todas as músicas com seus respectivos artistas
SELECT
    m.titulo AS 'Título da Música',
    a.nome AS 'Nome do Artista'
FROM
    Musica m
JOIN
    Artista a ON m.artista_id = a.artista_id;

-- d) Consulta Complexa (JOIN com 3 tabelas): Listar todas as músicas da playlist "Rock Clássico 80s"
SELECT
    p.nome AS 'Nome da Playlist',
    m.titulo AS 'Música',
    a.nome AS 'Artista'
FROM
    Playlist p
JOIN
    Playlist_Musica pm ON p.playlist_id = pm.playlist_id
JOIN
    Musica m ON pm.musica_id = m.musica_id
JOIN
    Artista a ON m.artista_id = a.artista_id
WHERE
    p.nome = 'Rock Clássico 80s';

-- -----------------------------------------------
-- UPDATE: Alteração de registros existentes
-- -----------------------------------------------
-- a) Atualizar o nome de uma playlist
UPDATE Playlist
SET nome = 'Relaxar & Focar', descricao = 'Seleção de músicas calmas para momentos de estudo ou relaxamento.'
WHERE playlist_id = 3;

-- b) Aumentar em 5 segundos a duração de todas as músicas do Skank
UPDATE Musica
SET duracao_segundos = duracao_segundos + 5
WHERE artista_id = (SELECT artista_id FROM Artista WHERE nome = 'Skank');

-- -----------------------------------------------
-- DELETE: Remoção de registros
-- -----------------------------------------------
-- a) Deletar uma música específica de uma playlist
DELETE FROM Playlist_Musica
WHERE playlist_id = 1 AND musica_id = 2; -- Remove 'Faroeste Caboclo' da playlist 'Rock Clássico 80s'

-- b) Deletar um artista (e suas músicas serão mantidas, mas com artista_id = NULL, devido ao ON DELETE SET NULL)
--DELETE FROM Artista WHERE nome = 'Daft Punk';

-- c) Deletar uma playlist inteira (irá remover também todas as associações na tabela Playlist_Musica devido ao ON DELETE CASCADE)
DELETE FROM Playlist WHERE nome = 'Acústico Brasil';


-- ===============================================
-- 5. FIM DO SCRIPT
-- ===============================================

-- Verificação final: Mostrar o conteúdo da playlist 'Rock Nacional BR' após todas as operações
SELECT
    p.nome AS 'Nome da Playlist',
    m.titulo AS 'Música',
    a.nome AS 'Artista'
FROM
    Playlist p
JOIN
    Playlist_Musica pm ON p.playlist_id = pm.playlist_id
JOIN
    Musica m ON pm.musica_id = m.musica_id
JOIN
    Artista a ON m.artista_id = a.artista_id
WHERE
    p.nome = 'Rock Nacional BR';
