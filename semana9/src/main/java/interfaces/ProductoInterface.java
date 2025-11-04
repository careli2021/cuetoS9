package interfaces;

import java.util.List;

import entidades.Producto;

public interface ProductoInterface {
	
	public int createProducto(Producto producto); 
	
	public List<Producto> listProducto();
	
	public int   actualizarProducto(Producto producto); // actualiza  retorna 0 o 1
	
	public int eliminarProducto(int id );  // eliminarProducto(2);  esto retorna  1
	
	public int suma(int a, int b);  // suma (3,2);  esto me retorna ====>5
	
	public Producto obtenerPorId(int id);

	// CRUD  .. Create , Read, Uodate , Delete ... Crear , Listar , Actualizar Eliminar 
	
	
}
