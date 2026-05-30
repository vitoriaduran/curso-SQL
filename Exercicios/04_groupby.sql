--QUANTOS CLIENTES TEM O EMAIL CADASTRADO

/* SELECT sum(flEmail) 
FROM clientes */

--OU

/* SELECT count(*)  FROM clientes  
WHERE flEmail = 1 */



--QUAL CLIENTE JUNTOU MAIS PONTOS POSITIVOS EM 2025-05

/* SELECT IdCliente,
       sum(QtdePontos)
FROM transacoes

WHERE DtCriacao >= '2025-05-01'
AND DtCriacao < '2025-06-01'
AND QtdePontos > 0

GROUP BY IdCliente

ORDER BY QtdePontos DESC

LIMIT 1 */

--QUAL CLIENTE FEZ MAIS TRANSAÇOES EM 2024

/* SELECT IdCliente, 
       count(DISTINCT IdTransacao),
       count(*)
FROM transacoes

WHERE DtCriacao >= '2024-01-01'
AND DtCriacao < '2025-01-01'

GROUP BY IdCliente

ORDER BY count(DISTINCT IdTransacao) DESC */


--QUANTOS PRODUTOS SAO RPG

/* SELECT DescCategoriaProduto,
       count(*),
    
FROM produtos

WHERE DescCategoriaProduto = 'rpg'

GROUP BY DescCategoriaProduto */

--QUAL O VALOR MEDIO DE PONTOS positivos POR DIA

/* SELECT sum(qtdePontos),
    count(substr(DtCriacao, 1, 10)) AS DiasRepetidos,
    count(DISTINCT substr(DtCriacao, 1, 10)) AS DiasDistintos,
    sum(qtdePontos) / count(DISTINCT substr(DtCriacao, 1, 10)) AS avgMediaPontos
    
FROM transacoes

WHERE qtdePontos > 0 */

--QUAL DIA DA SEMANA TEM MAIS PEDIDOS

/* SELECT 
       strftime('%w', substr(DtCriacao, 1, 10)) AS DIASDASEMANA,
       count(DISTINCT IdTransacao) AS QtTransacao,
       count(IdTransacao) AS QtTransacao3,
       count(*) AS QtTransacao2
FROM transacoes

WHERE substr(DtCriacao, 1, 4) = '2025'

GROUP BY 1 */


--QUAL PRODUTO MAIS TRANSICIONADO

/* SELECT IdProduto,
       count(*)
FROM transacao_produto

GROUP BY IdProduto

ORDER BY count(*) DESC */

--QUAL PRODUTO COM MAIS PONTOS TRANSICIONADOS

SELECT IdProduto,
       sum(vlProduto)
FROM transacao_produto

GROUP BY IdProduto

ORDER BY count(vlProduto) DESC


