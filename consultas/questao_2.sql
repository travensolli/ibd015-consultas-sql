//Liste todas as vendas realizadas entre 20/08 até 31/08 mostrando:
//    • ID da venda
//    • Data da venda
//    • Nome do vendedor
//    • Nome do cliente
//Os dados devem ser obtidos utilizando as tabelas venda, vendedor e cliente.

SELECT v.id as id_venda,data_venda, vd.nome as nome_vendedor, c.nome as nome_cliente FROM venda as v
INNER JOIN vendedor as vd
ON v.vendedor_id = vd.id
INNER JOIN cliente as c
ON v.cliente_id = c.id
WHERE v.data_venda BETWEEN '2026-08-20' AND '2026-08-31'
ORDER BY vd.nome