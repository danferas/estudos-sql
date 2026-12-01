USE db_vendas;

SELECT COUNT(*) FROM dim_cliente;

SELECT COUNT(*) AS total_clientes_sp
FROM dim_cliente WHERE estado = 'SP';

SELECT SUM(valor_total) AS receita_total FROM fato_vendas;

SELECT SUM(valor_total) AS receita_total 
FROM fato_vendas
WHERE status_pedido = 'Devolvido';

DESCRIBE fato_vendas;

SELECT SUM(valor_total) AS receita_total_2025
FROM fato_vendas
WHERE data_venda >= '2025-01-01'
AND data_venda < '2026-01-01';

SELECT AVG(valor_total) AS ticket_medio FROM fato_vendas;

SELECT ROUND(AVG(valor_total), 2) AS ticket_medio FROM fato_vendas;

SELECT MAX(valor_total) AS maior_venda,
MIN(valor_total) AS menor_venda FROM fato_vendas;

SELECT COUNT(DISTINCT id_cliente) AS clientes_que_compraram FROM fato_vendas;

SELECT estado, COUNT(*) AS quantidade_clientes FROM dim_cliente 
GROUP BY estado ORDER BY quantidade_clientes DESC, estado ASC LIMIT 5;

SELECT id_loja, SUM(valor_total) AS receita FROM fato_vendas
GROUP BY id_loja ORDER BY receita DESC LIMIT 5;

DESCRIBE dim_clientes;

SELECT estado, COUNT(*) AS quantidade_clientes FROM dim_cliente
WHERE genero = 'Feminino' AND email <> '' 
GROUP BY estado HAVING COUNT(*) > 15;

SELECT id_loja, SUM(valor_total) AS receita
FROM fato_vendas GROUP BY id_loja
HAVING SUM(valor_total) > 300000;

SELECT id_loja, CONCAT('R$ ', FORMAT(SUM(valor_total), 2, 'pt_BR')) 
AS receita FROM fato_vendas 
GROUP BY id_loja HAVING SUM(valor_total) > 300000;

SELECT id_loja, CONCAT('R$ ', REPLACE(REPLACE(REPLACE(FORMAT(SUM(valor_total),2),'.', '@'), ',','.'),'@',',')) 
AS receita FROM fato_vendas
GROUP BY id_loja HAVING SUM(valor_total) > 300000;

SELECT id_produto, date_format(data_venda, '%d/%m/%Y') AS data_venda 
FROM fato_vendas LIMIT 5;

















