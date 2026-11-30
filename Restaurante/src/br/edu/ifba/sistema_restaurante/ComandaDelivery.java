package br.edu.ifba.sistema_restaurante;


public class ComandaDelivery extends Comanda {
    
   public static final double TAXA_ENTREGA=2.00;
   private int kilometro;
   private Entrega entrega;

   public ComandaDelivery(String idComanda, boolean estado, String data, Cliente cliente, Entrega entrega,  Pedido pedido, Pagamento pagamento) {
        super(idComanda, estado, data, cliente, pedido, pagamento);
        setEntrega(entrega);
    }

    public Entrega getEntrega() {
        return entrega;
    }

    public void setEntrega(Entrega entrega) {
        if(entrega!=null){
        this.entrega = entrega;
        }else{
            throw new IllegalArgumentException("entrega não pode ser nulo!");
        }
    }

    public int getKilometro() {
        return kilometro;
    }

    public void setKilometro(int kilometro) {
        if(kilometro > 0){
            
        this.kilometro = kilometro;
        }else{
            throw new IllegalArgumentException("a kilometragem não pode ser negativa");
        }
    }
    
    public double valorEntrega(){
            return (this.getKilometro()*0.5) + TAXA_ENTREGA;
    }

    @Override
    protected double calcularAdicional() {
        return valorEntrega();
    }
    
    

    @Override
    public String toString() {
        return "Comanda_Delivery{" + "kilometro=" + kilometro + ", entrega=" + entrega + '}';
    }
    
}
