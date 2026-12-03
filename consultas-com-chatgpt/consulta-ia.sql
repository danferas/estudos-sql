CREATE DATABASE db_sales;

USE db_sales;

CREATE TABLE RegionalSales (
    Region VARCHAR(50),
    Product VARCHAR(50),
    Sales INT,
    SaleDate DATE
);

INSERT INTO RegionalSales (Region, Product, Sales, SaleDate)
VALUES
('North', 'Widget A', 120, '2023-01-10'),
('South', 'Widget B', 200, '2023-01-15'),
('East', 'Widget A', 300, '2023-02-01'),
('West', 'Widget C', 150, '2023-02-20'),
('North', 'Widget B', 250, '2023-02-25'),
('South', 'Widget A', 180, '2023-03-05'),
('East', 'Widget C', 310, '2023-03-10'),
('West', 'Widget A', 220, '2023-03-15');

-- ------------------------------------------------------------------------------------------------
-- Etapa 1) Formular uma pergunta.
-- Pergunta: Qual é o total de vendas por região e qual região apresentou o maior volume de vendas?
-- ------------------------------------------------------------------------------------------------

-- ----------------------------------------------------------------------------------------------------------------
-- Etapa 2) Usar o ChatGPT.
-- Prompt utilizado: "Escreva uma consulta SQL para encontrar o total de vendas por região na tabela RegionalSales. 
-- Agrupe os resultados por região."
-- ----------------------------------------------------------------------------------------------------------------
SELECT Region, SUM(Sales) AS TotalSales
FROM RegionalSales
GROUP BY Region;


-- ---------------------------------------------------------------------------------
-- Etapa 3) Refinar Sua Consulta
-- Prompts de acompanhamento: "Exclua regiões com vendas totais inferiores a 200" e
-- "Classifique por total de vendas em ordem decrescente".
-- ---------------------------------------------------------------------------------
SELECT Region, SUM(Sales) AS TotalSales
FROM RegionalSales
GROUP BY Region
HAVING SUM(Sales) >= 200
ORDER BY TotalSales DESC, Region;


-- --------------------------------------------------------------------
-- Etapa 4) Executar e validar.
-- Resultado esperado:
-- Region	TotalSales
-- East		610
-- South	380
-- North	370
-- West		370
-- O HAVING não exclui nenhuma região, pois todas ficam acima de 200.
-- Se quiser ver o filtro agir, teste com >= 400: só East permanece.
-- -------------------------------------------------------------------


-- --------------------------------------------------------------------------------------------
-- Etapa 5) Analisar os resultados.
-- East lidera com 610, cerca de 35,3% do total geral de 1.730.
-- South, North e West ficam próximas (370 a 380).
-- Por produto (cálculo à parte), Widget A soma 820, contra 460 do Widget C e 450 do Widget B.
-- A amostra é pequena (8 linhas), então não dá para generalizar.
-- --------------------------------------------------------------------------------------------


-- ---------------------------------------------------------------------------------------
-- Bônus - Etapa 6) Criar uma Consulta de Acompanhamento.
-- Insight inicial: A região East apresentou o maior volume de vendas.
-- Também podemos investigar o desempenho de um produto específico.
-- Pergunta de acompanhamento: Qual foi a evolução mensal das vendas do produto Widget A?
-- ---------------------------------------------------------------------------------------
SELECT DATE_FORMAT(SaleDate, '%Y-%m') AS Month, SUM(Sales) AS TotalSales
FROM RegionalSales
WHERE Product = 'Widget A'
GROUP BY DATE_FORMAT(SaleDate, '%Y-%m')
ORDER BY Month;

-- Resultado esperado:
-- Month	TotalSales
-- 2023-01	120
-- 2023-02	300
-- 2023-03	400

-- Insight: As vendas do Widget A apresentaram crescimento ao longo dos três meses analisados. 
-- Em janeiro, foram 120 em vendas; em fevereiro, 300; e em março, 400. 
-- Isso indica uma evolução positiva no desempenho do produto durante o período.

