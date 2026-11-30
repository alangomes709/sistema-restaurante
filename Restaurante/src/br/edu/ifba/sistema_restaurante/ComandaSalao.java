package br.edu.ifba.sistema_restaurante;

public class ComandaSalao extends Comanda {
   public static final double TAXA_SERVICO = 0.10;
   private Garcom garcom;
  
    public ComandaSalao(String idComanda, boolean estado, String data, Cliente cliente, Garcom garcom, Pedido pedido, Pagamento pagamento) {
        super(idComanda, estado, data, cliente, pedido, pagamento);
        setGarcom(garcom);
    }

     public Garcom getGarcom() {
        return garcom;
    }

    public void setGarcom(Garcom garcom) {
        if (garcom != null) {
            this.garcom = garcom;
        } else {
            throw new IllegalArgumentException("Garçom não pode ser nulo.");
        }
    }

    @Override
    protected double calcularAdicional() {
        return getPedido().calcularSubtotal() * TAXA_SERVICO;
    }

    @Override
    public String toString() {
        return "Comanda_Salao{" + "garcom=" + garcom + '}';
    }
   
    
}
