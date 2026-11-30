package br.edu.ifba.sistema_restaurante;

import java.util.ArrayList;

public class Main {
    public static void main(String[] args) {
        try {
            //CLIENTE
            System.out.println("CLIENTE");
            Cliente c = new Cliente("C3", "Thiago");

            Endereco end = new Endereco("E3", "R. Thiago Mendes", "76519000", "lagoa nova", 99);
            Endereco end2 = new Endereco("E4", "R. Neiva Pinto", "76519000", "lagoa funda", 55);

            Contato cont = new Contato("74998653211", "rob12@gmail.com");
            Contato cont2 = new Contato("74998653212", "hamburguer@gmail.com");

            c.adicionarEndereco(end);
            c.adicionarEndereco(end2);
            c.adicionarContato(cont);
            c.adicionarContato(cont2);
            System.out.println(c.toString());

            //PAGAMENTO
            System.out.println("PAGAMENTO");
            MetodoPagamento metPag = new MetodoPagamento("M1", "Débito", 0.3);
            Pagamento pag = new Pagamento("PG01", 0.1, metPag);
            System.out.println(pag.toString());

            //FUNCIONARIOS
            System.out.println("=GARCOM");
            Garcom garc = new Garcom("G1", "Geraldo Junior", "12356789011");
            garc.setSalarioBase(1500);

            System.out.println("MOTOBOY");
            Motoboy moto = new Motoboy("MT12", "Francis", "56732145821", 10);
            moto.setSalarioBase(1400);

            //PEDIDO
            Produtos prod = new Produtos("PD2", "Cerveja", 5, 78);
            Pedido ped = new Pedido("P1", 5);
            ped.adicionarProduto(prod);

            Pedido ped2 = new Pedido("P2", 2);
            ped2.adicionarProduto(new Produtos("PD3", "Hamburguer", 25, 40));

            System.out.println("COMANDAS");
            ComandaSalao salao = new ComandaSalao("COM1", false, "24/05/2025", c , garc, ped, pag);
            Entrega entrega = new Entrega("EN1", end, moto);
            ComandaDelivery delivery = new ComandaDelivery("COM2", false, "24/05/2025", c, entrega, ped2, pag);
            delivery.setKilometro(4);

            
            System.out.println("==============================POLIMORFISMO - COMANDAS (Faturavel)");
            ArrayList<Cobravel> cobraveis = new ArrayList<>();
            cobraveis.add(salao);
            cobraveis.add(delivery);
            for (Cobravel f : cobraveis) {
                System.out.println(f.getClass().getSimpleName() + " -> total: R$ " + f.calcularTotal());
            }
            
            System.out.println("==============================POLIMORFISMO - FUNCIONARIOS");
            ArrayList<Funcionario> equipe = new ArrayList<>();
            equipe.add(garc);
            equipe.add(moto);
            for (Funcionario f : equipe) {
                System.out.println(f.getNome() + " (" + f.getClass().getSimpleName() + ") -> salário final: R$ " + f.salarioFinal());
            }
            
            
        } catch (IllegalArgumentException e) {
            System.out.println("Erro:" + e.getMessage());
        }
    }
}
