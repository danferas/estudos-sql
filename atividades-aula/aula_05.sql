USE db_vendas;

SELECT f.id_venda, COALESCE(c.nome, 'Cliente não identificado.') AS cliente
FROM fato_vendas AS f LEFT JOIN dim_cliente AS c
ON f.id_cliente = c.id_cliente
WHERE f.id_cliente IS NULL;

SELECT f.id_venda, IFNULL(c.nome, 'Cliente não identificado.') AS cliente
FROM fato_vendas AS f LEFT JOIN dim_cliente AS c
ON f.id_cliente = c.id_cliente
WHERE f.id_cliente IS NULL;

SELECT f.id_venda, f.valor_total, l.nome_loja, c.nome, p.nome_produto
FROM fato_vendas AS f 
INNER JOIN dim_loja AS l
ON f.id_loja = l.id_loja
INNER JOIN dim_cliente AS c
ON f.id_cliente = c.id_cliente
INNER JOIN dim_produto AS p
ON f.id_produto = p.id_produto;

SELECT l.canal, SUM(f.valor_total) AS receita
FROM fato_vendas AS f INNER JOIN dim_loja AS l 
ON f.id_loja = l.id_loja
GROUP BY l.canal;

SELECT l.canal, 
COUNT(*) AS qtd_vendas,
SUM(f.valor_total) AS receita,
ROUND(AVG(f.valor_total), 2) AS ticket_medio
FROM fato_vendas AS f
INNER JOIN dim_loja AS l ON f.id_loja = l.id_loja
GROUP BY l.canal;

SELECT l.regiao, 
COUNT(*) AS qtd_vendas,
SUM(f.valor_total) AS receita,
ROUND(AVG(f.valor_total), 2) AS ticket_medio
FROM fato_vendas AS f
INNER JOIN dim_loja AS l ON f.id_loja = l.id_loja
GROUP BY l.regiao
ORDER BY receita DESC;
 
SELECT p.subcategoria,
SUM(f.quantidade) AS unidades_vendidas,
COUNT(DISTINCT p.id_produto) AS produtos_diferentes
FROM fato_vendas AS f
INNER JOIN dim_produto AS p ON f.id_produto = p.id_produto
GROUP BY p.subcategoria; 

SELECT p.nome_produto, SUM(f.quantidade) AS unidades
FROM fato_vendas AS f
INNER JOIN dim_produto AS p ON f.id_produto = p.id_produto
GROUP BY p.id_produto, p.nome_produto
ORDER BY unidades DESC
LIMIT 5;

SELECT c.nome, SUM(f.valor_total) AS gasto_total
FROM fato_vendas AS f
INNER JOIN dim_cliente AS c ON f.id_cliente = c.id_cliente
GROUP BY c.id_cliente, c.nome
ORDER BY gasto_total DESC
LIMIT 5;

SELECT f.id_venda, f.valor_total, c.nome, p.nome_produto
FROM fato_vendas AS f 
INNER JOIN dim_cliente AS c
ON f.id_cliente = c.id_cliente
INNER JOIN dim_produto AS p
ON f.id_produto = p.id_produto
WHERE c.nome = 'Brenda Cassiano';

SELECT f.id_venda, f.valor_total, f.id_cliente, c.nome, p.nome_produto
FROM fato_vendas AS f 
INNER JOIN dim_cliente AS c
ON f.id_cliente = c.id_cliente
INNER JOIN dim_produto AS p
ON f.id_produto = p.id_produto
WHERE c.nome = 'Brenda Cassiano'
ORDER BY f.id_cliente;

SELECT c.nome, COUNT(*) AS compras
FROM fato_vendas AS f
INNER JOIN dim_cliente AS c ON f.id_cliente = c.id_cliente
GROUP BY c.id_cliente, c.nome
HAVING COUNT(*) > 40
ORDER BY compras DESC;

DESCRIBE dim_calendario;

SELECT d.ano, SUM(f.valor_total) AS receita
FROM fato_vendas AS f
INNER JOIN dim_calendario AS d ON f.id_data = d.id_data
GROUP BY d.ano
ORDER BY d.ano;

SELECT l.regiao, l.canal, SUM(f.valor_total) AS receita
FROM fato_vendas AS f
INNER JOIN dim_loja AS l ON f.id_loja = l.id_loja
GROUP BY l.regiao, l.canal
ORDER BY l.regiao, receita DESC;








































