use sistema_restaurante;
create table MetodoPagamento(
idMetodoPagamento int not null auto_increment unique, 
primary key (idMetodoPagamento),
descricao varchar(20) not null,
taxa float not null
);
create table Pagamento(
idPagamento int not null auto_increment unique,
primary key(idPagamento),
valorLiquido float not null,
idMetodoPagamento int,
foreign key (idMetodoPagamento) references MetodoPagamento(idMetodoPagamento),
taxaServico float not null,
total float not null
);

