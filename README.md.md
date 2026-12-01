# Análise de Dados — AgroTech Solutions

## Visão geral
Este projeto tem como objetivo preparar, tratar e analisar os dados de vendas e estoque da **AgroTech Solutions** no banco `agropecuaria_db` (tabela `tb_vendas_agro`), deixando o script pronto para execução e os resultados documentados para repasse a outra equipe.

* **Integrantes:** `[Preencher com o nome dos integrantes]`
* **O que foi feito em cada parte:**
  * **Base inicial:** criação do banco `agropecuaria_db`, da tabela `tb_vendas_agro` e carga inicial com 75 registros.
  * **Parte 1 (Limpeza e tratamento):** remoção de duplicatas, datas futuras inválidas e linhas de teste/erro, além da padronização de nomes de produtos, fornecedores, categorias, estados, quantidades, valores unitários e status de estoque.
  * **Parte 2 (Relatório gerencial):** consultas com filtros, agrupamentos, ordenações e somas para entender disponibilidade, fornecedores, estados, preços, quantidades e valor potencial do estoque.
  * **Parte 3 (10 KPIs):** cálculo dos indicadores `KPI 01` a `KPI 10` sobre disponibilidade, volume de unidades, participação percentual e valor potencial do estoque (`quantidade * valor_unitario`).
  * **Parte 4 (Documentação e publicação):** organização deste `README.md`, do arquivo `.sql` completo e dos slides no repositório `analise_de_dados_agrotech`.

## Como executar
* **Requisitos:** MySQL Server e MySQL Workbench (ou outro cliente SQL compatível) instalados e ativos.
* **Arquivo SQL completo:** `analise_agrotech_completa.sql` (cria o banco e a tabela, insere os dados iniciais, aplica a limpeza e executa as consultas das Partes 2 e 3).
* **Como rodar:**
  1. Abra o arquivo `analise_agrotech_completa.sql` no MySQL Workbench.
  2. Execute todo o script em um ambiente onde o banco ainda não exista (ou deixe o script recriar a base do zero).
  3. Confira os resultados gerados pelas consultas das Partes 2 e 3.

## Dicionário de dados
A tabela **`tb_vendas_agro`** guarda os registros de movimentação/venda e estoque da AgroTech Solutions. **Cada linha representa um registro de produto** com suas informações de venda, localização, fornecedor, quantidade, preço unitário, data e disponibilidade.

| Coluna | Tipo de dado | Descrição | Restrições / regras | Exemplo (base tratada) |
| :--- | :--- | :--- | :--- | :--- |
| `id` | `INT` | Identificador único do registro. | `PRIMARY KEY` (único e obrigatório). | `1` |
| `produto` | `VARCHAR(100)` | Nome do produto agropecuário. | Texto até 100 caracteres; sem erros de digitação nem registros de teste (`XXXXX`, `TESTE PRODUTO`). | `Milho Safrinha` |
| `categoria` | `VARCHAR(50)` | Categoria do produto (`Grãos`, `Rações`, `Fertilizantes`, `Defensivos`, `Minerais`, `Sementes`). | Texto até 50 caracteres; padronizada com acentuação correta e sem `ERRO`/`TESTE`. | `Grãos` |
| `fornecedor` | `VARCHAR(100)` | Fornecedor responsável pelo produto. | Texto até 100 caracteres; nomes corrigidos e sem `DESCONHECIDO`/`TESTE`. | `AgroSul` |
| `estado` | `VARCHAR(50)` | Sigla do estado (`UF`) do registro. | Texto até 50 caracteres; nomes por extenso convertidos para sigla (`PR`, `SP`). | `PR` |
| `quantidade` | `INT` | Quantidade de unidades no registro. | Inteiro; na base tratada deve ser maior que zero (`> 0`). | `120` |
| `valor_unitario` | `DECIMAL(10,2)` | Preço unitário do produto em reais (`R$`). | Decimal com 2 casas; na base tratada deve ser positivo (`> 0.00`) e sem valores extremos incorretos. | `89.90` |
| `data_venda` | `DATE` | Data do registro da venda. | Formato `AAAA-MM-DD`; datas futuras após `2025-12-31` foram removidas. | `2025-01-10` |
| `estoque` | `BOOLEAN` | Indica se o item está disponível (`true`) ou indisponível (`false`). | Booleano (`TRUE`/`FALSE`); defensivos com `valor_unitario > 800.00` ficaram `false`. | `true` |

