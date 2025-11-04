package entidades;

public class Producto {
	private int idproducto;
	private String descripcion;
	private String umedida;
	private double precio;
	private int stock;
	
	
	public Producto(int idproducto, String descripcion, String umedida, double precio, int stock) {
		super();
		this.idproducto = idproducto;
		this.descripcion = descripcion;
		this.umedida = umedida;
		this.precio = precio;
		this.stock = stock;
	}
	
	
	
	public Producto(String descripcion, double precio, int stock) {
		super();
		this.descripcion = descripcion;
		this.precio = precio;
		this.stock = stock;
	}



	public Producto() {
		super();
	}
	public int getIdproducto() {
		return idproducto;
	}
	public void setIdproducto(int idproducto) {
		this.idproducto = idproducto;
	}
	public String getDescripcion() {
		return descripcion;
	}
	public void setDescripcion(String descripcion) {
		this.descripcion = descripcion;
	}
	public String getUmedida() {
		return umedida;
	}
	public void setUmedida(String umedida) {
		this.umedida = umedida;
	}
	public double getPrecio() {
		return precio;
	}
	public void setPrecio(double precio) {
		this.precio = precio;
	}
	public int getStock() {
		return stock;
	}
	public void setStock(int stock) {
		this.stock = stock;
	}
	
	
	
}
