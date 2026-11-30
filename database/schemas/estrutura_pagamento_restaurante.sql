create table metodopagamento (
    idmetodopagamento int not null auto_increment,
    descricao varchar(20) not null,
    taxa float not null,
    primary key (idmetodopagamento)
);

create table pagamento (
    idpagamento int not null auto_increment,
    valorliquido float not null,
    idmetodopagamento int,
    taxaservico float not null,
    total float not null,
    primary key (idpagamento),
    foreign key (idmetodopagamento) references metodopagamento(idmetodopagamento)
);
