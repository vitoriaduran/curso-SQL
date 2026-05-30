---CTE(expressao de tabela comum)
--melhor e mais usada que subquery


--DOS CLIENTES QUE COMEÇARAM SQL NO PRIMEIRO DIA,
--QUANTOS CHEGARAM NO 5 DIA


--filtrou primeiro dia
/* WITH tb_cliente_primeiro_dia AS (
SELECT DISTINCT idCliente 
FROM transacoes
WHERE substr(DtCriacao, 1, 10) = '2025-08-25'
),


tb_cliente_ultimo_dia AS(
SELECT DISTINCT idCliente --FILTROU ULTIMO DIA
FROM transacoes
WHERE substr(DtCriacao, 1, 10) = '2025-08-29'
) 

SELECT * FROM tb_cliente_primeiro_dia AS t1  --QUERO FILTRAR OS CLIENTES DO PRIMEIRO DIA
LEFT JOIN tb_cliente_ultimo_dia AS t2 -- E DEPOOIS BUSCAR EM T2 OS CLIENTES DO ULTIMO DIA
ON t1.idCliente = t2.idCliente */

--CRUZOU AS DUAS TABELAS PRA DESCOBRIR A QTN


--QUAL A PROPORCAO?

/* WITH tb_cliente_primeiro_dia AS (
SELECT DISTINCT IdCliente
FROM transacoes
WHERE substr(DtCriacao, 1, 10) = '2025-08-25'
),

tb_cliente_ultimo_dia AS (
SELECT DISTINCT IdCliente --FILTROU ULTIMO DIA
FROM transacoes
WHERE substr(DtCriacao, 1, 10) = '2025-08-29'
),

tb_join AS (
SELECT t1.IdCliente AS primeiroCliente,
       t2.IdCliente AS ultimoCliente

FROM tb_cliente_primeiro_dia AS t1
LEFT JOIN tb_cliente_ultimo_dia AS t2
ON t1.idCliente = t2.idCliente

)

SELECT count(primeiroCliente),
       count(ultimoCliente),
       1. * count(ultimoCliente) / count(primeiroCliente) 

FROM tb_join

--POR ULTIMO AGRUPEI */





--11. QUEM INICIOU O CURSO NO PRIMEIRO DIA,
--EM MEDIA ASSISTIU QUANTAS DATAS?

WITH tb_primeiro_dia AS (
        SELECT * 
        FROM transacoes
        WHERE substr(DtCriacao, 1, 10) = '2025-08-25' 
),

tb_dias_cursos AS (
    SELECT DISTINCT
        IdCliente,
        substr(DtCriacao, 1, 10) AS presenteDia
    from transacoes
    WHERE DtCriacao >= '2025-08-25'
    AND DtCriacao < '2025-08-30'

    ORDER BY IdCliente, presenteDia
),

tb_cliente_dias AS (
  SELECT t1.idCliente, --contando quantas vezes quem participou do primeiro dia, voltou
        count(DISTINCT t2.presenteDia) AS qtnDia 
        
    FROM tb_primeiro_dia AS t1
    LEFT JOIN tb_dias_cursos AS t2
    ON t1.idCliente = t2.idCliente

    GROUP BY t1.idCliente
)

SELECT  avg(qtnDia) FROM tb_cliente_dias




