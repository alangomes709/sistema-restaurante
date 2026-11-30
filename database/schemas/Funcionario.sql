create table Funcionario(
idFuncionario int not null auto_increment unique,
primary key(idFuncionario),
nome varchar(60) not null,
cpf varchar(11) not null,
salarioBase float not null
);

create table Motoboy(
idMotoboy int not null auto_increment unique,
primary key (idMotoboy),
idFuncionario int,
foreign key(idFuncionario) references Funcionario(idFuncionario)
);

create table Garcom(
idGarcom int not null auto_increment unique,
primary key (idGarcom),
idFuncionario int,
foreign key(idFuncionario) references Funcionario(idFuncionario)
);

create table Entrega(
idEntrega int not null auto_increment unique,
primary key(idEntrega),
idMotoboy int,
foreign key(idMotoboy) references Motoboy(idMotoboy)
);
