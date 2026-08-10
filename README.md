Suprema Bank — SQL

Projeto que estou usando para praticar SQL.

Montei um banco fictício de um banco chamado **Suprema Bank** e estou usando os dados para treinar algumas consultas e problemas que podem aparecer no dia a dia de análise de dados.

Tabelas

* clientes
* contas
* agencias
* transacoes

Exercícios

1. Clientes com saldo total maior que 100.000
2. Saldo total por agência e média entre as agências
3. Clientes que possuem mais de uma conta
4. Cliente com maior saldo total
5. Contas de pagamento sem transações
6. Saldo do cliente por agência
7. Ranking dos clientes por saldo usando `()

O que pratiquei

Nesse projeto estou praticando principalmente:

* CTE
* JOIN
* LEFT JOIN
* GROUP BY
* SUM, AVG, COUNT e MAX
* Window Functions
* RANK()

Algumas consultas foram feitas de mais de uma forma para eu entender melhor como chegar no mesmo resultado.

Como usar

sql
USE suprema_bank;


Depois é só executar as consultas do arquivo queries.sql.

 passos

Ainda vou continuar adicionando exercícios e melhorar algumas consultas.

Quero também testar índices e comparar o desempenho das queries.
