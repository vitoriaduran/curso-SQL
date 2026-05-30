---Windows function---------


--QUAL O DIA COM O MAIOR ENGAJAMENTO DE CADA ALUNO QUE INICIOU O CURSO DIA 1

/* WITH tb_primeiro_dia AS(
    SELECT DISTINCT idCliente
    FROM transacoes
    WHERE substr(DtCriacao, 1, 10) = '2025-08-25'
),

tb_dia_cliente AS (
        SELECT t1.idCliente,
               substr(t2.DtCriacao, 1, 10) AS dtDia,
               count(*) AS qtnTransacao
        FROM tb_primeiro_dia AS t1
        LEFT RIGHT transacoes AS t2
        ON t1.idCliente = t2.idCliente

        WHERE t2.DtCriacao >= '2025-08-25'
        AND t2.DtCriacao < '2025-08-30'

        GROUP BY t1.idCliente, substr(t2.DtCriacao, 1, 10) 

        ORDER BY t1.idCliente, dtDia
)

tb_rn AS (
    SELECT *,
            row_number() OVER (PARTITION BY idCliente ORDER BY qtnTransacao DESC) AS rn
            --estou pegando todas as linhas e 0
            --particionando elas
            -- e ordenando pela quantidade de interaçoes
    FROM tb_dia_cliente

)

SELECT * FROM tb_rn
WHERE rn = 1 */





--QUAL A QUANTIDADE ACUMULADA DE TRANSACOES POR DIA?

/* WITH tb_sumario_dias AS (
SELECT substr(DtCriacao, 1, 10) AS dtDia,
        count(DISTINCT IdTransacao) AS qtnTransacao
FROM transacoes
WHERE DtCriacao >= '2025-08-25'
AND DtCriacao < '2025-08-30'

GROUP BY dtDia

)

SELECT *,
        sum(qtnTransacao) OVER (ORDER BY dtDia) AS qtnTransacaoAcum
        --somando a quantidade de transacao em cima da tabela inteira
FROM tb_sumario_dias
 */



--QUAL A QUANTIDADE ACUMULADA DE TRANSAÇAO POR CLIENTE

/* WITH sumario_clientes AS (
    SELECT idCliente,
           substr(DtCriacao, 1, 10) AS dtDia,
           count(DISTINCT IdTransacao) AS qtnTransacao
    FROM transacoes
    WHERE DtCriacao >= '2025-08-25'
    AND DtCriacao < '2025-08-30'

    GROUP BY idCliente, dtDia

),

tb_lag AS (
SELECT *,
    sum(qtnTransacao) OVER (PARTITION BY idCliente ORDER BY dtDia) AS acum,
    lag(qtnTransacao) OVER (PARTITION BY idCliente ORDER BY dtDia) AS lag 
    --acessa uma valor da linha anterior
    --muito útil para comparar valores entre linhas consecutivas, como calcular diferenças, variações ou identificar mudanças.

FROM sumario_clientes
)

SELECT *,
       1.* qtnTransacao / lag AS MedirTendencia
FROM tb_lag */





--DE QUANTO EM QUANTO TEMPO A PESSOA ASSISTE O CURSO?


WITH tb_cliente_dia AS (
SELECT DISTINCT idCliente,
                substr(DtCriacao,1, 10) AS dtDia
FROM transacoes
WHERE substr(DtCriacao, 1, 4) = '2025'

ORDER BY idCliente, dtDia
),

lag AS (
SELECT *,
        lag(dtDia) OVER (PARTITION BY idCliente ORDER BY dtDia) AS lagDay
FROM tb_cliente_dia
),

tb_diff_dia AS (
    SELECT *,
        julianday(dtDia) - julianday(lagDay) AS difData 

    FROM lag
),

avg_cliente AS (
    SELECT idCliente,
        avg(difData) AS qtDiaSemCurso
    FROM tb_diff_dia
    GROUP BY idCliente
) 

SELECT avg(qtDiaSemCurso) FROM avg_cliente



