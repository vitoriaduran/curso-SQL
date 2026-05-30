/* intervalos
de 0 a 500 -> ponei
de 501 a 1000 -> ponei premiun
de 1001 a 5000 -> mago aprendiz
de 5001 a 10000 ->mago mestre
+10001 -> mago supremo */

--Case (caso), WHEN(Quando), THEN(Entao)
--UM CASE GERA UMA COLUNA
SELECT idCliente,
       qtdePontos,
       CASE
            WHEN QtdePontos <= 500 THEN 'ponei' 
            WHEN qtdePontos > 500 AND QtdePontos <= 1000 THEN 'Ponei premiun'
            WHEN QtdePontos <= 5000 THEN 'mago aprendiz'
            WHEN QtdePontos <= 10000 THEN 'mago mestre'  
            ELSE 'Mago supreme'
       END AS NOME_GRUPO,

       CASE
            WHEN QtdePontos <= 1000 THEN 1
            ELSE 0
       END AS flponei,

       CASE 
            WHEN qtdePontos > 1000 THEN 1
            ELSE 0
        END AS flmago


FROM clientes

WHERE flmago = 1

ORDER BY qtdePontos DESC