/*

	Multiplas_tabelas
    
*/
-- -------------------------Questão 1----------------------------------------------------
select 
	pr.id_produto,
	pr.nome as produto,
	pr.descrição,
    ifp.ingredientes
from produtos pr
	join info_produtos ifp on pr.id_produto = ifp.id_produto;
-- --------------------------Questão 2--------------------------------------------------- 
select 
	pe.id_pedido,
    c.nome,
    pe.quantidade,
    c.email,
    pe.data_pedido
from pedidos pe
	join clientes c on pe.id_pedido = c.id_cliente;
-- ---------------------------Questão 3--------------------------------------------------
select 
	pe.id_pedido,
	c.nome,
    pe.quantidade,
    c.email,
    pe.data_pedido,
    f.nome as nome_funcionario
from pedidos pe
	join clientes c on pe.id_pedido = c.id_cliente
    join funcionarios f on pe.id_funcionario = f.id_funcionario;
-- ----------------------------Questão 4-------------------------------------------------
select 
	pe.id_pedido,
	c.nome as nome_cliente,
    pe.quantidade,
    c.email,
    pe.data_pedido,
    pr.nome as nome_produto,
    pr.preco,
    f.nome as nome_funcionario,
    (pe.quantidade * pr.preco) as preco_total
from pedidos pe
	join clientes c on pe.id_pedido = c.id_cliente
    join funcionarios f on pe.id_funcionario = f.id_funcionario
    join produtos pr on pr.id_produto = pe.id_produto
		order by pr.preco desc,
		preco_total desc ;
-- -----------------------------Questão 5------------------------------------------------        
select 
	pe.id_pedido,
    c.nome,
	pe.condicao    
from pedidos pe
	join clientes c on pe.id_cliente = c.id_cliente
    where pe.condicao = 'Pendente'
    order by pe.id_pedido desc;
-- ------------------------------Questão 6-----------------------------------------------
select 
    c.nome as nome_cliente,
    count(pe.id_pedido) as total_pedidos
from clientes c
	left join pedidos pe on pe.id_cliente = c.id_cliente
		group by c.id_cliente, c.nome
		order by total_pedidos desc;
-- ------------------------------Questão 7-----------------------------------------------
select 
	pe.id_pedido,
    pe.quantidade,
    pr.preco,
    (pe.quantidade * pr.preco) as preco_total
from pedidos pe
    join produtos pr on pr.id_produto = pe.id_produto
		order by preco_total desc;