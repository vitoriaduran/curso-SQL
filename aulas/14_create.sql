--CREATE é um comando DDL usado para criar estruturas no banco de dados,
--COMO:tabelas, views, índices, schemas, banco de dados


--QUAL A QUANTIDADE ACUMULADA DE TRANSAÇAO POR CLIENTE

/* DROP TABLE IF EXISTS relatorio_diario;
CREATE TABLE IF NOT EXISTS relatorio_diario AS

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

SELECT * FROM tb_lag
;

SELECT * FROM relatorio_diario
 */



CREATE TABLE IF NOT EXISTS clientes_28 (
        idCliente varchar(250) PRIMARY KEY,
        Qtdetransacoes INTEGER
); --CRIA A TABELA

DELETE FROM clientes_28; --DELETA(LIMPA) OS DADOS DA TABELA

INSERT INTO clientes_28 --INSERE OS DADOS NA TABELA

SELECT idCliente,
       count(DISTINCT IdTransacao) AS Qtdetransacoes

FROM transacoes

WHERE julianday('now') - julianday(substr(DtCriacao,1, 10)) <= 28

GROUP BY idCliente
;
--CONSULTO A TABELA
SELECT * FROM clientes_28;
