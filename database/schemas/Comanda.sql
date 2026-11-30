use sistema_restaurante;
create table Pedido(
idPedido int not null auto_increment unique,
primary key(idPedido),
idProduto int,
foreign key(idProduto) references Produto(idProduto),
quantidadeSolicitada int not null
);



create table Comanda(
idComanda int not null auto_increment unique,
primary key(idComanda),
idCliente int,
foreign key(idCliente) references Cliente(idCliente),
estado boolean,
tempo datetime not null,
idPedido int,
foreign key(idPedido) references Pedido(idPedido),
idPagamento int,
foreign key(idPagamento) references Pagamento(idPagamento)
);


create table ComandaDelivery(
idComanda int not null,
primary key(idComanda),
foreign key(idComanda) references Comanda(idComanda),
idEntrega int not null
);


create table ComandaSalao(
idComanda int not null,
primary key(idComanda),
foreign key(idComanda) references Comanda(idComanda),
idMesa int not null
);
