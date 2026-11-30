package br.edu.ifba.sistema_restaurante;

public class Garcom extends Funcionarios{
    public static final double COMISSAO = 0.10;
    private String idGarcom;
    

//    public Garcom(String idGarcom) {
//        setIdGarcom(idGarcom);
//    }

    public Garcom(String idGarcom, String nome, String cpf) {
        super(nome, cpf);
        setIdGarcom(idGarcom);
    }

     
    @Override
    public double salarioFinal(){
        return (this.getSalarioBase()*COMISSAO)+this.getSalarioBase();
        
    }
        

    public String getIdGarcom() {
        return idGarcom;
    }

    public void setIdGarcom(String idGarcom) {
        if (idGarcom != null && idGarcom.trim().isEmpty()==false ){
            this.idGarcom = idGarcom;
        }else{
            throw new IllegalArgumentException("Id do garçom não pode ser nulo.");
        }
    }

    @Override
    public String toString() {
        return "Garcom{" + "idGarcom=" + idGarcom + '}';
    }
    
    
}
