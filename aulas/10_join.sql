--TRAZER PRA TABELA TRANSAÇAO_PRODUTO O NOME DO PRODUTO

--SELECIONE TODAS AS COLUNAS DA TABELA transacao_produto, 
--BUSCANDO TAMBEM NA TABELA produto
--AONDE VAI DA METCH IDPRODUTO DA TABELA transacaoproduto 
--E VAI DAR METCH IDPRODUTO DA TABELA PRODUTO

/* SELECT * FROM transacao_produto
LEFT JOIN produtos
ON transacao_produto.IdProduto = produtos.IdProduto */


--COMO PEGAR SO O NOME DO PRODUTO

/* SELECT transacao_produto.*,
       produtos.DescNomeProduto
FROM transacao_produto
LEFT JOIN produtos 
ON transacao_produto.IdProduto = produtos.IdProduto */



