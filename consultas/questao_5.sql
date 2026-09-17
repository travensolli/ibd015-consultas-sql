--Subquery não correlacionada
--Liste todos os produtos cujo preço seja maior que o preço médio de todos os produtos cadastrados.
--O resultado deve apresentar:
--    • Nome do produto
--    • Preço
SELECT p.nome,p.preco FROM produto p
WHERE p.preco >
(SELECT  avg(p.preco) AS preco_medio FROM produto p)