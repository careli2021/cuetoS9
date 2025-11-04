package modelo;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import conexion.SqlServerConexion;
import entidades.Producto;
import interfaces.ProductoInterface;

public class ProductoModel implements ProductoInterface  {

	@Override
	public int createProducto(Producto producto) {
		  int value = 0;
		    Connection cn = null;
		    PreparedStatement psm = null;

		    try {
		        cn = SqlServerConexion.getConexion();
		        String sql = "INSERT INTO Producto (descripcion, umedida, precio, stock)  VALUES (?, ?, ?,?)";
		        psm = cn.prepareStatement(sql);

		        psm.setString(1, producto.getDescripcion());
		        psm.setString(2, producto.getUmedida());
		        psm.setDouble(3, producto.getPrecio());
		        psm.setInt(4, producto.getStock());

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
	public List<Producto> listProducto() {
		
		 List<Producto> lista = new ArrayList<>();
		    Connection cn = null;
		    PreparedStatement psm = null;
		    ResultSet rs = null;

		    try {
		        cn = SqlServerConexion.getConexion();
		        String sql = "SELECT * FROM Producto";
		        psm = cn.prepareStatement(sql);
		        rs = psm.executeQuery();

		        while (rs.next()) {
		            Producto producto = new Producto();
		            producto.setIdproducto(rs.getInt("idproducto"));
		            producto.setDescripcion(rs.getString("descripcion"));
		            producto.setUmedida(rs.getString("umedida"));
		            producto.setPrecio(rs.getDouble("precio"));
		            producto.setStock(rs.getInt("stock"));

		            lista.add(producto);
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
	public int actualizarProducto(Producto producto) {
	    int value = 0;
	    Connection cn = null;
	    PreparedStatement psm = null;

	    try {
	        cn = SqlServerConexion.getConexion();
	        String sql = "UPDATE Producto SET descripcion = ?, umedida = ?, precio = ?, stock = ? WHERE idproducto = ?";
	        psm = cn.prepareStatement(sql);

	        // Asignar los valores al PreparedStatement
	        psm.setString(1, producto.getDescripcion());
	        psm.setString(2, producto.getUmedida());
	        psm.setDouble(3, producto.getPrecio());
	        psm.setInt(4, producto.getStock());
	        psm.setInt(5, producto.getIdproducto());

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
	public int eliminarProducto(int id) {
	    int value = 0;
	    Connection cn = null;
	    PreparedStatement psm = null;

	    try {
	        cn = SqlServerConexion.getConexion();
	        String sql = "DELETE FROM Producto WHERE idproducto = ?";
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
	public int suma(int a, int b) {
		// TODO Auto-generated method stub
		int sum=0;
		
		sum=a+b;
		
		return sum;
	}

	@Override
	public Producto obtenerPorId(int id) {
	    Producto producto = null;
	    Connection cn = null;
	    PreparedStatement psm = null;
	    ResultSet rs = null;

	    try {
	        cn = SqlServerConexion.getConexion();
	        String sql = "SELECT * FROM Producto WHERE idproducto = ?";
	        psm = cn.prepareStatement(sql);
	        psm.setInt(1, id);
	        rs = psm.executeQuery();

	        if (rs.next()) {
	            producto = new Producto();
	            producto.setIdproducto(rs.getInt("idproducto"));
	            producto.setDescripcion(rs.getString("descripcion"));
	            producto.setUmedida(rs.getString("umedida"));
	            producto.setPrecio(rs.getDouble("precio"));
	            producto.setStock(rs.getInt("stock"));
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

	    return producto;
	}


}
