USE sistema_restaurante;

-- Ordem: Contato, Endereco, Cliente, Produto, MetodoPagamento, Pagamento,
-- Pedido, Comanda, ComandaDelivery, ComandaSalao

-- 1) Contato (5 linhas)
INSERT INTO Contato (idContato, telefone, email) VALUES
(1, '77991110001', 'ana.souza@email.com'),
(2, '77991110002', 'bruno.lima@email.com'),
(3, '77991110003', 'carla.mendes@email.com'),
(4, '77991110004', 'diego.rocha@email.com'),
(5, '77991110005', 'elisa.santos@email.com');

-- 2) Endereco (5 linhas)
INSERT INTO Endereco (idEndereco, rua, bairro, num_casa, complemento, cep) VALUES
(1, 'Rua das Flores',      'Centro',        120, 'Casa',      '44900000'),
(2, 'Avenida Brasil',      'Jardim Bahia',  455, 'Apto 201',  '44900001'),
(3, 'Rua do Comércio',     'Centro',         78, NULL,        '44900002'),
(4, 'Travessa São José',   'São Cristóvão',  33, 'Fundos',    '44900003'),
(5, 'Rua Sete de Setembro','Vila Nova',     910, 'Casa 2',    '44900004');

-- 3) Cliente (5 linhas)
INSERT INTO Cliente (idCliente, nome, idContato, idEndereco) VALUES
(1, 'Ana Souza',    1, 1),
(2, 'Bruno Lima',   2, 2),
(3, 'Carla Mendes', 3, 3),
(4, 'Diego Rocha',  4, 4),
(5, 'Elisa Santos', 5, 5);

-- 4) Produto (5 linhas)
INSERT INTO Produto (idProduto, descricao, quantidadeDisponivel, preco) VALUES
(1, 'Pizza Margherita',      30, 45.00),
(2, 'Hambúrguer Artesanal',  40, 32.00),
(3, 'Lasanha à Bolonhesa',   25, 38.50),
(4, 'Refrigerante Lata',    100,  6.00),
(5, 'Suco Natural',          60,  9.50);

-- 5) MetodoPagamento (5 linhas; taxa em %)
INSERT INTO MetodoPagamento (idMetodoPagamento, descricao, taxa) VALUES
(1, 'Dinheiro',           0.0),
(2, 'Pix',                0.0),
(3, 'Cartão de Débito',   1.5),
(4, 'Cartão de Crédito',  3.5),
(5, 'Vale Refeição',      5.0);

-- 6) Pagamento (10 linhas, uma por comanda)
-- valor_liquido = preco x quantidade do pedido; taxaServico = 10%; total = liquido + servico
INSERT INTO Pagamento (idPagamento, valorLiquido, idMetodoPagamento, taxaServico, total) VALUES
(1,   90.00, 2,  9.00,  99.00),
(2,   32.00, 4,  3.20,  35.20),
(3,  115.50, 3, 11.55, 127.05),
(4,    6.00, 1,  0.60,   6.60),
(5,   19.00, 4,  1.90,  20.90),
(6,  180.00, 2, 18.00, 198.00),
(7,   64.00, 5,  6.40,  70.40),
(8,   38.50, 3,  3.85,  42.35),
(9,   18.00, 1,  1.80,  19.80),
(10,   9.50, 4,  0.95,  10.45);

-- 7) Pedido (10 linhas)
INSERT INTO Pedido (idPedido, idProduto, quantidadeSolicitada) VALUES
(1, 1, 2),
(2, 2, 1),
(3, 3, 3),
(4, 4, 1),
(5, 5, 2),
(6, 1, 4),
(7, 2, 2),
(8, 3, 1),
(9, 4, 3),
(10, 5, 1);

-- 8) Comanda (10 linhas; estado: 1 = aberta, 0 = fechada)
INSERT INTO Comanda (idComanda, idCliente, estado, tempo, idPedido, idPagamento) VALUES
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

-- 9) ComandaDelivery (5 linhas: comandas 1 a 5)
INSERT INTO ComandaDelivery (idComanda, idEntrega) VALUES
(1, 101),
(2, 102),
(3, 103),
(4, 104),
(5, 105);

-- 10) ComandaSalao (5 linhas: comandas 6 a 10)
INSERT INTO ComandaSalao (idComanda, idMesa) VALUES
(6,  1),
(7,  2),
(8,  3),
(9,  4),
(10, 5);


SELECT c.idComanda, cl.nome, p.descricao, pe.quantidadeSolicitada, pg.total
FROM Comanda c
JOIN Cliente cl ON cl.idCliente = c.idCliente
JOIN Pedido pe ON pe.idPedido = c.idPedido
JOIN Produto p ON p.idProduto = pe.idProduto
JOIN Pagamento pg ON pg.idPagamento = c.idPagamento;

SELECT * FROM Comanda;
, Cliente, Pedido, Produto, Contato, Endereco, Pagamento, MetodoPagamento;