package servlet;

import java.io.IOException;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import entidades.Cliente;
import modelo.ClienteModel;

/**
 * Servlet implementation class ClienteServlet
 */
@WebServlet("/ClienteServlet")
public class ClienteServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public ClienteServlet() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
				 String accion = request.getParameter("accion");
				 ClienteModel objmod = new ClienteModel();
				
				 if (accion == null) {
					    accion = "listar"; 
					}
				 
				 switch(accion)
				 {
				 case "guardar":
					 String nombrecli = request.getParameter("descri");
		
					 
						Cliente objcli = new Cliente();
	      				      
						objcli.setNombrecliente(nombrecli);
					      	     
					    int  resp= objmod.createCliente(objcli);
					 
				break;	 
				 case "eliminar":
					 int idEliminar = Integer.parseInt(request.getParameter("id")); 
					 int resp2 = objmod.eliminarCliente(idEliminar);
				
				break;
				case "editar" :
					int id = Integer.parseInt(request.getParameter("id")); 
					
				Cliente objalueditar  = objmod.obtenerPorId(id);
				 request.setAttribute("listaClientes", objmod.listCliente());
				request.setAttribute("productoEditar", objalueditar);
				 request.getRequestDispatcher("/jsp/RegistroCliente.jsp").forward(request, response);
				
				break;	
				case "actualizar" :
					
					 try {
		                 int ida = Integer.parseInt(request.getParameter("id"));
		                 String descripciona = request.getParameter("descri");
		                 

		                 Cliente p = new Cliente();
		                 p.setIdCliente(ida);
		                 p.setNombrecliente(descripciona);
		                

		                 int result = objmod.actualizarCliente(p);

		                 if (result > 0) {
		                     System.out.println("Cliente actualizado correctamente");
		                 } else {
		                     System.out.println("No se actualizó ningún producto (ID no encontrado)");
		                 }

		                // response.sendRedirect("ClienteServlet3?accion=listar");

		             } catch (Exception e) {
		                 e.printStackTrace();
		                 response.getWriter().println("Error al actualizar: " + e.getMessage());
		             }
		             break;
				
				 }
				 
			    List<Cliente> lista = objmod.listCliente();
		        request.setAttribute("listaClientes", lista);

		        // Enviar al JSP
		        request.getRequestDispatcher("/pages/cliente.jsp").forward(request, response);
			    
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
