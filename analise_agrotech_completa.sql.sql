-- Projeto: analise_de_dados_agrotech
-- Banco: agropecuaria_db | Tabela: tb_vendas_agro

DROP DATABASE IF EXISTS agropecuaria_db;
CREATE DATABASE agropecuaria_db;
USE agropecuaria_db;

CREATE TABLE tb_vendas_agro (
    id INT PRIMARY KEY,
    produto VARCHAR(100),
    categoria VARCHAR(50),
    fornecedor VARCHAR(100),
    estado VARCHAR(50),
    quantidade INT,
    valor_unitario DECIMAL(10,2),
    data_venda DATE,
    estoque BOOLEAN
);

SET SQL_SAFE_UPDATES = 0;

-- Carga inicial (75 registros)
INSERT INTO tb_vendas_agro
(id, produto, categoria, fornecedor, estado, quantidade, valor_unitario, data_venda, estoque)
VALUES
(1, 'Milho Safrinha', 'Grãos', 'AgroSul', 'PR', 120, 89.90, '2025-01-10', true),
(2, 'Soja Premium', 'Grãos', 'Campo Verde', 'MT', 200, 145.50, '2025-01-15', true),
(3, 'Ração Bovina 25kg', 'Rações', 'NutriCampo', 'SC', 80, 110.00, '2025-01-18', true),
(4, 'Fertilizante NPK', 'Fertilizantes', 'AgroMax', 'GO', 50, 320.75, '2025-01-22', false),
(5, 'Herbicida ForteMax', 'Defensivos', 'BioPlant', 'MS', 30, 450.00, '2025-01-25', true),
(6, 'Calcário Agrícola', 'Minerais', 'Solo Forte', 'PR', 300, 45.90, '2025-01-27', true),
(7, 'Semente de Trigo', 'Sementes', 'AgroSul', 'RS', 90, 99.99, '2025-02-01', false),
(8, 'Inseticida Power', 'Defensivos', 'Campo Verde', 'MT', 25, 599.00, '2025-02-03', true),
(9, 'Farelo de Soja', 'Rações', 'NutriCampo', 'SC', 110, 76.50, '2025-02-05', true),
(10, 'Adubo Orgânico', 'Fertilizantes', 'BioPlant', 'SP', 60, 180.00, '2025-02-08', true),
(11, 'Milheto', 'Sementes', 'AgroSul', 'GO', 70, 88.80, '2025-02-10', false),
(12, 'Sal Mineral Bovino', 'Minerais', 'NutriCampo', 'MG', 95, 67.40, '2025-02-12', true),
(13, 'Soja Convencional', 'Grãos', 'Campo Verde', 'MT', 180, 139.00, '2025-02-15', true),
(14, 'Ração Suína 20kg', 'Rações', 'NutriCampo', 'SC', 55, 98.00, '2025-02-17', false),
(15, 'Fungicida Max', 'Defensivos', 'AgroMax', 'PR', 22, 799.90, '2025-02-20', true),
(16, 'Semente de Aveia', 'Sementes', 'AgroSul', 'RS', 65, 72.30, '2025-02-22', true),
(17, 'Ureia Agrícola', 'Fertilizantes', 'Solo Forte', 'GO', 140, 210.00, '2025-02-25', true),
(18, 'Milho Híbrido', 'Grãos', 'Campo Verde', 'MS', 210, 155.90, '2025-03-01', false),
(19, 'Ração Equina', 'Rações', 'NutriCampo', 'SP', 40, 132.75, '2025-03-04', true),
(20, 'Herbicida Select', 'Defensivos', 'BioPlant', 'MT', 28, 499.90, '2025-03-06', true),
(21, 'Calcário Premium', 'Minerais', 'Solo Forte', 'PR', 310, 55.50, '2025-03-08', true),
(22, 'Semente de Pastagem', 'Sementes', 'AgroSul', 'GO', 85, 120.00, '2025-03-10', false),
(23, 'Soja Exportação', 'Grãos', 'Campo Verde', 'MT', 260, 160.00, '2025-03-12', true),
(24, 'Fertilizante Potássico', 'Fertilizantes', 'AgroMax', 'MS', 48, 420.00, '2025-03-14', true),
(25, 'Inseticida Ultra', 'Defensivos', 'BioPlant', 'SP', 18, 890.00, '2025-03-16', false),
(26, 'Ração Avícola', 'Rações', 'NutriCampo', 'SC', 130, 89.50, '2025-03-18', true),
(27, 'Milho Orgânico', 'Grãos', 'AgroSul', 'PR', 95, 110.00, '2025-03-20', true),
(28, 'Adubo Nitrogenado', 'Fertilizantes', 'Solo Forte', 'GO', 75, 275.00, '2025-03-22', true),
(29, 'Semente de Arroz', 'Sementes', 'Campo Verde', 'RS', 60, 140.00, '2025-03-24', false),
(30, 'Fungicida Premium', 'Defensivos', 'AgroMax', 'MT', 15, 950.00, '2025-03-26', true),
(31, 'Farelo Bovino', 'Rações', 'NutriCampo', 'MG', 120, 82.30, '2025-03-28', true),
(32, 'Soja Safra 2025', 'Grãos', 'Campo Verde', 'MS', 230, 150.00, '2025-03-30', false),
(33, 'Calcário Fino', 'Minerais', 'Solo Forte', 'PR', 340, 42.00, '2025-04-01', true),
(34, 'Herbicida AgroPlus', 'Defensivos', 'BioPlant', 'GO', 26, 620.00, '2025-04-03', true),
(35, 'Ração Premium Bovina', 'Rações', 'NutriCampo', 'SC', 88, 145.00, '2025-04-05', false),
(36, 'Semente de Feijão', 'Sementes', 'AgroSul', 'PR', 77, 115.90, '2025-04-07', true),
(37, 'Milho Tradicional', 'Grãos', 'Campo Verde', 'MT', 170, 100.00, '2025-04-10', true),
(38, 'Fertilizante Especial', 'Fertilizantes', 'AgroMax', 'SP', 54, 380.00, '2025-04-12', true),
(39, 'Inseticida Verde', 'Defensivos', 'BioPlant', 'MS', 19, 720.00, '2025-04-15', false),
(40, 'Sal Mineral Premium', 'Minerais', 'Solo Forte', 'MG', 105, 92.00, '2025-04-18', true),
(41, 'Ração Ovina', 'Rações', 'NutriCampo', 'RS', 66, 118.00, '2025-04-20', true),
(42, 'Soja Natural', 'Grãos', 'Campo Verde', 'GO', 190, 148.00, '2025-04-22', false),
(43, 'Semente Especial', 'Sementes', 'AgroSul', 'PR', 59, 132.50, '2025-04-24', true),
(44, 'Fungicida Rural', 'Defensivos', 'AgroMax', 'MT', 24, 845.00, '2025-04-26', true),
(45, 'Adubo Premium', 'Fertilizantes', 'Solo Forte', 'SC', 81, 299.90, '2025-04-28', false),
(46, 'Milho Exportação', 'Grãos', 'Campo Verde', 'MS', 250, 170.00, '2025-05-01', true),
(47, 'Ração Campo Forte', 'Rações', 'NutriCampo', 'GO', 74, 136.40, '2025-05-03', true),
(48, 'Calcário Rural', 'Minerais', 'Solo Forte', 'PR', 330, 48.90, '2025-05-05', false),
(49, 'Herbicida Platinum', 'Defensivos', 'BioPlant', 'SP', 17, 980.00, '2025-05-07', true),
(50, 'Semente Premium', 'Sementes', 'AgroSul', 'RS', 68, 155.00, '2025-05-10', true),
(51, 'Milho Safrinha', 'Grãos', 'AgroSul', 'PR', 120, 89.90, '2025-05-12', true),
(52, 'Soja Premium', 'Grãos', 'Campo Verde', 'MT', 200, 145.50, '2025-05-12', true),
(53, 'Ração Bovina 25kg', 'Rações', 'NutriCampo', 'SC', 80, 110.00, '2025-05-12', true),
(54, 'Milhho Safrinha', 'Grãos', 'AgroSul', 'PR', 95, 88.00, '2025-05-13', true),
(55, 'Sojjja Premium', 'Grãos', 'Campo Verde', 'MT', 180, 140.00, '2025-05-13', true),
(56, 'Racão Bovina 25kg', 'Rações', 'NutriCampo', 'SC', 70, 105.00, '2025-05-13', true),
(57, 'Fertilizanti NPK', 'Fertilizantes', 'AgroMax', 'GO', 45, 310.00, '2025-05-13', false),
(58, 'Insetcida Power', 'Defensivos', 'Campo Verde', 'MT', 20, 580.00, '2025-05-13', true),
(59, 'Milho Híbrido', 'Grãos', 'Campo Vrede', 'MS', 190, 150.00, '2025-05-14', true),
(60, 'Ração Equina', 'Rações', 'NutriCamp', 'SP', 38, 130.00, '2025-05-14', true),
(61, 'Herbicida Select', 'Defensivos', 'Bio Planti', 'MT', 27, 495.00, '2025-05-14', true),
(62, 'Soja Exportação', 'Grãos', 'Campo Verde', 'MT', 250, 1.99, '2025-05-15', true),
(63, 'Fungicida Premium', 'Defensivos', 'AgroMax', 'MT', 12, 99999.99, '2025-05-15', true),
(64, 'Calcário Premium', 'Minerais', 'Solo Forte', 'PR', 300, -45.00, '2025-05-15', true),
(65, 'Adubo Nitrogenado', 'Fertilizantes', 'Solo Forte', 'GO', 70, 0.00, '2025-05-15', true),
(66, 'Milho Tradicional', 'Grãos', 'Campo Verde', 'MT', -10, 100.00, '2025-05-16', true),
(67, 'Ração Ovina', 'Rações', 'NutriCampo', 'RS', 0, 118.00, '2025-05-16', true),
(68, 'Semente Especial', 'Sementes', 'AgroSul', 'PARANA', 59, 132.50, '2025-05-16', true),
(69, 'Herbicida Platinum', 'Defensivos', 'BioPlant', 'SÃO PAULO', 17, 980.00, '2025-05-16', true),
(70, 'Milho Exportação', 'Graos', 'Campo Verde', 'MS', 250, 170.00, '2025-05-17', true),
(71, 'Ração Campo Forte', 'Racao', 'NutriCampo', 'GO', 74, 136.40, '2025-05-17', true),
(72, 'Calcário Rural', 'Minerais', 'Solo Forte', 'PR', 330, 48.90, '2035-01-01', false),
(73, 'Semente Premium', 'Sementes', 'AgroSul', 'RS', 68, 155.00, '2028-12-30', true),
(74, 'XXXXX', 'ERRO', 'DESCONHECIDO', 'XX', -999, -500.00, '2040-01-01', false),
(75, 'TESTE PRODUTO', 'TESTE', 'TESTE', 'TT', 99999, 999999.99, '2099-01-01', true);

