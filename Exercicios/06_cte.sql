--COMO FOI A CURVA DE CHURN (CANCELAMENTO DO CURSO)

/* WITH tb_primeiro_dia AS (
    SELECT DISTINCT IdCliente
    FROM transacoes
    WHERE substr(DtCriacao, 1, 10) = '2025-08-25'
),

SELECT 
       substr(t2.DtCriacao, 1, 10) AS dtDia,
       count(DISTINCT t1.idCliente) AS qtnClientes,
       1.* count(DISTINCT t1.idCliente) / (SELECT count(*) FROM tb_primeiro_dia) AS pctRetencao,
       1 - 1. * count(DISTINCT t1.idCliente) / (SELECT count(*) FROM tb_primeiro_dia) AS pctRetencao

FROM tb_primeiro_dia AS t1
LEFT JOIN transacoes AS t2
ON t1.idCliente = t2.idCliente

WHERE t2.DtCriacao >= '2025-08-25'
AND t2.DtCriacao < '2025-08-30'

GROUP BY dtDia */




--DENTRE OS CLIENTES DE JANEIRO QUANTOS ASSISTIRAM O CURSO DE SQL?

/* WITH tb_janeiro AS(
    SELECT DISTINCT idCliente,
            DtCriacao
    FROM transacoes
    WHERE DtCriacao >= '2025-01-01'
    AND DtCriacao < '2025-02-01'
)

SELECT  substr(t2.DtCriacao, 1, 10) AS dtDia,
        count(DISTINCT t1.idCliente)
 FROM tb_janeiro AS t1
LEFT JOIN transacoes AS t2
ON t1.idCliente = t2.idCliente

AND t2.DtCriacao >= '2025-08-25'
AND t2.DtCriacao < '2025-08-30' */




--OUTRA FORMA MAIS CLARA

WITH tb_janeiro AS(
    SELECT DISTINCT idCliente,
            DtCriacao
    FROM transacoes
    WHERE DtCriacao >= '2025-01-01'
    AND DtCriacao < '2025-02-01'
),

tb_clientes_curso AS(
    SELECT DISTINCT idCliente
    FROM transacoes
    WHERE DtCriacao >= '2025-08-25'
    AND DtCriacao < '2025-08-30'
)

SELECT count(t1.idCliente) AS clienteJaneiro,
        count(t2.idCliente) AS clienteSql

FROM tb_janeiro AS t1
LEFT JOIN tb_clientes_curso AS t2
ON t1.idCliente = t2.idCliente
