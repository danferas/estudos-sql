USE db_vendas;

SELECT nome, email, telefone, data_cadastro FROM dim_cliente LIMIT 10;
SELECT nome_produto, categoria, preco_lista FROM dim_produto LIMIT 10;

SELECT nome, LOWER(nome) AS nome_minusculo, UPPER(nome) AS nome_maiusculo
FROM dim_cliente
LIMIT 10;

SELECT CONCAT('[', nome, ']') AS antes, CONCAT('[', TRIM(nome), ']') AS depois  
FROM dim_cliente
WHERE nome <> TRIM(nome)
LIMIT 10;
 
SELECT nome_produto, LEFT(nome_produto, 8) AS codigo, RIGht(nome_produto, 5) AS ultimos_5
FROM dim_produto 
LIMIT 10;
 
SELECT nome_produto, POSITION(' ' IN nome_produto) AS posicao_espaco, SUBSTRING(nome_produto, 10) AS nome_sem_codigo
FROM dim_produto
LIMIT 10; 

SELECT nome_produto, preco_lista 
FROM dim_produto 
ORDER BY preco_lista DESC 
LIMIT 3;
 
SELECT nome_produto, CAST(preco_lista AS DECIMAL(10,2)) AS preco
FROM dim_produto
ORDER BY preco DESC
LIMIT 10;
 
SELECT data_cadastro, CAST(data_cadastro AS DATE) AS cadastro_como_data
FROM dim_cliente
LIMIT 3;
 
SELECT data_venda, NOW() AS agora, CURDATE() AS hoje, DATEDIFF(CURDATE(), data_venda) AS dias_desde_a_venda
FROM fato_vendas
LIMIT 10;
 
SELECT data_venda, YEAR(data_venda) AS ano,
MONTH(data_venda) AS mes,
DAY(data_venda) AS dia
FROM fato_vendas
LIMIT 10;
 
SELECT data_venda, DATE_FORMAT(data_venda, '%d/%m/%Y' ) AS data_brasileira
FROM fato_vendas
LIMIT 10;
 
SELECT valor_total, FORMAT(valor_total, 2) AS valor_formatado
FROM fato_vendas
LIMIT 5;

-- FAXINA DOS DADOS

SET SQL_SAFE_UPDATES = 0;
 
-- BACKUP

CREATE TABLE dim_produto_bkp AS SELECT * FROM dim_produto;
CREATE TABLE dim_cliente_bkp AS SELECT * FROM dim_cliente;
 
UPDATE dim_cliente
SET nome = CONCAT('Cliente ', id_cliente);

UPDATE dim_cliente
SET email = CONCAT('cliente_', id_cliente, '@cliente.com.br');

SELECT * FROM dim_cliente LIMIT 10;

SELECT telefone, CONCAT(SUBSTRING(telefone, 2, 2), SUBSTRING(telefone, 6, 5), RIGHT(telefone, 4)) AS como_ficara
FROM dim_cliente
WHERE telefone LIKE '(%'
LIMIT 5;

SELECT CHAR_LENGTH(telefone)
FROM dim_cliente
WHERE telefone LIKE '(%'
LIMIT 5;

UPDATE dim_cliente
SET telefone = CONCAT(SUBSTRING(telefone, 2, 2), SUBSTRING(telefone, 6, 5), RIGHT(telefone, 4))
WHERE telefone LIKE '(%';
 
DESCRIBE dim_cliente;

ALTER TABLE dim_cliente
MODIFY data_cadastro DATE NOT NULL;

SELECT categoria COLLATE utf8mb4_bin AS categoria_gravada, COUNT(*) AS qtd
FROM dim_produto
GROUP BY categoria COLLATE utf8mb4_bin
ORDER BY categoria_gravada;

UPDATE dim_produto
SET categoria = CASE categoria
                  WHEN 'Beleza'             THEN 'Beleza'
                  WHEN 'Casa e Decoração'   THEN 'Casa e Decoração'
                  WHEN 'Eletrônicos'        THEN 'Eletrônicos'
                  WHEN 'Esportes'           THEN 'Esportes'
                  WHEN 'Livros e Papelaria' THEN 'Livros e Papelaria'
                  WHEN 'Moda'               THEN 'Moda'
                  ELSE categoria
                END;
                
SELECT * FROM dim_produto;
 
SELECT LEFT(nome_produto, POSITION(' ' IN nome_produto) - 1) AS codigo,
       SUBSTRING(nome_produto, POSITION(' ' IN nome_produto) + 1) AS nome
FROM dim_produto
LIMIT 5;

DESCRIBE dim_produto;

ALTER TABLE dim_produto
ADD COLUMN codigo_produto VARCHAR(10) AFTER id_produto;

UPDATE dim_produto
SET codigo_produto = LEFT(nome_produto, POSITION(' ' IN nome_produto) - 1);

UPDATE dim_produto
SET nome_produto = SUBSTRING(nome_produto, POSITION(' ' IN nome_produto) + 1);

ALTER TABLE dim_produto
MODIFY codigo_produto VARCHAR(10) NOT NULL UNIQUE;

ALTER TABLE dim_produto
MODIFY preco_lista DECIMAL(10, 2) NOT NULL;
 
INSERT INTO dim_cliente
       (id_cliente, nome, email, telefone, genero, data_nascimento, cidade, estado, data_cadastro)
VALUES (-1, 'Cliente não identificado', 'nao.informado@semcadastro.com', '00000000000',
        'Não informado', '1900-01-01', 'Não informado', 'NA', '1900-01-01');
        
UPDATE fato_vendas
SET id_cliente = -1
WHERE id_cliente IS NULL;

SELECT * FROM fato_vendas
WHERE id_cliente = -1;

ALTER TABLE fato_vendas
MODIFY id_cliente INT NOT NULL;

DESCRIBE fato_vendas;

SELECT SUM(valor_total) AS receita FROM fato_vendas
WHERE id_cliente = -1;


 
 
 
 
 




