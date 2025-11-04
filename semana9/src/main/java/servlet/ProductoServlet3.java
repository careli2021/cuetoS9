package servlet;

import java.io.IOException;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import entidades.Producto;
import modelo.ProductoModel;

/**
 * Servlet implementation class ProductoServlet3
 */
@WebServlet("/ProductoServlet3")
public class ProductoServlet3 extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public ProductoServlet3() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		 String accion = request.getParameter("accion");
		 ProductoModel objmod = new ProductoModel();
		
		 if (accion == null) {
			    accion = "listar"; 
			}
		 
		 switch(accion)
		 {
		 case "guardar":
			 String descripcion = request.getParameter("descri");
				String umedida = request.getParameter("unidad");
				double precio = Double.parseDouble( request.getParameter("precio"));
				int stock = Integer.parseInt(request.getParameter("stock"));
				 
				Producto objpro = new Producto();
			      
			      objpro.setUmedida(umedida);
			      objpro.setDescripcion(descripcion);
			      objpro.setPrecio(precio);
			      objpro.setStock(stock);
			     	     
			    int  resp= objmod.createProducto(objpro);
			 
		break;	 
		 case "eliminar":
			 int idEliminar = Integer.parseInt(request.getParameter("id")); 
			 int resp2 = objmod.eliminarProducto(idEliminar);
		
		break;
		case "editar" :
			int id = Integer.parseInt(request.getParameter("id")); 
			
		Producto objalueditar  = objmod.obtenerPorId(id);
		 request.setAttribute("listaProductos", objmod.listProducto());
		request.setAttribute("productoEditar", objalueditar);
		 request.getRequestDispatcher("/jsp/RegistroProducto.jsp").forward(request, response);
		
		break;	
		case "actualizar" :
			
			 try {
                 int ida = Integer.parseInt(request.getParameter("id"));
                 String descripciona = request.getParameter("descri");
                 String unidada = request.getParameter("unidad");
                 double precioa = Double.parseDouble(request.getParameter("precio"));
                 int stocka = Integer.parseInt(request.getParameter("stock"));

                 Producto p = new Producto();
                 p.setIdproducto(ida);
                 p.setDescripcion(descripciona);
                 p.setUmedida(unidada);
                 p.setPrecio(precioa);
                 p.setStock(stocka);

                 int result = objmod.actualizarProducto(p);

                 if (result > 0) {
                     System.out.println("Producto actualizado correctamente");
                 } else {
                     System.out.println("No se actualizó ningún producto (ID no encontrado)");
                 }

                // response.sendRedirect("ProductoServlet3?accion=listar");

             } catch (Exception e) {
                 e.printStackTrace();
                 response.getWriter().println("Error al actualizar: " + e.getMessage());
             }
             break;
		
		 }
		 
	    List<Producto> lista = objmod.listProducto();
        request.setAttribute("listaProductos", lista);

        // Enviar al JSP
        request.getRequestDispatcher("/pages/productos.jsp").forward(request, response);
	    
	    //response.getWriter().append("Served at: "+resp).append(request.getContextPath());
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		doGet(request, response);
	}

}
