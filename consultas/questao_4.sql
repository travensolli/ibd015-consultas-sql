--Liste todas as categorias que não tem nenhum produto cadastrado.
--O resultado deve apresentar:
--    • Nome da categoria

SELECT c.nome AS nome_categoria FROM produto p
RIGHT JOIN categoria c
ON p.categoria_id = c.id
WHERE p.id IS NULL;