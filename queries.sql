USE FIIS4UDB;

-- 1. Consulta utilizando EXISTS
-- Selecionar todos os setores que possuem pelo menos um fundo com P/VP menor que 1.0
SELECT s.nome AS Setor
FROM Setores s
WHERE EXISTS (
    SELECT 1 
    FROM Fundos f
    JOIN IndicadoresFinanceiros i ON f.id = i.fundo_id
    WHERE f.setor_id = s.id 
      AND i.p_vp < 1.0
);

-- 2. Consulta de Dividend Yield médio por Setor
SELECT 
    s.nome AS Setor,
    ROUND(AVG(d.dividend_yield), 2) AS Media_DY,
    COUNT(f.id) AS Total_Fundos
FROM Setores s
JOIN Fundos f ON s.id = f.setor_id
JOIN Dividendos d ON f.id = d.fundo_id
GROUP BY s.nome
ORDER BY Media_DY DESC;

-- 3. Top 10 Fundos com maior Liquidez Diária
SELECT 
    f.ticker,
    s.nome AS Setor,
    i.liquidez_diaria,
    i.preco_atual
FROM Fundos f
JOIN Setores s ON f.setor_id = s.id
JOIN IndicadoresFinanceiros i ON f.id = i.fundo_id
ORDER BY i.liquidez_diaria DESC
LIMIT 10;

-- 4. Verificação de Fundos sem Dividendos registrados (Uso de NOT EXISTS)
SELECT f.ticker
FROM Fundos f
WHERE NOT EXISTS (
    SELECT 1 
    FROM Dividendos d 
    WHERE d.fundo_id = f.id AND d.ultimo_dividendo > 0
);
