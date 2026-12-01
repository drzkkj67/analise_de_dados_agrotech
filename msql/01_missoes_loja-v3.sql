-- 1. MISSOES SQL (produtos)
CREATE DATABASE IF NOT EXISTS bd_missoes_loja;
USE bd_missoes_loja;

CREATE TABLE IF NOT EXISTS produtos (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(100) NOT NULL,
    categoria VARCHAR(60) NOT NULL,
    preco DECIMAL(10,2) NOT NULL,
    estoque INT NOT NULL
);

INSERT INTO produtos (nome, categoria, preco, estoque) VALUES
('Mouse Gamer', 'Periféricos', 129.90, 25),
('Teclado Mecânico', 'Periféricos', 299.50, 14),
('Headset USB', 'Periféricos', 189.00, 4),
('Webcam Full HD', 'Periféricos', 249.90, 0),
('Monitor 24"', 'Monitores', 899.00, 12),
('Monitor 27"', 'Monitores', 1349.90, 6),
('Suporte Articulado', 'Monitores', 149.00, 30),
('Cabo HDMI 2m', 'Cabos', 39.90, 60),
('Cabo USB-C', 'Cabos', 49.50, 18),
('Adaptador HUB', 'Cabos', 89.90, 3);

-- FLOOR: arredonda para baixo
SELECT nome, preco, FLOOR(preco) AS preco_baixo FROM produtos;
SELECT nome, estoque, FLOOR(estoque / 6) AS caixas_completas FROM produtos;
SELECT nome, estoque, FLOOR(estoque / 4) AS kits_completos FROM produtos;
SELECT categoria, AVG(preco) AS media_original, FLOOR(AVG(preco)) AS media_baixa FROM produtos GROUP BY categoria;

-- CEILING: arredonda para cima
SELECT nome, preco, CEILING(preco) AS preco_cima FROM produtos;
SELECT nome, estoque, CEILING(estoque / 6) AS caixas_necessarias FROM produtos;
SELECT nome, CEILING(25 / 8) AS pacotes_necessarios FROM produtos;
SELECT nome, preco, FLOOR(preco) AS baixo, CEILING(preco) AS cima, CEILING(preco) - FLOOR(preco) AS diferenca FROM produtos;

-- HAVING: filtra grupos apos GROUP BY
SELECT categoria, COUNT(*) AS qtd_produtos FROM produtos GROUP BY categoria HAVING COUNT(*) > 3;
SELECT categoria, SUM(estoque) AS total_estoque FROM produtos GROUP BY categoria HAVING SUM(estoque) > 50;
SELECT categoria, AVG(preco) AS preco_medio FROM produtos GROUP BY categoria HAVING AVG(preco) > 100.00;
SELECT categoria, SUM(preco * estoque) AS valor_total FROM produtos WHERE estoque > 0 GROUP BY categoria HAVING SUM(preco * estoque) > 5000.00;

-- CASE: classificacao por condicao
SELECT nome, estoque,
CASE WHEN estoque = 0 THEN 'Fora de estoque' ELSE 'Disponível' END AS classificacao
FROM produtos;

SELECT nome, estoque,
CASE
    WHEN estoque = 0 THEN 'Esgotado'
    WHEN estoque BETWEEN 1 AND 5 THEN 'Estoque crítico'
    WHEN estoque BETWEEN 6 AND 20 THEN 'Estoque moderado'
    ELSE 'Estoque adequado'
END AS classificacao
FROM produtos;

SELECT nome, preco,
CASE
    WHEN preco < 100.00 THEN 'Econômico'
    WHEN preco BETWEEN 100.00 AND 500.00 THEN 'Intermediário'
    ELSE 'Premium'
END AS classificacao
FROM produtos;

SELECT nome, estoque,
CASE WHEN estoque < 20 THEN 20 - estoque ELSE 0 END AS reposicao
FROM produtos;

-- Desafio final
SELECT
    categoria,
    COUNT(*) AS qtd_produtos,
    SUM(estoque) AS total_unidades,
    AVG(preco) AS preco_medio_original,
    CEILING(AVG(preco)) AS preco_medio_cima,
    SUM(preco * estoque) AS valor_total_estoque,
    CASE
        WHEN SUM(estoque) < 20 THEN 'Reposição urgente'
        WHEN SUM(estoque) BETWEEN 20 AND 50 THEN 'Atenção'
        ELSE 'Estoque confortável'
    END AS classificacao_estoque
FROM produtos
GROUP BY categoria
HAVING COUNT(*) >= 2
ORDER BY total_unidades ASC;