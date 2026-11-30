select funcionario.nome, funcionario.cpf, funcionario.idfuncionario, garcom.idgarcom
from funcionario, garcom
where funcionario.idfuncionario = garcom.idfuncionario;

select funcionario.nome, funcionario.cpf, funcionario.idfuncionario, motoboy.idmotoboy
from funcionario, motoboy
where funcionario.idfuncionario = motoboy.idfuncionario;

select cliente.idcliente, cliente.nome, contato.telefone, endereco.rua, endereco.bairro
from cliente, contato, endereco
where cliente.idcontato = contato.idcontato
  and cliente.idendereco = endereco.idendereco;

select pedido.idpedido, produto.idproduto, produto.descricao,
       pedidoitem.quantidadesolicitada
from pedido, pedidoitem, produto
where pedido.idpedido = pedidoitem.idpedido
  and pedidoitem.idproduto = produto.idproduto;

select comanda.idcomanda, cliente.nome, comanda.estado,
       comanda.tempo, comanda.idpedido
from comanda, cliente
where comanda.idcliente = cliente.idcliente;

select entrega.identrega, funcionario.nome, funcionario.cpf
from entrega, motoboy, funcionario
where entrega.idmotoboy = motoboy.idmotoboy
  and motoboy.idfuncionario = funcionario.idfuncionario;

select comanda.idcomanda, pagamento.idpagamento,
       pagamento.valorliquido, metodopagamento.descricao,
       pagamento.taxaservico, pagamento.total
from comanda, pagamento, metodopagamento
where comanda.idpagamento = pagamento.idpagamento
  and pagamento.idmetodopagamento = metodopagamento.idmetodopagamento;

select comandadelivery.idcomanda, comandadelivery.identrega
from comandadelivery, comanda
where comandadelivery.idcomanda = comanda.idcomanda;

select comandasalao.idcomanda, comandasalao.idmesa
from comandasalao, comanda
where comandasalao.idcomanda = comanda.idcomanda;
