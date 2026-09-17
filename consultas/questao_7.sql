--Subquery correlacionada com EXISTS
--Liste os vendedores que já realizaram pelo menos uma venda no mês 8.
--O resultado deve apresentar:
--    • ID do vendedor
--    • Nome do vendedor
--Utilize EXISTS em uma subquery correlacionada.

SELECT v.id, v.nome FROM vendedor v
WHERE EXISTS(
    SELECT * FROM venda ve
    WHERE ve.vendedor_id = v.id AND ve.data_venda BETWEEN '2026-08-01' AND '2026-08-31')


