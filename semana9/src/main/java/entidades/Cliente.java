package entidades;

public class Cliente {
	private int idCliente;
	private String nombrecliente ;
	public Cliente() {
		super();
	}
	public Cliente(int idCliente, String nombrecliente) {
		super();
		this.idCliente = idCliente;
		this.nombrecliente = nombrecliente;
	}
	public int getIdCliente() {
		return idCliente;
	}
	public void setIdCliente(int idCliente) {
		this.idCliente = idCliente;
	}
	public String getNombrecliente() {
		return nombrecliente;
	}
	public void setNombrecliente(String nombrecliente) {
		this.nombrecliente = nombrecliente;
	}
	

}
