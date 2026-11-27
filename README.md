# Lista P1 — Consultas SQL sobre uma base de vendas

Oito consultas em PostgreSQL sobre a base de um sistema de vendas, com setores, vendedores, clientes, categorias, produtos, estoque, vendas, itens de venda e pagamentos. A lista exercita JOINs internos e externos e subconsultas correlacionadas e não correlacionadas. Foi uma atividade individual, apresentada ao professor, que sorteava duas consultas para o aluno explicar.

## O que foi praticado

- `INNER JOIN` entre duas e três tabelas, com alias e filtro por intervalo de datas.
- `LEFT JOIN` com `COUNT` e `GROUP BY`, para que vendedores sem nenhuma venda também apareçam.
- `RIGHT JOIN` com `IS NULL`, para encontrar categorias sem produto cadastrado.
- Subconsultas não correlacionadas com `AVG`, que podem ser executadas sozinhas.
- Subconsulta correlacionada com `EXISTS`, que depende da linha da consulta externa.
- Combinação de `JOIN`, tabela derivada com `SUM` e `GROUP BY` e subconsulta escalar com `AVG`.

## Consultas

| # | Pergunta | Técnica | Linhas |
| --- | --- | --- | --- |
| [1](consultas/questao_1.sql) | Nome e e-mail de cada vendedor com o setor dele | `INNER JOIN` | 30 |
| [2](consultas/questao_2.sql) | Vendas de 20/08 a 31/08 com o vendedor e o cliente | `INNER JOIN` com três tabelas | 18 |
| [3](consultas/questao_3.sql) | Quantidade de vendas de cada vendedor, inclusive de quem não vendeu | `LEFT JOIN`, `COUNT`, `GROUP BY` | 30 |
| [4](consultas/questao_4.sql) | Categorias sem nenhum produto cadastrado | `RIGHT JOIN` | 3 |
| [5](consultas/questao_5.sql) | Produtos com preço acima da média | subconsulta não correlacionada | 18 |
| [6](consultas/questao_6.sql) | Vendedores com salário acima da média, do maior para o menor | subconsulta não correlacionada | 14 |
| [7](consultas/questao_7.sql) | Vendedores com pelo menos uma venda em agosto | `EXISTS` correlacionado | 4 |
| [8](consultas/questao_8.sql) | Vendas a partir de 15/08 com valor acima do dobro da média | `JOIN`, tabela derivada, `AVG` | 15 |

Cada arquivo começa com o enunciado da questão em comentário. A contagem de linhas é a da execução sobre a base em [`database/dados.sql`](database/dados.sql).

## A leitura adotada na questão 8

O enunciado pede as vendas "cujo valor total seja maior que o dobro da média do valor de todas as vendas". A resposta soma os itens de cada venda (quantidade × preço unitário) em uma tabela derivada e compara esse total com o dobro da média dos itens, o que resulta em 15 vendas, uma por linha.

O resultado esperado que acompanhava o enunciado faz a comparação item a item, e não pela venda inteira: lista 11 linhas, e uma mesma venda aparece mais de uma vez quando tem mais de um item acima do limite.

O arquivo também guarda as duas consultas auxiliares usadas para chegar à resposta, o dobro da média e o total de cada venda. Por isso, executado por inteiro, ele devolve três resultados.

## Como executar

Requisitos: Docker (ou um PostgreSQL local com o `psql`).

```bash
# sobe um PostgreSQL temporário com o banco "vendas"
docker run -d --rm --name vendas -e POSTGRES_PASSWORD=postgres -e POSTGRES_DB=vendas postgres:16

# cria as tabelas e carrega os dados
docker exec -i vendas psql -U postgres -d vendas < database/dados.sql

# executa uma consulta
docker exec -i vendas psql -U postgres -d vendas < consultas/questao_1.sql

# encerra e descarta o contêiner
docker stop vendas
```

As consultas também podem ser abertas e executadas em um cliente como pgAdmin ou DBeaver, depois de carregar o `dados.sql` em um banco vazio.

## Estrutura

```
.
├── database/
│   └── dados.sql         criação das tabelas e carga dos dados (fornecido pelo professor)
├── consultas/
│   ├── questao_1.sql
│   ├── ...
│   └── questao_8.sql
└── README.md
```

## Contexto

Lista P1 da disciplina Banco de Dados – Relacional (IBD-015), do 2º semestre do curso de Desenvolvimento de Software Multiplataforma da Fatec Jacareí. O script da base de dados foi fornecido pelo professor da disciplina; as consultas são a resolução da lista.