-- Parte 1: limpeza e correcoes
DELETE FROM tb_vendas_agro WHERE id IN (51, 52, 53);

UPDATE tb_vendas_agro SET produto = 'Milho Safrinha' WHERE id = 54;
UPDATE tb_vendas_agro SET produto = 'Soja Premium' WHERE id = 55;
UPDATE tb_vendas_agro SET produto = 'Ração Bovina 25kg' WHERE id = 56;
UPDATE tb_vendas_agro SET produto = 'Fertilizante NPK' WHERE id = 57;
UPDATE tb_vendas_agro SET produto = 'Inseticida Power' WHERE id = 58;

UPDATE tb_vendas_agro SET fornecedor = 'Campo Verde' WHERE fornecedor = 'Campo Vrede';
UPDATE tb_vendas_agro SET fornecedor = 'NutriCampo' WHERE fornecedor = 'NutriCamp';
UPDATE tb_vendas_agro SET fornecedor = 'BioPlant' WHERE fornecedor = 'Bio Planti';

UPDATE tb_vendas_agro SET valor_unitario = 160.00 WHERE id = 62;
UPDATE tb_vendas_agro SET valor_unitario = 950.00 WHERE id = 63;
UPDATE tb_vendas_agro SET valor_unitario = 55.50 WHERE id = 64;
UPDATE tb_vendas_agro SET valor_unitario = 275.00 WHERE id = 65;

