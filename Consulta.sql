use restaurante;
select * from produtos;

select nome, preco from produtos where preco > '30';

select nome, telefone, data_nascimento from clientes where year(data_nascimento) > 1985;

select id_produto,ingredientes from info_produtos where ingredientes like '%carn%';

select nome,categoria from produtos order by categoria, nome asc;

select nome, preco from produtos order by preco desc limit 5;

select id_produto, nome, categoria from produtos where categoria = 'prato principal' order by id_produto limit 2 offset 5;

create table backup_pedidos as select * from pedidos;