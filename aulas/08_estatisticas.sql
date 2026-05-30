-----------SOMA----------------

--SOMA DE QUANTOS PONTOS CONSEGUI EM JULHO

/* SELECT sum(qtdePontos) 
from transacoes

WHERE DtCriacao >= '2025-07-01'
AND DtCriacao < '2025-08-01'
AND QtdePontos > 0 */

--SE QUISER SEPARAR EM NOVAS COLUNAS POS E NEG

/* SELECT IdTransacao, QtdePontos,
        CASE
            WHEN QtdePontos > 0 THEN QtdePontos
        END AS QtdePontosPos,

        CASE 
            WHEN QtdePontos < 0 THEN QtdePontos
        END AS QtdePontosNeg

FROM transacoes

WHERE DtCriacao >= '2025-07-01'
AND DtCriacao < '2025-08-01'

ORDER BY QtdePontos */

--A SOMA e QUANTIDADE DOS POS E NEG

/* SELECT sum(QtdePontos),
        sum(CASE
            WHEN QtdePontos > 0 THEN QtdePontos
            END) AS QtdePontosPos,

        sum(CASE 
            WHEN QtdePontos < 0 THEN QtdePontos
            END) AS QtdePontosNeg,

        count(CASE
        WHEN QtdePontos < 0 THEN QtdePontos
        END) AS QtdeTransacoesNeg

FROM transacoes

WHERE DtCriacao >= '2025-07-01'
AND DtCriacao < '2025-08-01'

ORDER BY QtdePontos */


----------------MEDIA---------------------

SELECT avg(qtdePontos),
       round(avg(qtdePontos), 2) AS MEDIA_AREDONDADA

 FROM clientes