### Como interpretar `quantidade`, `estoque` e `data_venda`
* **`quantidade`:** indica o número de unidades do registro; multiplicada por `valor_unitario` (`quantidade * valor_unitario`), forma o **valor potencial do estoque**.
* **`estoque`:** mostra se o registro está disponível (`true`) ou indisponível (`false`) para atendimento/análise de estoque disponível.
* **`data_venda`:** indica a data da venda (`AAAA-MM-DD`). Registros com data posterior a `2025-12-31` foram excluídos por serem datas futuras inválidas na base.

## Resultados do tratamento e do relatório gerencial

### Principais correções da Parte 1
* **Antes da limpeza:** 75 registros (`id` de `1` a `75`).
* **Depois da limpeza:** 68 registros (7 registros removidos: `51`, `52`, `53`, `72`, `73`, `74` e `75`).
* **Correções aplicadas:**
  * Exclusão de duplicatas (`id` `51`, `52` e `53`), datas futuras (`> '2025-12-31'`) e linhas de teste/erro (`id` `74` e `75`).
  * Correção de digitação em produtos (`id` `54` a `58`), fornecedores (`Campo Vrede`, `NutriCamp`, `Bio Planti`), categorias (`Graos` -> `Grãos`, `Racao` -> `Rações`) e estados (`PARANA` -> `PR`, `SÃO PAULO` -> `SP`).
  * Ajuste de valores unitários inválidos (`id` `62` a `65`) e quantidades inválidas (`id` `66` e `67`).
  * Marcação de `estoque = false` para defensivos com `valor_unitario > 800.00`.

### Principais resultados da Parte 2
* **Disponibilidade:** 52 registros estão disponíveis (`estoque = true`) e 16 estão indisponíveis (`estoque = false`).
* **Fornecedores com mais registros:** `Campo Verde` e `NutriCampo` têm 12 registros cada, seguidos por `AgroSul` (11), `Solo Forte` (10), `BioPlant` (8) e `AgroMax` (7).
* **Estados com mais registros:** `PR` lidera com 12 registros, seguido por `MT` (11), `GO` (10), `SC` (9), `RS` (7), `MS` (7), `SP` (6) e `MG` (3).
* **Preços, volumes e estoque:** os maiores valores unitários chegam a `R$ 980,00` e `R$ 950,00` em `Defensivos`; itens acima de 200 unidades concentram-se principalmente em `Minerais` (calcários até 340 unidades) e `Grãos` (soja e milho até 260 unidades); o valor potencial do estoque disponível soma `R$ 430.391,80`.

## Catálogo e resultados dos 10 KPIs

> Em todos os cálculos percentuais, o denominador utiliza `NULLIF(..., 0)` para evitar erro de divisão por zero.

### KPI 01 — Taxa de disponibilidade de registros (%)
* **Objetivo:** mostrar qual percentual dos registros tratados está disponível em estoque.
* **Tabela e colunas:** `tb_vendas_agro` (`estoque`).
* **Regra de cálculo:** `ROUND((SUM(CASE WHEN estoque = true THEN 1 ELSE 0 END) * 100.0) / NULLIF(COUNT(*), 0), 2)` — numerador: registros com `estoque = true` (52); denominador: total de registros (68); divisão por zero tratada com `NULLIF(COUNT(*), 0)`.
* **Filtros:** nenhum (todos os 68 registros).
* **Unidade de medida:** `%`.
* **Resultado:** `76.47%`.
* **Interpretação gerencial:** a maior parte da base tratada está disponível, mas cerca de um quarto dos registros está indisponível.

