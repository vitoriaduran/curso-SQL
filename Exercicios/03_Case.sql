-- Listar todas as transaçoes adcionando uma nova coluna sinalizando, "alto", "medio" e "Baixo" para os valores dos pontos [<10, <500, >=500]

SELECT  IdTransacao, qtdePontos,
        CASE
            WHEN qtdePontos < 10 THEN 'baixo'
            WHEN QtdePontos < 500 THEN 'Medio'
            ELSE 'alto'
        END AS NIVEL

FROM transacoes

ORDER BY qtdePontos DESC