UPDATE tb_vendas_agro SET quantidade = 170 WHERE id = 66;
UPDATE tb_vendas_agro SET quantidade = 66 WHERE id = 67;

UPDATE tb_vendas_agro SET estado = 'PR' WHERE estado = 'PARANA';
UPDATE tb_vendas_agro SET estado = 'SP' WHERE estado = 'SÃO PAULO';

UPDATE tb_vendas_agro SET categoria = 'Grãos' WHERE categoria = 'Graos';
UPDATE tb_vendas_agro SET categoria = 'Rações' WHERE categoria = 'Racao';

DELETE FROM tb_vendas_agro WHERE data_venda > '2025-12-31';
DELETE FROM tb_vendas_agro
WHERE produto IN ('XXXXX', 'TESTE PRODUTO')
   OR categoria IN ('ERRO', 'TESTE')
   OR fornecedor IN ('DESCONHECIDO', 'TESTE');

UPDATE tb_vendas_agro
SET estoque = false
WHERE categoria = 'Defensivos' AND valor_unitario > 800.00;

-- Parte 2: relatorio gerencial
SELECT COUNT(*) AS produtos_disponiveis FROM tb_vendas_agro WHERE estoque = true;
SELECT fornecedor, COUNT(*) AS quantidade_registros FROM tb_vendas_agro GROUP BY fornecedor ORDER BY quantidade_registros DESC;
SELECT produto, categoria, valor_unitario, estado FROM tb_vendas_agro ORDER BY valor_unitario DESC LIMIT 10;
SELECT categoria, ROUND(AVG(valor_unitario), 2) AS valor_unitario_medio FROM tb_vendas_agro GROUP BY categoria;
SELECT estado, COUNT(*) AS quantidade_registros FROM tb_vendas_agro GROUP BY estado ORDER BY quantidade_registros DESC;
SELECT produto, categoria, quantidade, valor_unitario, estado FROM tb_vendas_agro WHERE categoria IN ('Sementes', 'Grãos') AND estoque = true;
SELECT produto, quantidade, estado FROM tb_vendas_agro WHERE quantidade > 200 ORDER BY quantidade DESC;
SELECT ROUND(SUM(quantidade * valor_unitario), 2) AS valor_potencial_estoque_disponivel FROM tb_vendas_agro WHERE estoque = true;
SELECT categoria, COUNT(*) AS quantidade_indisponiveis FROM tb_vendas_agro WHERE estoque = false GROUP BY categoria HAVING COUNT(*) >= 1;
SELECT produto, categoria, data_venda, valor_unitario, estado FROM tb_vendas_agro WHERE data_venda BETWEEN '2025-03-01' AND '2025-05-31' ORDER BY data_venda ASC;

