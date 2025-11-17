-- Garante que as consultas serão executadas no banco de dados correto
USE PlataformaJogos;

-- 1. Selecione todos os usuários cadastrados após 01 de março de 2023;
SELECT * FROM Usuario 
WHERE data_cadastro > '2023-03-01';

-- 2. Selecione todos os jogos com preço superior a 100.00;
SELECT * FROM Jogo 
WHERE preco > 100.00;

-- 3. Encontre todas as desenvolvedoras que foram fundadas depois do ano 2000;
SELECT * FROM Desenvolvedora 
WHERE ano_fundacao > 2000;

-- 4. Liste todos os jogos da desenvolvedora "Valve Corporation";
SELECT Jogo.*
FROM Jogo
JOIN Desenvolvedora ON Jogo.id_desenvolvedora = Desenvolvedora.id
WHERE Desenvolvedora.nome = 'Valve Corporation';

-- 5. Calcule o preço médio dos jogos na plataforma;
SELECT AVG(preco) AS preco_medio
FROM Jogo;

-- 6. Calcule o preço total dos jogos comprados pelo usuário "Carlos Silva";
SELECT SUM(Jogo.preco) AS preco_total_carlos
FROM Biblioteca
JOIN Jogo ON Biblioteca.id_jogo = Jogo.id
JOIN Usuario ON Biblioteca.id_usuario = Usuario.id
WHERE Usuario.nome = 'Carlos Silva';

-- 7. Encontre o jogo mais caro da desenvolvedora "Rockstar Games";
SELECT Jogo.*
FROM Jogo
JOIN Desenvolvedora ON Jogo.id_desenvolvedora = Desenvolvedora.id
WHERE Desenvolvedora.nome = 'Rockstar Games'
ORDER BY Jogo.preco DESC
LIMIT 1;

-- 8. Liste todos os jogos na categoria "RPG";
SELECT Jogo.*
FROM Jogo
JOIN JogoCategoria ON Jogo.id = JogoCategoria.id_jogo
JOIN Categoria ON JogoCategoria.id_categoria = Categoria.id
WHERE Categoria.nome = 'RPG';

-- 9. Liste todos os usuários e os jogos que eles possuem na biblioteca;
SELECT Usuario.nome AS nome_usuario, Jogo.titulo AS titulo_jogo
FROM Usuario
JOIN Biblioteca ON Usuario.id = Biblioteca.id_usuario
JOIN Jogo ON Biblioteca.id_jogo = Jogo.id
ORDER BY Usuario.nome;

-- 10. Encontre o número total de jogos na plataforma desenvolvidos por estúdios dos EUA.
SELECT COUNT(Jogo.id) AS total_jogos_EUA
FROM Jogo
JOIN Desenvolvedora ON Jogo.id_desenvolvedora = Desenvolvedora.id
WHERE Desenvolvedora.pais = 'EUA';