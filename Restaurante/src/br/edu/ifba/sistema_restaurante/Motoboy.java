package br.edu.ifba.sistema_restaurante;

public class Motoboy extends Funcionario {
    public static final double VALOR_ENTREGA = 7.0;
    private String idMotoboy;
    private int qntEntregas;
    
    public Motoboy(String idMotoboy) {
        this.idMotoboy = idMotoboy;
    }

    public Motoboy(String idMotoboy, String nome, String cpf, int qntEntregas) {
        super(nome, cpf);
        this.idMotoboy = idMotoboy;
        setQntEntregas(qntEntregas);
    }

    
    @Override
    public double salarioFinal(){     
        return this.getSalarioBase()+(VALOR_ENTREGA*qntEntregas);        
    }

    public int getQntEntregas() {
        return qntEntregas;
    }
            
    public String getIdMotoboy() {
        return idMotoboy;
    }

    public void setQntEntregas(int qntEntregas) {
        if(qntEntregas>0){
        this.qntEntregas = qntEntregas;
        }else{
            throw new IllegalArgumentException("Quantidade de entregas!");
        }
    }
        
    public void setIdMotoboy(String idMotoboy) {
        if (idMotoboy != null && idMotoboy.trim().isEmpty() == false ){
            this.idMotoboy = idMotoboy;            
        }else{
            throw new IllegalArgumentException("Id do motoboy não pode ser nulo.");            
        }
    }   

    @Override
    public String toString() {
        return "Motoboy{" + "idMotoboy=" + idMotoboy + '}';
    }
}
