SELECT v.nome as nome_vendedor, v.email, s.nome as nome_setor FROM vendedor as v
INNER JOIN setor as s
ON v.setor_id = s.id