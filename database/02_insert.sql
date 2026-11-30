use sistema_restaurante;
-- 01

insert into Endereco (idEndereco, rua, bairro, num_casa, complemento, cep) values
(1, 'Rua das Flores',       'Centro',         120, 'Casa',     '44900000'),
(2, 'Avenida Brasil',       'Jardim Bahia',   455, 'Apto 201', '44900001'),
(3, 'Rua do Comércio',      'Centro',          78, null,       '44900002'),
(4, 'Travessa São José',    'São Cristóvão',   33, 'Fundos',   '44900003'),
(5, 'Rua Sete de Setembro', 'Vila Nova',      910, 'Casa 2',   '44900004');

insert into Contato (idContato, telefone, email) values
(1, '77991110001', 'ana.souza@email.com'),
(2, '77991110002', 'bruno.lima@email.com'),
(3, '77991110003', 'carla.mendes@email.com'),
(4, '77991110004', 'diego.rocha@email.com'),
(5, '77991110005', 'elisa.santos@email.com');

insert into Cliente (idCliente, nome, idContato, idEndereco) values
(1, 'Ana Souza',    1, 1),
(2, 'Bruno Lima',   2, 2),
(3, 'Carla Mendes', 3, 3),
(4, 'Diego Rocha',  4, 4),
(5, 'Elisa Santos', 5, 5);

-- 02

insert into MetodoPagamento (idMetodoPagamento, descricao, taxa) values
(1, 'Dinheiro',          0.0),
(2, 'Pix',               0.0),
(3, 'Cartão de Débito',  1.5),
(4, 'Cartão de Crédito', 3.5),
(5, 'Vale Refeição',     5.0);

insert into Pagamento (idPagamento, valorLiquido, idMetodoPagamento, taxaServico, total) values
(1,  102.00, 2, 10.20, 112.20),
(2,   32.00, 4,  3.20,  35.20),
(3,  134.50, 3, 13.45, 147.95),
(4,    6.00, 1,  0.60,   6.60),
(5,   51.00, 4,  5.10,  56.10),
(6,  204.00, 2, 20.40, 224.40),
(7,   64.00, 5,  6.40,  70.40),
(8,   48.00, 3,  4.80,  52.80),
(9,   18.00, 1,  1.80,  19.80),
(10,  54.50, 4,  5.45,  59.95);

-- 03

insert into Produto (idProduto, descricao, quantidadeDisponivel, preco) values
(1, 'Pizza Margherita',     30, 45.00),
(2, 'Hambúrguer Artesanal', 40, 32.00),
(3, 'Lasanha à Bolonhesa',  25, 38.50),
(4, 'Refrigerante Lata',   100,  6.00),
(5, 'Suco Natural',         60,  9.50);

insert into Pedido (idPedido) values
(1), (2), (3), (4), (5), (6), (7), (8), (9), (10);

insert into PedidoItem (idPedido, idProduto, quantidadeSolicitada) values
(1,  1, 2),
(1,  4, 2),
(2,  2, 1),
(3,  3, 3),
(3,  5, 2),
(4,  4, 1),
(5,  5, 2),
(5,  2, 1),
(6,  1, 4),
(6,  4, 4),
(7,  2, 2),
(8,  3, 1),
(8,  5, 1),
(9,  4, 3),
(10, 5, 1),
(10, 1, 1);

-- 04

insert into Comanda (idComanda, idCliente, estadoComanda, tempo, idPedido, idPagamento) values
(1,  1, 1, '2025-05-24 12:10:00', 1,  1),
(2,  2, 0, '2025-05-24 12:35:00', 2,  2),
(3,  3, 1, '2025-05-24 13:05:00', 3,  3),
(4,  4, 0, '2025-05-24 13:40:00', 4,  4),
(5,  5, 1, '2025-05-24 14:15:00', 5,  5),
(6,  1, 0, '2025-05-24 19:00:00', 6,  6),
(7,  2, 1, '2025-05-24 19:30:00', 7,  7),
(8,  3, 0, '2025-05-24 20:00:00', 8,  8),
(9,  4, 1, '2025-05-24 20:20:00', 9,  9),
(10, 5, 0, '2025-05-24 21:00:00', 10, 10);

-- 05

insert into Funcionario (idFuncionario, nome, cpf, salarioBase) values
(1,  'Marcos Oliveira', '12345678901', 1800.00),
(2,  'Patrícia Gomes',  '12345678902', 1800.00),
(3,  'Rafael Costa',    '12345678903', 1800.00),
(4,  'Juliana Prado',   '12345678904', 1800.00),
(5,  'Thiago Nunes',    '12345678905', 1800.00),
(6,  'Lucas Ferreira',  '12345678906', 1900.00),
(7,  'Mateus Barros',   '12345678907', 1900.00),
(8,  'Rodrigo Teles',   '12345678908', 1900.00),
(9,  'André Matos',     '12345678909', 1900.00),
(10, 'Felipe Araújo',   '12345678910', 1900.00);

insert into Garcom (idGarcom, idFuncionario) values
(1, 1),
(2, 2),
(3, 3),
(4, 4),
(5, 5);

insert into Motoboy (idMotoboy, idFuncionario) values
(1, 6),
(2, 7),
(3, 8),
(4, 9),
(5, 10);

-- 06

insert into Entrega (idEntrega, idMotoboy) values
(1, 1),
(2, 2),
(3, 3),
(4, 4),
(5, 5);

insert into ComandaDelivery (idComanda, idEntrega) values
(1, 1),
(2, 2),
(3, 3),
(4, 4),
(5, 5);

insert into ComandaSalao (idComanda, idMesa, idGarcom) values
(6,  1, 1),
(7,  2, 2),
(8,  3, 3),
(9,  4, 4),
(10, 5, 5);