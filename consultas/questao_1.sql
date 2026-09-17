--Liste o nome do vendedor, o e-mail e o nome do setor ao qual ele pertence.
--O resultado deve apresentar:
--    • Nome do vendedor
--    • E-mail
--    • Setor
SELECT v.nome as nome_vendedor, v.email, s.nome as nome_setor FROM vendedor as v
INNER JOIN setor as s
ON v.setor_id = s.id