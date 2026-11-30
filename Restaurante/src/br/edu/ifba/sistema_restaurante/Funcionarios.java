
package br.edu.ifba.sistema_restaurante;


public abstract class Funcionarios extends Pessoa{
    
    private double salarioBase;
    private String cpf;
    
   public Funcionarios(){
   }
    
   public Funcionarios(String nome, String cpf){
       super(nome);
       setCpf(cpf);
       
   }

    public double getSalarioBase() {
        return salarioBase;
    }

    public String getCpf() {
        return cpf;
    }

    public void setCpf(String cpf) {
        if(cpf==null && cpf.trim().isEmpty()==false && cpf.length()==11){
        this.cpf = cpf;
        }else{
            throw new IllegalArgumentException("CPF não pode ser nulo, deve ter somente numeros e 11 caracteres!");
        }
    }

    public void setSalarioBase(double salarioBase) {
        if(salarioBase>0){
        this.salarioBase = salarioBase;
        }else{
            throw new IllegalArgumentException("Salario não pode ser negativo!");
            
        }
    }
    
    
   public abstract double salarioFinal();
   
   
    
    
}
