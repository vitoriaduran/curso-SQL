--CONTAR A QTNTRANSACOES DESSES DIAS
WITH tb_transacao AS (
    SELECT idCliente,
        IdTransacao,
        qtdePontos,
        datetime(substr(dtCriacao, 1, 19)) AS dtCriacao,
        julianday('now') - julianday(substr(dtCriacao, 1, 10)) AS diffDia,
        CAST(strftime('%H', substr(DtCriacao, 1, 19)) AS INTEGER) AS Hora
    FROM transacoes
),

tb_cliente AS (
    SELECT idCliente,
           datetime(substr(dtCriacao, 1, 19)) AS dtCriacao,
            julianday('now') - julianday(substr(dtCriacao, 1, 10)) AS idadeBase

    FROM clientes
),

tb_sumario_transacoes AS (
    SELECT idCliente,
        count(DISTINCT IdTransacao) AS qtnTransacaoVida,
        count(CASE WHEN diffDia <= 56 THEN IdTransacao END) AS qtnTransacao56,
        count(CASE WHEN diffDia <= 7 THEN IdTransacao  END) AS qtnTransacao7,
        count(CASE WHEN diffDia <= 28 THEN IdTransacao END) AS qtnTransacao28,
        count(CASE WHEN diffDia <= 14 THEN IdTransacao END) AS qtnTransacao14,

        min(diffDia) AS DiasUltimaInteracao, --Dia da ultima interaçao
        sum(qtdePontos) AS SaldoPontos, --Saldo de pontos dos clientes
        
        --qtn de pontos positivos
        sum(CASE WHEN qtdePontos > 0 THEN qtdePontos ELSE 0 END) AS qtdePontosPos,
        sum(CASE WHEN qtdePontos > 0 AND qtdePontos <=56 THEN qtdePontos END) AS qtdePontosPos56,
        sum(CASE WHEN qtdePontos > 0 AND qtdePontos <=28 THEN qtdePontos END) AS qtdePontosPos28,
        sum(CASE WHEN qtdePontos > 0 AND qtdePontos <=14 THEN qtdePontos END) AS qtdePontosPos14,
        sum(CASE WHEN qtdePontos > 0 AND qtdePontos <= 7 THEN qtdePontos END) AS qtdePontosPos7,

        --qtn de pontos negativos
        sum(CASE WHEN qtdePontos < 0 THEN qtdePontos ELSE 0 END) AS qtdePontosNeg,
        sum(CASE WHEN qtdePontos < 0 AND qtdePontos <=56 THEN qtdePontos END) AS qtdePontosNeg56,
        sum(CASE WHEN qtdePontos < 0 AND qtdePontos <=28 THEN qtdePontos END) AS qtdePontosNeg28,
        sum(CASE WHEN qtdePontos < 0 AND qtdePontos <=14 THEN qtdePontos END) AS qtdePontosNeg14,
        sum(CASE WHEN qtdePontos < 0 AND qtdePontos <= 7 THEN qtdePontos END) AS qtdePontosNeg7


    FROM tb_transacao
    GROUP BY idCliente    

),

tb_transacao_produto AS( 
    SELECT  t1.*, --cruzando as tabelas pra descobrir o produto mais usado em casa dia
            t3.DescCategoriaProduto,
            t3.DescNomeProduto
    FROM tb_transacao AS t1
    LEFT JOIN transacao_produto AS t2
    ON t1.IdTransacao = t2.IdTransacao

    LEFT JOIN produtos AS t3
    ON t2.IdProduto = t3.IdProduto 

),

tb_produto_dia AS (
        SELECT idCliente, --quantidade de produto em cada dia
               DescNomeProduto,
               count(*) AS qtVida,
               count(CASE WHEN diffDia <= 56 THEN IdTransacao END) AS qtde56,
               count(CASE WHEN diffDia <= 28 THEN IdTransacao END) AS qtde28,
               count(CASE WHEN diffDia <= 14 THEN IdTransacao END) AS qtde14,
               count(CASE WHEN diffDia <=  7 THEN IdTransacao END) AS qtde7
        FROM tb_transacao_produto

        GROUP BY idCliente, DescNomeProduto
),

