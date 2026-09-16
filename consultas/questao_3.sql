//Liste todos os vendedores, mostrando também quantas vendas foram feitas por esse vendedor.
//Os vendedores que nunca realizaram nenhuma venda também devem aparecer no resultado.
//Obs.: Existem vendedores que não venderam nada.
//O resultado deve apresentar:
//    • Nome do vendedor
//    • Quantidade de vendas

SELECT v.nome, COUNT(ve.id) AS quantidade_vendas FROM vendedor v
LEFT JOIN venda ve
ON v.id = ve.vendedor_id
GROUP BY v.nome
ORDER BY quantidade_vendas DESC;