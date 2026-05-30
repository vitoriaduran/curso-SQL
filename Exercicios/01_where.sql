-- selecione todos os clientes com email cadastrados

/* SELECT * FROM clientes
WHERE flEmail = 1 */

-- selecione todas as transacoes de 50 pontos

/* SELECT * FROM transacoes
WHERE qtdePontos = 50 */

--selecione todos os clientes com mais de 500 pontos

/* SELECT * FROM clientes
WHERE QtdePontos > 500 */

--selecione produtos que tem 'churn' no nome


/* SELECT * FROM produtos
WHERE DescNomeProduto LIKE 'churn%'  */--se quise que tal palavra terminasse com pp,seria: %pp

--MELHOR FORMA/ MENOS CUSTOSA

SELECT * FROM produtos
WHERE DescCategoriaProduto = 'churn_model'
