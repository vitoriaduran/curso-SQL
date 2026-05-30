--quantos presentes da exclamaçao presente existe?
--38816

--primeiro descobrir o id em select * from produtos
--R: 11

/* SELECT count(*) FROM transacao_produto
WHERE IdProduto = 11 */

-------------------------GROUP BY(agrupado por)-----------------------------------------

--Pra nao precisar usar o WHERE E TER QUE ACHAR O ID EM PRODUTOS

/* SELECT IdProduto, count(*) FROM transacao_produto
GROUP BY IdProduto */

--QUAL FOI O USUARIO QUE MAIS JUNTOU PONTOS NO MES DE JULHO?

/* SELECT idCliente,
      sum(qtdePontos),
      count(IdTransacao) AS QTDETRANSACAO

FROM transacoes

WHERE DtCriacao >= '2025-07-01'
AND DtCriacao < '2025-08-01'

GROUP BY idCliente
ORDER BY sum(QtdePontos) DESC, */





------------------------HAVING--------------------------------

--WHERE: FILTRA NO MOMENTO QUE VAI PEGAR OS DADOS
--HAVING:DEPOIS QUE AGRUPOU EU ESTOU FILTRANDO

-- aqui esta limitando nas 10 primeiras quantidades de pontos e quem tem mais de 4000pt
SELECT IdCliente, sum(QtdePontos)
FROM transacoes

WHERE DtCriacao >= '2025-07-01'
AND DtCriacao < '2025-08-01'

GROUP BY IdCliente

HAVING sum(qtdePontos) >= 4000

ORDER BY sum(qtdePontos) DESC

LIMIT 10
