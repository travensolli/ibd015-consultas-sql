--Liste os vendedores que possuem pelo menos uma venda cujo valor total 
--seja maior que o dobro da média do valor de todas as vendas e a 
--data da venda sejam maior ou igual ao dia 15/08.
--Considere que o valor de uma venda é calculado pela soma:
--2 × (quantidade × preco_unitario)
--O resultado deve apresentar:
--    • Nome do vendedor
--    • ID da venda
--    • Data da venda
--    • Valor total da venda

 -- dobro da média
SELECT 2 * avg(
        iv.quantidade * iv.preco_unitario
    )
FROM item_venda iv;

-- valor total das vendas
SELECT iv.venda_id, SUM(
        iv.quantidade * iv.preco_unitario
    ) AS valor_total
FROM item_venda iv
GROUP BY
    iv.venda_id;

SELECT v.nome as nome_vendedor, ve.id as venda_id, ve.data_venda, ivv.valor_total
FROM venda ve
    LEFT JOIN vendedor v ON ve.vendedor_id = v.id
    LEFT JOIN (
        SELECT iv.venda_id, SUM(
                iv.quantidade * iv.preco_unitario
            ) AS valor_total
        FROM item_venda iv
        GROUP BY
            iv.venda_id
    ) ivv ON ve.id = ivv.venda_id
WHERE
    ve.data_venda >= '2026-08-15'
    AND ivv.valor_total > (
        SELECT 2 * avg(
                iv.quantidade * iv.preco_unitario
            )
        FROM item_venda iv
    );
