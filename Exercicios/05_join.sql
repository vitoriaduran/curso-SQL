--QUAL CATEGORIA TEM MAIS PRODUTORS VENDIDOS

/* SELECT  transacao_produto.IdTransacao,
        produtos.DescCategoriaProduto,
        count(DISTINCT transacao_produto.IdTransacao)
FROM transacao_produto 
LEFT JOIN produtos
ON transacao_produto.IdProduto = produtos.IdProduto 

GROUP BY  produtos.DescCategoriaProduto

ORDER BY count(DISTINCT transacao_produto.idTransacaoProduto) DESC */




--EM 2024 QUANTAS TRANSACOES DE LOVERS TIVEMOS?

/* SELECT   t1.idTransacao,
         t3.DescCategoriaProduto,
         count(DISTINCT t1.IdTransacao)


FROM transacoes AS t1

LEFT JOIN transacao_produto AS t2
ON t1.IdTransacao = t2.IdTransacao

LEFT JOIN produtos AS t3
ON t2.IdProduto = t3.IdProduto

WHERE t1.DtCriacao >= '2024-01-01'
AND t1.DtCriacao < '2025-01-01'
--AND DescCategoriaProduto = 'lovers'

GROUP BY t3.DescCategoriaProduto

HAVING count(DISTINCT t1.IdTransacao) < 1000

ORDER BY count(DISTINCT t1.idTransacao) DESC */



--QUAL MES TIVERMOS MAIS LISTA DE PRESENÇA ASSINADA?

--DATA DA TRANSAÇAO
/* SELECT 
       substr(t1.DtCriacao, 1,7) AS MesAno,
       count(DISTINCT t1.IdTransacao)
FROM transacoes AS t1

--DESCOBRIR IDPRODUTO
LEFT JOIN transacao_produto AS t2
ON t1.IdTransacao = t2.IdTransacao

--DESCOBRIR NOMEPRODUTO/DESCRICAOPRODUTO

LEFT JOIN produtos AS t3
ON t2.IdProduto = t3.IdProduto

WHERE DescNomeProduto = 'Lista de presença'

GROUP BY substr(t1.DtCriacao, 1,7) 

ORDER BY count(DISTINCT t1.IdTransacao) DESC */



--QUAIS CLIENTES MAIS PERDERAM PONTOS POR LOVER

/* SELECT  t1.idCliente,
        sum(t1.qtdePontos) 

FROM transacoes AS t1

LEFT JOIN transacao_produto AS t2
ON t1.IdTransacao = t2.IdTransacao

LEFT JOIN produtos AS t3
ON t2.IdProduto = t3.IdProduto
WHERE DescCategoriaProduto = 'lovers'
GROUP BY t1.idCliente

ORDER BY sum(t1.qtdePontos) ASC */


--QUAIS CLIENTES ASSINARAM LISTA DE PRESENÇA 2025-08-25?
--QUANTOS CLIENTES ASSINARAM A LISTA DE PRESENÇA

/* SELECT  t1.idCliente,
        t3.DescNomeProduto,
        count(DISTINCT t1.idCliente) AS QTDECLIENTES
        
FROM transacoes AS t1

LEFT JOIN transacao_produto AS t2
ON t1.IdTransacao = t2.IdTransacao 

LEFT JOIN produtos AS t3
ON t2.IdProduto = t3.IdProduto


WHERE t1.DtCriacao >= '2025-08-25'
AND t1.DtCriacao < '2025-08-26'
AND t3.DescNomeProduto = 'Lista de presença' */

--CLIENTES MAIS ANTIGOS, TEM MAIS FREQUENCIAS TRANSACOES?

SELECT t1.IdCliente,
       julianday('now') - julianday(substr(t1.DtCriacao, 1, 19)) AS idadeBase,
       count(t2.IdTransacao),
       

FROM clientes AS t1

LEFT JOIN transacoes AS t2
ON t1.IdCliente = t2.IdCliente

GROUP BY  t1.IdCliente, idadeBase


























