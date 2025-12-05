use restaurante;


-- 2
select * from pedidos where id_funcionario = 4 or condicao = 'Pendente' is null;

-- 3
select * from pedidos where condicao = 'Concluido' is null;

-- 4
select * from pedidos where id_pedido in (1, 3, 5, 7, 8);

-- 5
select * from clientes where (nome like 'C%');

-- 6
select * from info_produtos where ingredientes like 'carne%' or ingredientes like 'frango%';

-- 7
select * from produtos where preco between 20 and 30;

-- 8
update pedidos set condicao = null where id_pedido = 6;
select id_pedido, nullif(condicao, 'Concluido') as condição_tratadas from pedidos where id_pedido = 6;

-- 9
select * from pedidos where condicao is null;

-- 10
select id_pedido, ifnull(condicao, 'Cancelado') as condicao from pedidos;

-- 11
select nome, cargo, salario, if(salario > 3000, 'Acima da Media', 'Abaixo da Media') as media_salario from funcionarios;