use Asistema_restaurante;

create table Endereco(
idEndereco int not null auto_increment unique,
primary key(idEndereco),
rua	varchar(60) not null,
bairro varchar(60) not null,
num_casa int not null,
complemento	varchar(200),
cep varchar(8) not null
);
drop table Endereco;
describe Endereco;

create table Contato(
idContato int not null auto_increment unique,
primary key(idContato),
telefone char(11),
email varchar(70)
);
drop table Contato;
describe Contato;

create table Cliente(
idCliente int not null auto_increment unique,
primary key(idCliente),
nome varchar(60) not null,
idContato int,
foreign key(idContato) references Contato(idContato),
idEndereco int,
foreign key (idEndereco) references Endereco(idEndereco)
);
drop table Cliente;
describe Cliente;





