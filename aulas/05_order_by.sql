--ORDEM DAS LINHAS

--Vai ordernar por ordem crescente 
/* SELECT * FROM clientes
ORDER BY qtdePontos  */ 

-- Se quiser de ordem decrescente

/* SELECT * FROM clientes
ORDER BY qtdePontos DESC
LIMIT 10 */

--Ordenando os clientes do mais antigo ao mais novo e caso de empate vai pegar quem tem mais pontos

/* SELECT * FROM clientes
ORDER BY DtCriacao, qtdePontos DESC */

-- Adcionando WHERE

SELECT * FROM clientes
WHERE flTwitch = 1
ORDER BY DtCriacao, qtdePontos DESC;