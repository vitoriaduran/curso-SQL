--Trucante nao existe no sql, mas serve pra deletar

--tabela existe mas sem nenhum dado, diferente de DROP
--que deixa de existir
/* DELETE FROM relatorio_diario;
SELECT * FROM relatorio_diario;

--.tables

--sao as colunas da tabela
.schema relatorio_diario  */



---------INSERT----------


--MELHOR FORMA DE ATUALIZAR A TABELA:
--USANDO O DELET E O INSERT

/* DELETE FROM relatorio_diario;

 WITH sumario_clientes AS (
    SELECT 
           substr(DtCriacao, 1, 10) AS dtDia,
           count(DISTINCT IdTransacao) AS qtnTransacao
    FROM transacoes

    GROUP BY dtDia
    ORDER BY dtDia

),

tb_lag AS (
SELECT *,
    sum(qtnTransacao) OVER (ORDER BY dtDia) AS acum


FROM sumario_clientes
)

INSERT INTO relatorio_diario

SELECT * FROM tb_lag
;

SELECT * FROM relatorio_diario

 */


--esta deletando o dia domingo
/* DELETE FROM relatorio_diario
WHERE strftime('%w', substr(dtDia,1, 10)) =  '0';

SELECT * FROM relatorio_diario; */


-------------UPDATE------------------------

--TEM QUE TER WHERE

SELECT * FROM relatorio_diario;

UPDATE relatorio_diario 
SET qtnTransacao = 10000
WHERE dtDia >= '2025-08-25'
;

SELECT * FROM relatorio_diario;