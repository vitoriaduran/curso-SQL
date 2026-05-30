--COUNT
--Contar o numero de linhas, pois talvez nao tenha

/* SELECT count(*), count(1) 
FROM clientes */

--///////////////////////////////////////////////////////////////////

--DISTINCT

--Retorna apena valores unicos(nao replicados) de uma coluna, eliminando linhas repitidas
/* 
SELECT DISTINCT flTwitch, flEmail
 FROM clientes */



--Contar quantas transacoes aconteceu em julho
-- count(*), count(DISTINCT IdTransacao): Vao ser a mesma coisa, pois idtransacao é a chave primaria da tabela, e cada transacao vai ter seu propio id, nao tem como ser repitido
SELECT count(*),
       count(DISTINCT IdTransacao), 
       count(DISTINCT IdCliente) AS QTNICLIENTE --VAI SER DIFERENTE POIS UM CLIENTE PODE FAZER MAIS DE UMA TRANSACAO

 FROM transacoes

WHERE DtCriacao >= '2025-07-01'
AND DtCriacao < '2025-08-01'
