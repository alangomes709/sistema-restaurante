package br.edu.ifba.sistema_restaurante;

import java.util.ArrayList;

public class Pedido {
    private String idPedido;
    private int quantidadeSolicitada;
    private ArrayList<Produtos> produto;
    
    public Pedido(){        
    }

    public Pedido(String idPedido, int quantidadeSolicitada) {
        setIdPedido(idPedido);
        setQuantidadeSolicitada(quantidadeSolicitada);
        this.produto = new ArrayList<>();
    }
       
    public ArrayList<Produtos> getProduto() {
        return produto;
    }

    public String getIdPedido() {
        return idPedido;
    }

    public void setIdPedido(String idPedido) {
        if (idPedido != null && idPedido.trim().isEmpty() == false){
            this.idPedido = idPedido;
        }else{
            throw new IllegalArgumentException("Id do pedido não pode ser nulo.");
        }
    }

    public int getQuantidadeSolicitada() {
        return quantidadeSolicitada;
    }

    public void setQuantidadeSolicitada(int quantidadeSolicitada) {
        if (quantidadeSolicitada > 0){
            this.quantidadeSolicitada = quantidadeSolicitada;
        }else{
            throw new IllegalArgumentException("Quantidade tem que ser maior que 0.");
        }
    }
    
    public void adicionarProduto(Produtos produto) {
        if (produto == null) {
            throw new IllegalArgumentException("o produto nao pode ser nulo.");   
        }
        this.produto.add(produto);
    }

    public double calcularSubtotal() {
        double soma = 0;
        for (Produtos p : produto) {
            soma += p.getPrecoUnitario();
        }
        return soma * quantidadeSolicitada;
    }
    
    @Override
    public String toString() {
        return "Pedido{" + "idPedido=" + idPedido + ", quantidadeSolicitada=" + quantidadeSolicitada + ", produto=" + produto + '}';
    }
    

}
