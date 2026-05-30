-- LISTA DE TRANSAÇOES COM APENAS UM PONTO

/* SELECT * FROM transacoes
WHERE QtdePontos = 1 */

--LISTA DE PEDIDOS REALIZADO NO FIM DE SEMANA

/* SELECT *,

     strftime('%w', datetime(substr(DtCriacao, 1, 19))) AS Diasemana

FROM transacoes

WHERE Diasemana IN('6', '0') */

--LISTA DE CLIENTES COM 0 PONTOS

/* SELECT * FROM clientes

WHERE QtdePontos = 0 */

--LISTA DE CLIENTES COM 100 A 200 PONTOS 

/* SELECT idCliente, qtdePontos FROM clientes

WHERE qtdePontos >= 100 and qtdePontos <=200 */


--LISTA DE PRODUTOS QUE COMECAM COM "VENDA DE"

/* SELECT * FROM produtos

WHERE DescNomeProduto LIKE 'Venda de%' */


--LISTA DE PRODUTOS QUE TERMINAM COM "lover"
/* 
SELECT * FROM produtos

WHERE DescNomeProduto LIKE '%Lover' */

--PRODUTOS QUE SAO "CHAPÉU"

/* SELECT * FROM produtos

WHERE DescNomeProduto LIKE '%chapéu%' */



--LISTA DE TRANSAÇOES COM O PRODUTO "RESGATAR PONEI"

SELECT * FROM transacao_produto

where IdProduto = 15




      