### KPI 02 — Taxa de indisponibilidade por categoria (%)
* **Objetivo:** medir o percentual de registros indisponíveis em cada categoria.
* **Tabela e colunas:** `tb_vendas_agro` (`categoria`, `estoque`).
* **Regra de cálculo:** `ROUND((SUM(CASE WHEN estoque = false THEN 1 ELSE 0 END) * 100.0) / NULLIF(COUNT(*), 0), 2)` agrupado por `categoria` — numerador: indisponíveis da categoria; denominador: total da categoria; divisão por zero tratada com `NULLIF(COUNT(*), 0)`.
* **Filtros:** nenhum (agrupado por `categoria`).
* **Unidade de medida:** `%`.
* **Resultado:** `Defensivos` (41.67%), `Sementes` (33.33%), `Grãos` (23.08%), `Rações` (18.18%), `Fertilizantes` (16.67%) e `Minerais` (16.67%).
* **Interpretação gerencial:** `Defensivos` e `Sementes` têm os maiores índices de indisponibilidade e pedem atenção em compras, estoque e regras de bloqueio.

### KPI 03 — Total de unidades disponíveis
* **Objetivo:** somar todas as unidades disponíveis em estoque.
* **Tabela e colunas:** `tb_vendas_agro` (`quantidade`, `estoque`).
* **Regra de cálculo:** `COALESCE(SUM(quantidade), 0)`.
* **Filtros:** `estoque = true`.
* **Unidade de medida:** unidades.
* **Resultado:** `6269`.
* **Interpretação gerencial:** há 6.269 unidades disponíveis para atendimento na base tratada.

### KPI 04 — Média de unidades por registro disponível
* **Objetivo:** calcular a média de unidades por registro entre os itens disponíveis.
* **Tabela e colunas:** `tb_vendas_agro` (`quantidade`, `estoque`).
* **Regra de cálculo:** `ROUND(AVG(quantidade), 2)`.
* **Filtros:** `estoque = true`.
* **Unidade de medida:** unidades por registro.
* **Resultado:** `120.56`.
* **Interpretação gerencial:** cada registro disponível tem em média cerca de 120,56 unidades, refletindo lotes maiores em categorias de volume.

### KPI 05 — Participação percentual de unidades por estado (%)
* **Objetivo:** mostrar quanto cada estado representa do total de unidades disponíveis.
* **Tabela e colunas:** `tb_vendas_agro` (`estado`, `quantidade`, `estoque`).
* **Regra de cálculo:** `ROUND((SUM(quantidade) * 100.0) / NULLIF((SELECT SUM(quantidade) FROM tb_vendas_agro WHERE estoque = true), 0), 2)` agrupado por `estado` — numerador: soma de `quantidade` do estado (`estoque = true`); denominador: total de unidades disponíveis (6.269); divisão por zero tratada com `NULLIF(..., 0)`.
* **Filtros:** `estoque = true`.
* **Unidade de medida:** `%`.
* **Resultado:** `PR` (28.59%), `MT` (19.46%), `GO` (12.16%), `SC` (11.17%), `RS` (9.33%), `MS` (8.61%), `MG` (8.60%) e `SP` (2.09%).
* **Interpretação gerencial:** `PR` e `MT` concentram quase metade (48.05%) das unidades disponíveis, sendo pontos-chave para logística e distribuição.

### KPI 06 — Valor potencial do estoque disponível (R$)
* **Objetivo:** calcular o valor potencial do estoque (`quantidade * valor_unitario`) dos itens disponíveis.
* **Tabela e colunas:** `tb_vendas_agro` (`quantidade`, `valor_unitario`, `estoque`).
* **Regra de cálculo:** `ROUND(SUM(quantidade * valor_unitario), 2)`.
* **Filtros:** `estoque = true`.
* **Unidade de medida:** `R$`.
* **Resultado:** `R$ 430391.80`.
* **Interpretação gerencial:** representa o valor potencial do estoque pronto para venda na base tratada (`R$ 430.391,80`).

### KPI 07 — Valor potencial do estoque indisponível (R$)
* **Objetivo:** calcular o valor potencial do estoque (`quantidade * valor_unitario`) dos itens indisponíveis.
* **Tabela e colunas:** `tb_vendas_agro` (`quantidade`, `valor_unitario`, `estoque`).
* **Regra de cálculo:** `ROUND(SUM(quantidade * valor_unitario), 2)`.
* **Filtros:** `estoque = false`.
* **Unidade de medida:** `R$`.
* **Resultado:** `R$ 138803.00`.
* **Interpretação gerencial:** há `R$ 138.803,00` em valor potencial do estoque fora de disponibilidade imediata.

