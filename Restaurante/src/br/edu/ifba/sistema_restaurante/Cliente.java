package br.edu.ifba.sistema_restaurante;


import java.util.ArrayList;

public class Cliente extends Pessoa {
    private String idCliente;    
    private ArrayList<Endereco> end;
    private ArrayList<Contato> cont;

    public Cliente(){        
    }
    
    public Cliente(String idCliente, String nome, String cpf) {
        super(nome, cpf);
        setIdCliente(idCliente);
        this.end = new ArrayList<>();
        this.cont = new ArrayList<>(); 
    }

    public Cliente(String idCliente, String idMesa, String nome, String cpf) {
        super(nome, cpf);
        this.end = new ArrayList<>(); 
        this.cont = new ArrayList<>(); 
    }                

    public String getIdCliente() {
        return idCliente;
    }

    public void setIdCliente(String idCliente) {
        if (idCliente != null && idCliente.trim().isEmpty() == false ){
            this.idCliente = idCliente;        
        }else{
            throw new IllegalArgumentException("Id do cliente não pode ser nulo.");            
        }
    }

    public ArrayList<Endereco> getEnd() {
        return end;
    }    
    
    public ArrayList<Contato> getCont() {
        return cont;
    }
    
    public void adicionarContato(Contato contato) {
        if (contato == null) {
            throw new IllegalArgumentException("o contato nao pode ser nulo.");
        }
        this.cont.add(contato);
    }
                   
    public void adicionarEndereco(Endereco endereco) {
        if (endereco == null) {
            throw new IllegalArgumentException("o endereco nao pode ser nulo.");
        }
        this.end.add(endereco);
    } 

    @Override
    public String toString() {
        return "Cliente{" + "idCliente=" + idCliente + ", end=" + end + ", cont=" + cont + '}';
    }
    
}
