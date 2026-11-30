create table produto (
    idproduto int auto_increment primary key,
    descricao varchar(60) not null,
    quantidadedisponivel int not null
);

create table pedido (
    idpedido int auto_increment primary key
);

create table pedidoitem (
    idpedido int not null,
    idproduto int not null,
    quantidadesolicitada int not null,
    primary key (idpedido, idproduto),
    foreign key (idpedido) references pedido(idpedido),
    foreign key (idproduto) references produto(idproduto)
);