### KPI 08 — Participação percentual de registros por fornecedor (%)
* **Objetivo:** medir a participação de cada fornecedor no total de registros tratados.
* **Tabela e colunas:** `tb_vendas_agro` (`fornecedor`).
* **Regra de cálculo:** `ROUND((COUNT(*) * 100.0) / NULLIF((SELECT COUNT(*) FROM tb_vendas_agro), 0), 2)` agrupado por `fornecedor` — numerador: registros do fornecedor; denominador: total de registros (68); divisão por zero tratada com `NULLIF(..., 0)`.
* **Filtros:** nenhum (agrupado por `fornecedor`).
* **Unidade de medida:** `%`.
* **Resultado:** `Campo Verde` (17.65%), `NutriCampo` (17.65%), `AgroSul` (16.18%), `Solo Forte` (14.71%), `BioPlant` (11.76%) e `AgroMax` (10.29%).
* **Interpretação gerencial:** os fornecedores têm participação equilibrada, com leve liderança de `Campo Verde` e `NutriCampo`.

### KPI 09 — Categorias disponíveis com valor potencial médio acima da média geral (R$)
* **Objetivo:** identificar categorias disponíveis cujo valor potencial médio do estoque (`AVG(quantidade * valor_unitario)`) supera a média geral dos registros disponíveis.
* **Tabela e colunas:** `tb_vendas_agro` (`categoria`, `quantidade`, `valor_unitario`, `estoque`).
* **Regra de cálculo:** `ROUND(AVG(quantidade * valor_unitario), 2)` por `categoria` com `HAVING AVG(quantidade * valor_unitario) > (SELECT AVG(quantidade * valor_unitario) FROM tb_vendas_agro WHERE estoque = true)`.
* **Filtros:** `estoque = true` e média por categoria acima da média geral disponível (`R$ 8276.77`).
* **Unidade de medida:** `R$`.
* **Resultado:** `Grãos` (`R$ 23099.50`), `Minerais` (`R$ 13739.00`) e `Defensivos` (`R$ 11716.60`).
* **Interpretação gerencial:** essas três categorias geram maior valor potencial médio por registro disponível e merecem prioridade comercial e de acompanhamento.

### KPI 10 — Participação no valor potencial disponível por categoria (%)
* **Objetivo:** mostrar quanto cada categoria disponível representa do valor potencial do estoque disponível total.
* **Tabela e colunas:** `tb_vendas_agro` (`categoria`, `quantidade`, `valor_unitario`, `estoque`).
* **Regra de cálculo:** `ROUND((SUM(quantidade * valor_unitario) * 100.0) / NULLIF((SELECT SUM(quantidade * valor_unitario) FROM tb_vendas_agro WHERE estoque = true), 0), 2)` agrupado por `categoria` — numerador: valor potencial do estoque da categoria (`estoque = true`); denominador: valor potencial do estoque disponível total (`R$ 430391.80`); divisão por zero tratada com `NULLIF(..., 0)`.
* **Filtros:** `estoque = true`.
* **Unidade de medida:** `%`.
* **Resultado:** `Grãos` (42.91%), `Defensivos` (19.04%), `Minerais` (16.00%), `Rações` (11.17%), `Fertilizantes` (7.72%) e `Sementes` (3.15%).
* **Interpretação gerencial:** `Grãos` representa quase metade do valor potencial disponível (42.91%), seguida por `Defensivos` e `Minerais`.

## Conclusão gerencial
Os três KPIs mais importantes para apoiar decisões são:

1. **KPI 06 — Valor potencial do estoque disponível (`R$ 430391.80`) e KPI 10 — Participação por categoria (`Grãos` com `42.91%`):** indicam onde está o maior potencial financeiro imediato, ajudando a **priorizar vendas, promoções e foco comercial** nas categorias de maior peso.
2. **KPI 02 — Taxa de indisponibilidade por categoria (`Defensivos` com `41.67%` e `Sementes` com `33.33%`):** mostram onde há maior falta/bloqueio de itens, apoiando **decisões de reposição, compras e revisão de regras de estoque**.
3. **KPI 05 — Participação de unidades por estado (`PR` com `28.59%` e `MT` com `19.46%`):** apontam onde está concentrado o volume físico disponível, auxiliando na **logística, armazenagem e distribuição regional**.