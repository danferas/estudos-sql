USE db_vendas;

DESCRIBE fato_vendas;
DESCRIBE dim_cliente;

-- INNER JOIN
SELECT fato_vendas.id_venda, fato_vendas.valor_total, dim_loja.nome_loja
FROM fato_vendas INNER JOIN dim_loja
ON fato_vendas.id_loja = dim_loja.id_loja LIMIT 10;

SELECT f.id_venda, f.valor_total, l.nome_loja
FROM fato_vendas AS f INNER JOIN dim_loja AS l
ON f.id_loja = l.id_loja LIMIT 10;

SELECT *
FROM fato_vendas INNER JOIN dim_loja
ON fato_vendas.id_loja = dim_loja.id_loja 
LIMIT 10;

SELECT f.id_venda, f.valor_total, c.nome
FROM fato_vendas AS f INNER JOIN dim_cliente AS c
ON f.id_cliente = c.id_cliente;

SELECT f.id_venda, f.valor_total, l.nome_loja
FROM fato_vendas AS f INNER JOIN dim_loja AS l
ON f.id_loja = l.id_loja 
WHERE l.canal = 'Online';

-- LEFT JOIN
SELECT f.id_venda, f.valor_total, c.nome
FROM fato_vendas AS f LEFT JOIN dim_cliente AS c
ON f.id_cliente = c.id_cliente
WHERE c.id_cliente IS NULL;

SELECT f.id_venda, f.valor_total, c.nome
FROM fato_vendas AS f LEFT JOIN dim_cliente AS c
ON f.id_cliente = c.id_cliente
WHERE c.id_cliente IS NOT NULL;

SELECT f.id_venda, f.valor_total, c.nome
FROM fato_vendas AS f LEFT JOIN dim_cliente AS c
ON f.id_cliente = c.id_cliente
WHERE c.nome <> '';

-- RIGHT JOIN
SELECT f.id_venda, f.valor_total, c.nome
FROM fato_vendas AS f RIGHT JOIN dim_cliente AS c
ON f.id_cliente = c.id_cliente;

SELECT f.id_venda, f.valor_total, c.nome
FROM fato_vendas AS f RIGHT JOIN dim_cliente AS c
ON f.id_cliente = c.id_cliente
WHERE f.id_cliente IS NULL;

-- FULL JOIN
SELECT f.id_venda, f.valor_total, c.nome
FROM fato_vendas AS f LEFT JOIN dim_cliente AS c
ON f.id_cliente = c.id_cliente
UNION
SELECT f.id_venda, f.valor_total, c.nome
FROM fato_vendas AS f RIGHT JOIN dim_cliente AS c
ON f.id_cliente = c.id_cliente;

SELECT f.id_venda, f.valor_total, c.nome
FROM fato_vendas AS f LEFT JOIN dim_cliente AS c
ON f.id_cliente = c.id_cliente
WHERE c.id_cliente IS NULL
UNION
SELECT f.id_venda, f.valor_total, c.nome
FROM fato_vendas AS f RIGHT JOIN dim_cliente AS c
ON f.id_cliente = c.id_cliente
WHERE f.id_venda IS NULL;








