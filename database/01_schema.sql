create database sistema_restaurante;
use sistema_restaurante;
-- 01

create table Endereco(
idEndereco int not null auto_increment unique,
primary key(idEndereco),
rua	varchar(60) not null,
bairro varchar(60) not null,
num_casa int not null,
complemento	varchar(200),
cep varchar(8) not null
);


create table Contato(
idContato int not null auto_increment unique,
primary key(idContato),
telefone char(11),
email varchar(70)
);

create table Cliente(
idCliente int not null auto_increment unique,
primary key(idCliente),
nome varchar(60) not null,
idContato int not null,
foreign key(idContato) references Contato(idContato),
idEndereco int not null,
foreign key (idEndereco) references Endereco(idEndereco)
);

-- 02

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
idMetodoPagamento int not null,
foreign key (idMetodoPagamento) references MetodoPagamento(idMetodoPagamento),
taxaServico float not null,
total float not null
);

-- 03

create table Produto (
idProduto int auto_increment primary key,
descricao varchar(60) not null,
quantidadeDisponivel int not null,
preco float not null
);

create table Pedido (
idPedido int auto_increment primary key
);

create table PedidoItem (
idPedido int not null,
idProduto int not null,
quantidadeSolicitada int not null,
primary key (idPedido, idProduto),
foreign key (idPedido) references Pedido(idPedido),
foreign key (idProduto) references Produto(idProduto)
);

-- 04

create table Comanda(
idComanda int not null auto_increment unique,
primary key(idComanda),
idCliente int not null,
foreign key(idCliente) references Cliente(idCliente),
estadoComanda boolean,
tempo datetime not null,
idPedido int not null,
foreign key(idPedido) references Pedido(idPedido),
idPagamento int not null,
foreign key(idPagamento) references Pagamento(idPagamento)
);

-- 05

create table Funcionario(
idFuncionario int not null auto_increment unique,
primary key(idFuncionario),
nome varchar(60) not null,
cpf varchar(11) not null,
salarioBase float not null
);

create table Garcom(
idGarcom int not null auto_increment unique,
primary key (idGarcom),
idFuncionario int not null,
foreign key(idFuncionario) references Funcionario(idFuncionario)
);

create table Motoboy(
idMotoboy int not null auto_increment unique,
primary key (idMotoboy),
idFuncionario int not null,
foreign key(idFuncionario) references Funcionario(idFuncionario)
);

-- 06

create table Entrega(
idEntrega int not null auto_increment unique,
primary key(idEntrega),
idMotoboy int not null,
foreign key(idMotoboy) references Motoboy(idMotoboy)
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
idMesa int not null,
idGarcom int not null,
foreign key(idGarcom) references Garcom(idGarcom)
);