-- Parte 3: 10 KPIs
-- KPI 01: Taxa de disponibilidade (%)
SELECT ROUND((SUM(CASE WHEN estoque = true THEN 1 ELSE 0 END) * 100.0) / NULLIF(COUNT(*), 0), 2) AS kpi_01_taxa_disponibilidade_pct FROM tb_vendas_agro;

-- KPI 02: Taxa de indisponibilidade por categoria (%)
SELECT categoria, ROUND((SUM(CASE WHEN estoque = false THEN 1 ELSE 0 END) * 100.0) / NULLIF(COUNT(*), 0), 2) AS kpi_02_taxa_indisponibilidade_pct FROM tb_vendas_agro GROUP BY categoria;

-- KPI 03: Total de unidades disponiveis
SELECT COALESCE(SUM(quantidade), 0) AS kpi_03_total_unidades_disponiveis FROM tb_vendas_agro WHERE estoque = true;

-- KPI 04: Media de unidades por registro disponivel
SELECT ROUND(AVG(quantidade), 2) AS kpi_04_media_unidades_disponiveis FROM tb_vendas_agro WHERE estoque = true;

-- KPI 05: Participacao percentual de unidades por estado (%)
SELECT estado, ROUND((SUM(quantidade) * 100.0) / NULLIF((SELECT SUM(quantidade) FROM tb_vendas_agro WHERE estoque = true), 0), 2) AS kpi_05_participacao_unidades_estado_pct FROM tb_vendas_agro WHERE estoque = true GROUP BY estado;

-- KPI 06: Valor potencial do estoque disponivel (R$)
SELECT ROUND(SUM(quantidade * valor_unitario), 2) AS kpi_06_valor_potencial_disponivel_reais FROM tb_vendas_agro WHERE estoque = true;

-- KPI 07: Valor potencial do estoque indisponivel (R$)
SELECT ROUND(SUM(quantidade * valor_unitario), 2) AS kpi_07_valor_potencial_indisponivel_reais FROM tb_vendas_agro WHERE estoque = false;

-- KPI 08: Participacao percentual de registros por fornecedor (%)
SELECT fornecedor, ROUND((COUNT(*) * 100.0) / NULLIF((SELECT COUNT(*) FROM tb_vendas_agro), 0), 2) AS kpi_08_participacao_fornecedor_pct FROM tb_vendas_agro GROUP BY fornecedor;

-- KPI 09: Categorias disponiveis com valor potencial medio acima da media geral (R$)
SELECT categoria, ROUND(AVG(quantidade * valor_unitario), 2) AS kpi_09_valor_potencial_medio_reais
FROM tb_vendas_agro
WHERE estoque = true
GROUP BY categoria
HAVING AVG(quantidade * valor_unitario) > (SELECT AVG(quantidade * valor_unitario) FROM tb_vendas_agro WHERE estoque = true);

-- KPI 10: Participacao no valor potencial disponivel por categoria (%)
SELECT categoria, ROUND((SUM(quantidade * valor_unitario) * 100.0) / NULLIF((SELECT SUM(quantidade * valor_unitario) FROM tb_vendas_agro WHERE estoque = true), 0), 2) AS kpi_10_participacao_valor_potencial_pct FROM tb_vendas_agro WHERE estoque = true GROUP BY categoria;

SET SQL_SAFE_UPDATES = 1;