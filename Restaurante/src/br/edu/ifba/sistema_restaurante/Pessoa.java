package br.edu.ifba.sistema_restaurante;

public abstract class Pessoa {
    private String nome;

    public Pessoa() {
    }
    
    public Pessoa(String nome) {
        setNome(nome);
     
    }

    public String getNome() {
        return nome;
    }
    
    public void setNome(String nome) {
        if (nome != null && nome.trim().isEmpty() == false ) {
            this.nome = nome;
        }else{
            throw new IllegalArgumentException("O nome não pode ser vazio.");                
        }
    }

  
}
    
    
