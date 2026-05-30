--Lista de transacao com  produto 'resgatar ponei'


/* SELECT * 
FROM transacao_produto AS t1

WHERE t1.IdProduto =  (
    SELECT IdProduto 
    FROM produtos
    WHERE DescNomeProduto = 'Resgatar Ponei'
    
) */



--DOS CLIENTES QUE COMEÇARAM SQL NO PRIMEIRO DIA,
--QUANTOS CHEGARAM NO 5 DIA


SELECT count(DISTINCT idCliente)
FROM transacoes AS t1 -- estou selecionando as transacoes

WHERE t1.idCliente IN ( 
    SELECT DISTINCT idCliente
    FROM transacoes
    WHERE substr(DtCriacao, 1, 10) = '2025-08-25'
) -- COM O FILTRO QUE apenas dos clientes que estao na lista de transacao desse dia

-- transacao que aconteceram do dia 29 que sao dos clientes que tiveram ao menos uma trasancap no dia 25

AND substr(t1.DtCriacao, 1, 10) = '2025-08-29'