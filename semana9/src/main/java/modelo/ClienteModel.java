package modelo;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import conexion.SqlServerConexion;
import entidades.Cliente;
import entidades.Cliente;
import interfaces.ClienteInterface;

public class ClienteModel implements ClienteInterface     {

	@Override
	public int createCliente(Cliente cliente) {
		 int value = 0;
		    Connection cn = null;
		    PreparedStatement psm = null;

		    try {
		        cn = SqlServerConexion.getConexion();
		        String sql = "INSERT INTO Cliente (nombrecliente)  VALUES (?)";
		        psm = cn.prepareStatement(sql);

		        psm.setString(1, cliente.getNombrecliente());
		        
		        value = psm.executeUpdate();

		    } catch (Exception e) {
		        e.printStackTrace();
		    } finally {
		        try {
		            if (psm != null) psm.close();
		            if (cn != null) cn.close();
		        } catch (Exception e) {
		            e.printStackTrace();
		        }
		    }

		    return value;
	}
	
	@Override
	public List<Cliente> listCliente() {
		
		 List<Cliente> lista = new ArrayList<>();
		    Connection cn = null;
		    PreparedStatement psm = null;
		    ResultSet rs = null;

		    try {
		        cn = SqlServerConexion.getConexion();
		        String sql = "SELECT * FROM Cliente";
		        psm = cn.prepareStatement(sql);
		        rs = psm.executeQuery();

		        while (rs.next()) {
		            Cliente cliente = new Cliente();
		            cliente.setIdCliente(rs.getInt("idcliente"));
		            cliente.setNombrecliente(rs.getString("nombrecliente"));
		            

		            lista.add(cliente);
		        }
		    } catch (Exception e) {
		        e.printStackTrace();
		    } finally {
		        try {
		            if (rs != null) rs.close();
		            if (psm != null) psm.close();
		            if (cn != null) cn.close();
		        } catch (Exception e) {
		            e.printStackTrace();
		        }
		    }

		    return lista;
		
	}

	@Override
	public int actualizarCliente(Cliente cliente) {
		
		int value = 0;
	    Connection cn = null;
	    PreparedStatement psm = null;

	    try {
	        cn = SqlServerConexion.getConexion();
	        String sql = "UPDATE Cliente SET nombrecliente = ? WHERE idcliente = ?";
	        psm = cn.prepareStatement(sql);

	        // Asignar los valores al PreparedStatement
	        psm.setString(1, cliente.getNombrecliente());
	        psm.setInt(2, cliente.getIdCliente());
	       
	        value = psm.executeUpdate(); // Devuelve 1 si se actualizó correctamente

	    } catch (Exception e) {
	        e.printStackTrace();
	    } finally {
	        try {
	            if (psm != null) psm.close();
	            if (cn != null) cn.close();
	        } catch (Exception e) {
	            e.printStackTrace();
	        }
	    }

	    return value;
		
	}

	@Override
	public int eliminarCliente(int id) {
		 int value = 0;
		    Connection cn = null;
		    PreparedStatement psm = null;

		    try {
		        cn = SqlServerConexion.getConexion();
		        String sql = "DELETE FROM Cliente WHERE idcliente = ?";
		        psm = cn.prepareStatement(sql);
		        psm.setInt(1, id);

		        value = psm.executeUpdate(); // Devuelve 1 si se eliminó correctamente

		    } catch (Exception e) {
		        e.printStackTrace();
		    } finally {
		        try {
		            if (psm != null) psm.close();
		            if (cn != null) cn.close();
		        } catch (Exception e) {
		            e.printStackTrace();
		        }
		    }

		    return value;
		
	}

	

	@Override
	public Cliente obtenerPorId(int id) {
		// TODO Auto-generated method stub
		return null;
	}

	

}
