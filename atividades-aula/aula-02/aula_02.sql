USE db_vendas;
 
 -- Lista todas as tabelas do Banco de Dados
SHOW TABLES;

-- Visualiza a estrutura de uma tabela
DESCRIBE dim_loja;

SELECT * FROM dim_loja;

SELECT nome_loja, cidade FROM dim_loja;

SELECT * FROM dim_loja WHERE cidade = 'São Paulo';

SELECT @@collation_database;

SELECT * FROM dim_loja WHERE cidade = 'São Paulo' ORDER BY canal ASC;

SELECT * FROM dim_loja WHERE cidade = 'São Paulo' ORDER BY canal DESC;

SELECT * FROM fato_vendas LIMIT 5;

DESCRIBE dim_produto;

SELECT nome_produto, custo, custo + 10 AS custo_mais_dez FROM dim_produto LIMIT 5;

SELECT nome_produto, custo, custo + 10 AS custo_mais_dez FROM dim_produto 
WHERE custo > 500
LIMIT 50;

SELECT nome_produto, custo, custo + 10 AS custo_mais_dez FROM dim_produto 
WHERE (custo + 10) < 500
LIMIT 50;

SELECT id_venda, quantidade,
	quantidade / 2   AS divisao,
	quantidade DIV 2 AS divisao_inteira,
	quantidade % 2   AS resto
FROM fato_vendas
LIMIT 5;
 
SELECT nome_loja, canal
FROM dim_loja
WHERE canal <> 'Física';

-- AND(E)
-- OR(OU)
-- NOT(NEGAÇÃO)

SELECT * FROM dim_cliente 
WHERE estado = 'SP' AND genero = 'Feminino';

SELECT * FROM dim_cliente 
WHERE estado = 'SP' OR estado = 'RJ';

SELECT * FROM dim_cliente 
WHERE NOT estado = 'SP';

SELECT * FROM dim_cliente 
WHERE (estado = 'SP' OR estado = 'RJ') AND genero = 'Feminino'
ORDER BY nome;

-- COUNT -> FUNÇÃO DE AGRGAÇÃO
SELECT COUNT(*) FROM dim_cliente 
WHERE (estado = 'SP' OR estado = 'RJ') AND genero = 'Feminino'
ORDER BY nome;

SELECT * FROM dim_cliente
WHERE id_cliente IN(1, 2, 5, 50);

SELECT * FROM dim_cliente
WHERE id_cliente BETWEEN 20 AND 50;

SELECT nome_loja, estado
FROM dim_loja
WHERE estado NOT IN ('SP', 'RJ', 'MG');

SELECT id_venda, id_cliente, valor_total
FROM fato_vendas
WHERE id_cliente IS NULL
LIMIT 5;

SELECT id_venda, id_cliente
FROM fato_vendas
WHERE id_cliente = NULL;

-- lIKE -> VARCHAR
-- LIKE 'ma%'
-- LIKE '%ma%'
-- LIKE '%ma'

SELECT nome
FROM dim_cliente
WHERE nome LIKE 'ma%';

SELECT nome
FROM dim_cliente
WHERE nome LIKE '%ma%';

SELECT nome
FROM dim_cliente
WHERE nome LIKE '%ma';

SELECT nome_loja, estado FROM dim_loja
WHERE estado LIKE 'S_';

SELECT nome, telefone
FROM dim_cliente
WHERE telefone LIKE '(%'
LIMIT 5;


-- Desafio 1: liste nome_produto e custo dos produtos da subcategoria 'Calçados'
-- Com custo entre 100 e 300, do mais barato para o mais caro.
SELECT * FROM dim_produto;

SELECT nome_produto, custo FROM dim_produto
WHERE subcategoria = 'Calçados'
AND custo BETWEEN 100 AND 300
ORDER BY custo ASC;
 
-- Desafio 2: liste nome e estado das clientes (gênero Feminino) de SP ou do RJ.
-- Mostre só as 10 primeiras, em ordem alfabética.
SELECT * FROM dim_cliente;

SELECT nome, estado FROM dim_cliente
WHERE genero = 'Feminino'AND estado IN('SP', 'RJ')
ORDER BY nome ASC LIMIT 10;


