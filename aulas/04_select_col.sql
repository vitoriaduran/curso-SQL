-- ADCIONANDO NOVAS COLUNAS

--adcionando 10 pontos
-- para apelidar a coluna usa AS depois da coluna criada

/* SELECT idCliente, qtdePontos,
                  Qtdepontos + 10 AS qtdePOntosPlus10
  FROM clientes */

/* /////////////////////////////////////////////////////////////////// */

--CRIANDO FUNCOES

-- substr(DtCriacao, 1, 10) vai pegar uma parte da string
                  

SELECT idCliente,/*  qtdePontos,
                  Qtdepontos + 10 AS qtdePOntosPlus10 */
                  DtCriacao,
                  substr(DtCriacao, 1, 10) AS DtSubString,
                  datetime(substr(DtCriacao, 1, 19)) AS DtCriacaoNova,
                  strftime('%w', datetime(substr(DtCriacao, 1, 19))) AS DiaSemana
FROM clientes