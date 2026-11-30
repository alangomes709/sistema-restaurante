use sistema_restaurante;
create table Produto(
idProduto int not null auto_increment unique,
primary key(idProduto),
descricao varchar(60) not null,
quantidadeDisponivel int not null,
preco float not null
);