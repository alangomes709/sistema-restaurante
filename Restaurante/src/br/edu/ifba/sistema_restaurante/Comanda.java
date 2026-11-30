package br.edu.ifba.sistema_restaurante;

public abstract class Comanda implements Cobravel {
    private String idComanda;
    private boolean estado;
    private String data;
    private Cliente cliente;
    private Pedido pedido;;
    private Pagamento pagamento;

    public Comanda(String idComanda, boolean estado, String data, Cliente cliente, Pedido pedido, Pagamento pagamento) {
        setIdComanda(idComanda);
        setEstado(estado);
        setData(data);
        setCliente(cliente);
        setPedido(pedido);
        setPagamento(pagamento);
    }

    
    
    public String getIdComanda() {
        return idComanda;
    }

    public void setIdComanda(String idComanda) {
        if (idComanda != null && idComanda.trim().isEmpty() == false){
            this.idComanda = idComanda;        
        }else{    
            throw new IllegalArgumentException("Id da comanda não pode ser nulo.");
        }
    }

    public boolean isEstado() {
        return estado;
    }

    public void setEstado(boolean estado) {
        this.estado = estado;
    }

    public String getData() {
        return data;
    }

    public void setData(String data) {
        if (data != null && data.trim().isEmpty() == false){
            this.data = data;            
        }else{
            throw new IllegalArgumentException("Data não pode ser nula.");            
        }
    }

    public Cliente getCliente() {
        return cliente;
    }

    public void setCliente(Cliente cliente) {       
        if (cliente!=null) {
            this.cliente = cliente;                
        } else {
            throw new IllegalArgumentException("Cliente não pode ser nulo.");        
        }
        
    }

    public Pedido getPedido() {
        return pedido;
    }

    public void setPedido(Pedido pedido) {
        if (pedido!=null) {
            this.pedido = pedido;
        } else {
            throw new IllegalArgumentException("Pedido não pode ser nulo.");        
        }
    }


    public Pagamento getPagamento() {
        return pagamento;
    }

    public void setPagamento(Pagamento pagamento) {
        if (estado == false){
            this.pagamento = pagamento;  //opcional enquanto tiver aberta
        }else{
            this.pagamento = null;
        }
            
    } 
    
    protected abstract double calcularAdicional(); 

    @Override
    public double calcularTotal(){
        return pedido.calcularSubtotal() + calcularAdicional();
    }
    
    
    @Override
    public String toString() {
        return "Comanda{" + "idComanda=" + idComanda + ", estado=" + estado + ", data=" + data + ", cliente=" + cliente + ", pedido=" + pedido + ", pagamento=" + pagamento + '}';
    }
    
}
