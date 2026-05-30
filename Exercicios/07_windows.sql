--QUANTIDADE DE TRANSAÇOES ACUMULADAS AO LONGO DO TEMPO

/* WITH tb_diario AS (
    SELECT idCliente,
        substr(DtCriacao, 1, 10) dtDia,
        count(DISTINCT IdTransacao) as qtnTransacao
    FROM transacoes

    GROUP BY dtDia
    ORDER BY dtDia
),

tb_acumulada AS (
        SELECT *,
        sum(qtnTransacao) OVER (PARTITION BY idCliente ORDER BY dtDia) AS acumTr
        FROM tb_diario
)

SELECT *
FROM tb_acumulada
WHERE acumTr > 10000

ORDER BY acumTr
 */




--QUANTIDADE DE USUARIOS CADASTRADOS (ABSOLUTO E ACUMULADO) AO LONGO DO TEMPO?

/* WITH tb_cliente AS (
    SELECT substr(DtCriacao, 1, 10) AS dtDia,
        count(DISTINCT IdCliente)  as qtnCliente
    FROM clientes

    GROUP BY dtDia
)

SELECT *,
        sum(qtnCliente) OVER (ORDER BY dtDia) AS acumCliente
FROM tb_cliente */



--QUAL O DIA DA SEMANA MAIS ATIVO DE CADA USUARIO?


WITH tb_dia_semana AS (
        SELECT idCliente,
            count(DISTINCT IdTransacao) AS qtnTransacao,
            strftime('%w', substr(DtCriacao, 1, 10)) AS DiaSemana


        FROM transacoes

        GROUP BY idCliente, DiaSemana
),

pos_dia_fav AS (
SELECT *,
        ROW_NUMBER() OVER (PARTITION BY IdCliente ORDER BY qtnTransacao DESC) AS PosDiaFav

FROM tb_dia_semana
)

SELECT * FROM pos_dia_fav
WHERE PosDiaFav = 1


