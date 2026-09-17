--Subquery não correlacionada
--Liste os vendedores cujo salário seja maior que a média salarial de todos os vendedores.
--O resultado deve apresentar:
--    • Nome do vendedor
--    • Salário
--Ordene o resultado pelo salário, do maior para o menor.

SELECT v.nome, v.salario FROM vendedor v
WHERE v.salario >
(SELECT avg(v.salario) AS salario_medio FROM vendedor v)
ORDER BY v.salario DESC;