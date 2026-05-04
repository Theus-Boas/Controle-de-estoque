create database estoque;
use estoque;

create table categoria(
id_categoria int primary key not null,
nome_categoria varchar(100) not null
);

create table fornecedor(
id_fornecedor int primary key not null,
nome_fornecedor varchar(100) not null,
cnpj varchar(20) not null,
telefone varchar(20) not null,
id_categoria int not null,
	constraint fornecedor_categoria
	foreign key (id_categoria) references categoria(id_categoria)
);

create table produtos(
id_produto int primary key not null,
nome_produto varchar(100) not null,
data_entrada date,
id_categoria int not null,
quantidade int not null,
id_fornecedor int not null,
preco_custo decimal (10,2) not null,
preco_venda decimal (10,2) not null,
	constraint produto_categoria
	foreign key (id_categoria) references categoria (id_categoria),
	constraint produto_fornecedor
	foreign key (id_fornecedor) references fornecedor (id_fornecedor)
);

create table vendas(
id_venda int primary key not null,
id_produto int not null,
quantidade_vendida int not null,
preco_venda decimal (10,2) not null,
data_venda date not null,
	constraint venda_produtos
	foreign key (id_produto) references produtos(id_produto)
);


insert into categoria (id_categoria, nome_categoria) 
values(1, 'refrigerantes'),
(2, 'Energéticos'),
(3, 'Vinhos secos'),
(4, 'Sucos (caixa)'),
(5, 'Refrigerante (garrafa)'),
(6, 'Vinhos suaves'),
(7, 'Sucos (caixinha)'),
(8, 'Cerveja (litro)'),
(9, 'Cerveja (litrinho)'),
(10, 'Cerveja (lata)'); 

insert into fornecedor (id_fornecedor, nome_fornecedor, cnpj, telefone, id_categoria)
values(1, 'Coca-cola', '11.111.111/1111-11', '(00)00000-0000', 1),
(2, 'Guarana Antartica', '22.222.222/2222-22','(00)00000-0000', 1),
(3, 'Monster Energy', '33.333.333/3333-33', '(00)00000-0000',2),
(4, 'Red Bull Company', '44.444.444/4444-44','(00)00000-0000', 2),
(5, 'Santa Rita', '55.555.555/5555-55','(00)00000-0000', 3),
(6, 'Pérgola', '66.666.666/6666-66','(00)00000-0000', 6),
(7, 'Del valle','77.777.777/7777-77','(00)00000-0000', 4),
(8, 'Maguary', '88.888.888/8888-88','(00)00000-0000', 7),
(9, 'Heiniken', '99.999.999/9999-99','(00)00000-0000', 8),
(10, 'Heineken (litrinhos)', '10.101.010/1010-10', '(00)00000-0000', 9), 
(11, 'Boemia', '12.121.212/1212-12', '(00)00000-0000', 10);

insert into produtos (id_produto, nome_produto, data_entrada, id_categoria, quantidade, id_fornecedor, preco_custo, preco_venda) 
values (1, 'Coca-Cola Lata', '2025-12-20', 1, 50, 1, 8.00, 12.00 ),
(2, 'Guarana Lata', '2025-12-20', 1, 40, 2, 6.00, 10.00 ),
(3, 'Energ. Monster', '2026-01-20', 2, 30, 3, 6.00, 10.00 ),
(4, 'Energ. Red Bull', '2026-01-20', 2, 35, 4, 8.00, 12.00 ),
(5, 'Vinho seco', '2025-11-20', 3, 20, 5, 80.00, 120.00),
(6, 'Vinho suave', '2025-11-20', 6, 25, 6, 70.00, 110.00 ),
(7, 'Suco Limão (caixa)', '2026-02-20', 4, 50, 7, 6.00, 10.00),
(8, 'Suco Morango (caixa)', '2026-02-20', 4, 50, 7, 6.00, 10.00),
(9, 'Coca-Cola (Garrafa)', '2025-12-20', 5, 25, 1, 10.00, 15.00 ),
(10, 'Guarana (Garrafa)', '2025-12-20', 5, 25, 2, 8.00, 12.00),
(11, 'Suco Limão (caixa)', '2026-02-20', 4, 50, 8, 5.00, 8.00 ),
(12, 'Suco Morango (caixa)', '2026-02-20', 4, 50, 8, 5.00, 8.00),
(13, 'Suco Morango (caixinha)', '2026-02-20', 7, 20, 7, 2.50, 5.00),
(14, 'Cerveja Heineken (litro)', '2026-02-20', 8, 50, 9, 8.00, 12.00),
(15, 'Cerveja Heineken (litrinho)', '2026-02-20', 9, 50, 9, 6.00, 10.00),
(16, 'Cerveja Heineken (lata)', '2026-02-20', 10, 50, 9, 6.00, 10.00),
(17, 'Cerveja Boemia (lata)', '2026-02-20', 10, 150, 10, 8.00, 12.00);

insert into vendas (id_venda, id_produto, quantidade_vendida, preco_venda, data_venda)
values(1, 14, 5, 60.00, '2026-03-31'),
(2, 6, 2, 220.00, '2026-03-31'),
(3, 3, 1, 10.00, '2026-03-31'),
(4, 9, 2, 30.00, '2026-03-31'),
(5, 1, 5, 60.00, '2026-03-31'),
(6, 17, 4, 48.00, '2026-03-31'),
(7, 4, 1, 12.00, '2026-03-31'),
(8, 10, 1, 12.00, '2026-03-31'),
(9, 8, 2, 20.00, '2026-03-31'),
(10, 17, 4, 48.00, '2026-03-31');

select * from vendas;
select nome_fornecedor from fornecedor where id_categoria = 2;
select nome_produto, preco_venda from produtos order by preco_venda desc;
select nome_fornecedor from fornecedor where nome_fornecedor like '%Energy%';
select sum(preco_venda) as Total_do_dia from vendas;
select id_produto, sum(quantidade_vendida) as Total_itens_vendidos from vendas group by id_produto; 
select nome_produto, nome_categoria from produtos inner join categoria on produtos.id_categoria = categoria.id_categoria order by nome_produto asc;
select nome_produto, quantidade_vendida from produtos left join vendas on produtos.id_produto = vendas.id_produto union select nome_produto, quantidade_vendida from produtos right join vendas on produtos.id_produto = vendas.id_produto;

Delete from categoria where id_categoria = 15;

update produtos set nome_produto = 'Suco Uva (caixa)' where id_produto = 7;
update vendas set quantidade_vendida = 5 where id_venda = 6;

drop database estoque;