tb_maior_produto AS (
    SELECT *,
        row_number() OVER (PARTITION BY idCliente ORDER BY qtVida DESC) AS rnVida,
        row_number() OVER (PARTITION BY idCliente ORDER BY qtde56 DESC) AS rn56,
        row_number() OVER (PARTITION BY idCliente ORDER BY qtde28 DESC) AS rn28,
        row_number() OVER (PARTITION BY idCliente ORDER BY qtde14 DESC) AS rn14,
        row_number() OVER (PARTITION BY idCliente ORDER BY qtde7 DESC) AS rn7

    FROM tb_produto_dia
),

tb_dia_engajado_28 AS (

    SELECT idCliente,
           strftime('%w', DtCriacao) AS dtDia, 
           count(DISTINCT IdTransacao) AS qtnTransacao
    FROM tb_transacao

    WHERE diffDia <= 28 

    GROUP BY idCliente, dtDia

),

tb_rn_dia AS (
    SELECT *,
        ROW_NUMBER() OVER (PARTITION BY idCliente ORDER BY qtnTransacao DESC) AS rnDia 

    FROM tb_dia_engajado_28
),



tb_periodo_cliente AS (
    SELECT idCliente,
            DtCriacao,
            IdTransacao,

            CASE 
                WHEN Hora BETWEEN 7 AND 12 THEN 'manha'
                WHEN Hora BETWEEN 13 AND 18 THEN 'tarde'
                WHEN Hora BETWEEN 19 AND 23 THEN 'Noite'
                ELSE 'Sem informaçao'
                END AS periodo,
                count(*) AS qtnTransacao

    FROM tb_transacao

    WHERE diffDia <= 28

    GROUP BY 1, 2

),

tb_rn_periodo AS (
        SELECT *,
                ROW_NUMBER() OVER (PARTITION BY idCliente ORDER BY qtnTransacao DESC) AS rn_periodo
        FROM tb_periodo_cliente

),

tb_join AS(
    SELECT t1.*,
           t2.idadeBase,
           t3.DescNomeProduto AS produtoVida,
           t4.DescNomeProduto AS produto56,
           t5.DescNomeProduto AS produto28,
           t6.DescNomeProduto AS produto14,
           t7.DescNomeProduto AS produto7,
           t8.dtDia AS engaj_28,
           t9.periodo
    FROM tb_sumario_transacoes AS t1
    LEFT JOIN tb_cliente AS t2
    ON t1.idCliente = t2.idCliente

    --UMA LINHA PRA CADA RN(ROW_NUMBER)DO CLIENTE DOS PRODUTO QUE ELE COMPROU NOS ULTIMOS DIAS

    LEFT JOIN tb_maior_produto AS t3
    ON t1.idCliente = t3.idCliente
    AND t3.rnVida = 1

    LEFT JOIN  tb_maior_produto AS t4
    ON t1.idCliente = t4.idCliente
    AND t4.rn56= 1

    LEFT JOIN tb_maior_produto AS t5
    ON t1.idCliente = t5.idCliente
    AND t5.rn28 = 1

    LEFT JOIN tb_maior_produto AS t6
    ON t1.idCliente = t6.idCliente
    AND t6.rn14= 1

    LEFT JOIN tb_maior_produto AS t7
    ON t1.idCliente = t7.idCliente
    AND t7.rn7= 1

    LEFT JOIN tb_rn_dia AS t8
    ON t1.idCliente = t8.idCliente
    AND t8.rnDia = 1
    
    LEFT JOIN  tb_rn_periodo AS t9
    ON t1.idCliente = t9.idCliente
    AND t9.rn_periodo = 1
)

SELECT *,
        1. * qtnTransacao28 / qtnTransacaoVida AS engj28Vida
FROM tb_join
