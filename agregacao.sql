use restaurante;

select * from info_produtos;
select * from produtos;
select * from clientes;
select * from pedidos;

select sum(quantidade) from pedidos;

select count(id_cliente) as cliente_unicos from pedidos;

select avg(preco) from produtos;

select max(preco) from produtos;
select min(preco) from produtos;

select nome, preco, rank() over(order by preco desc) from produtos limit 5;

select categoria, round(avg(preco), 2) as media_preco from produtos group by categoria;

select count(fornecedor) from info_produtos;

select fornecedor, count(*) as total from info_produtos group by fornecedor having count(*) > 1;

select id_cliente, count(id_cliente) from pedidos where quantidade group by id_cliente having count(id_cliente) = 1;