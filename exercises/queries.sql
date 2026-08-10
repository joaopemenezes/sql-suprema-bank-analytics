use suprema_bank

-- 	Clientes com saldo maior que 100000
with total_saldo as(
select c.id_cliente,
sum(ct.saldo_inicial) as saldo
from clientes c 
join contas ct on c.id_cliente = ct.id_cliente
group by c.id_cliente), 

saldo_maior as (
select * from total_saldo
where saldo > 100000);
select * from saldo_maior;

-- Saldo total de cada conta 
with saldo_agencia as(
select ag.id_agencia,
		ag.codigo_agencia,
        ag.nome,
        sum(ct.saldo_inicial) as soma_saldo_agencia
        from agencias ag  inner join contas ct on ag.id_agencia = ct.id_agencia
        group by ag.id_agencia,
		ag.codigo_agencia,
        ag.nome
        
        ),
media_agencias as(
select avg(soma_saldo_agencia) from saldo_agencia)
select * from media_agencias;

-- Clientes com mais de uma conta

with clientes_contas as (
select  c.id_cliente, c.nome ,count(*) as quantidade_contas
from clientes c join contas ct on c.id_cliente = ct.id_cliente
group by c.id_cliente, c.nome),

clientes_mais_uma_conta as(
select * from clientes_contas
where quantidade_contas > 1)
select * from clientes_mais_uma_conta;


-- Cliente maior saldo
with Saldo_Maior as(
select c.id_cliente, c.nome, sum(ct.saldo_inicial) as Soma_Saldo from clientes c
join contas ct on c.id_cliente = ct.id_cliente
group by c.id_cliente, c.nome),
Cliente_maior_saldo as(
select id_cliente, nome, Soma_Saldo from Saldo_Maior
where Soma_saldo = (select max(Soma_Saldo) from Saldo_Maior))
select *  from Cliente_maior_saldo;

-- Contas sem transações
with Contas_Pagamento as(
select c.nome,  ct.id_conta, t.id_transacao from contas ct
left join transacoes t on ct.id_conta = t.id_conta
join clientes c on  c.id_cliente = ct.id_cliente
where t.id_transacao  is null and ct.id_tipo_conta = 1 )
select * from Contas_Pagamento;

-- Ranking dos clientes por saldo
With Cliente_por_saldo as (
select c.id_cliente, c.nome,  sum(ct.saldo_inicial) as Soma
from contas ct  join clientes c on ct.id_cliente = c.id_cliente
group by c.id_cliente, c.nome  
),
Ranking_cliente as (
select *, rank() over(order by Soma desc) as Top_Clientes from Cliente_por_saldo
)
select * from Ranking_cliente




  


