create database Restaurante;

use Restaurante;

create table if not exists funcionarios(
	id_funcionario int auto_increment primary key,
    nome varchar (255),
    CPF varchar(14),
    data_nacismento date,
    endereco varchar (255),
    telefone varchar (15),
    email varchar (100),
    cargo varchar (100),
    salario decimal (10,2),
    data_admissao date,
    unique (email)
);


create table if not exists clientes(
	id_cliente int auto_increment primary key,
    nome varchar (255),
    CPF varchar(14),
    data_nacismento date,
    endereco varchar (255),
    telefone varchar (15),
    email varchar (100),
    data_cadastro date,
    unique (email)
);


create table if not exists produtos(
	id_produto int auto_increment primary key,
    nome varchar (255),
    descrição text,
    preco decimal (10,2),
    categoria varchar (100)
);


create table if not exists pedidos(
	id_pedido int auto_increment primary key,
    id_cliente int,
    id_funcionario int,
    id_produto int,
    quantidade int,
    preco decimal (10,2),
    data_pedido date,
    condicao varchar (50),
    foreign key (id_cliente) references clientes(id_cliente),
    foreign key (id_funcionario) references funcionarios(id_funcionario),
    foreign key (id_produto) references produtos(id_produto)
);
  
create table if not exists info_produtos(
	id_info int auto_increment primary key,
    id_produto int,
    ingredientes text,
    fornecedor varchar (255),
    foreign key (id_produto) references produtos(id_produto)
);
