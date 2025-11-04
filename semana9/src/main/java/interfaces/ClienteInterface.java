package interfaces;

import java.util.List;

import entidades.Cliente;
import entidades.Producto;

public interface ClienteInterface {

	public int createCliente(Cliente cliente); 
	
	public List<Cliente> listCliente();
	
	public int   actualizarCliente(Cliente cliente); // actualiza  retorna 0 o 1
	
	public int eliminarCliente(int id );  // eliminarCliente(2);  esto retorna  1
	
	
	
	public Cliente obtenerPorId(int id);

	
	
}
