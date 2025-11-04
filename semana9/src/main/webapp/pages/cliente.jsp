<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"
    import="entidades.Cliente, java.util.List" %>

<%@include file="/includes/header.jsp"%>
<%@include file="/includes/menu.jsp"%>

<main class="container py-5" style="max-width: 1100px;">

    <!-- TÍTULO -->
    <h1 class="text-center mb-4 text-primary fw-bold">
        <i class="fa fa-cubes"></i> Gestión de Clientes
    </h1>

    <!-- BLOQUE FORMULARIO -->
    <%
        Cliente clienteEditar = (Cliente) request.getAttribute("clienteEditar");
    
    %>

    <div class="card shadow-sm border-0 mb-5">
        <div class="card-header bg-primary text-white text-center fw-semibold">
            <%= (clienteEditar != null) ? "Editar Cliente" : "Registrar Cliente" %>
        </div>

        <div class="card-body px-4">
            <form action="/semana9/ClienteServlet" method="post" class="row g-3 needs-validation" novalidate>
                <input type="hidden" name="id"
                    value="<%= (clienteEditar != null) ? clienteEditar.getIdCliente() : "" %>">

                <div class="col-md-12">
                    <label for="descripcion" class="form-label fw-semibold">Descripción *</label>
                    <input id="descripcion" name="descri" type="text" class="form-control"
                        placeholder="Ej. Arroz extra"
                        value="<%= (clienteEditar != null) ? clienteEditar.getNombrecliente() : "" %>"
                        required>
                </div>

                
                <div class="col-12 text-center mt-3">
                    <button type="submit" class="btn btn-success px-4" name="accion"
                        value="<%= (clienteEditar != null) ? "actualizar" : "guardar" %>">
                        <i class="fa <%= (clienteEditar != null) ? "fa-refresh" : "fa-save" %>"></i>
                        <%= (clienteEditar != null) ? "Actualizar" : "Guardar" %>
                    </button>

                    <button type="reset" class="btn btn-outline-secondary px-4 ms-2">
                        <i class="fa fa-eraser"></i> Limpiar
                    </button>
                </div>
            </form>
        </div>
    </div>

    <!-- LISTA DE PRODUCTOS -->
    <div class="card border-0 shadow-sm mb-5">
        <div class="card-header bg-dark text-white text-center fw-semibold">
            <i class="fa fa-list"></i> Lista de Clientes
        </div>
        <div class="card-body table-responsive">
            <table class="table table-hover align-middle text-center mb-0">
                <thead class="table-primary text-white">
                    <tr>
                        <th>ID</th>
                        <th>Descripción</th>
                       
                        <th>Acciones</th>
                    </tr>
                </thead>
                <tbody>
                    <%
                        List<Cliente> lista = (List<Cliente>) request.getAttribute("listaClientes");
                        if (lista != null && !lista.isEmpty()) {
                            for (Cliente p : lista) {
                    %>
                    <tr>
                        <td><%= p.getIdCliente() %></td>
                        <td><%= p.getNombrecliente() %></td>
                        
                        <td>
                            <form action="/semana9/ClienteServlet" method="get" class="d-inline">
                                <input type="hidden" name="id" value="<%= p.getIdCliente() %>">
                                <button type="submit" name="accion" value="editar" class="btn btn-warning btn-sm me-1">
                                    <i class="fa fa-pencil"></i>
                                </button>
                            </form>
                            <a href="/semana9/ClienteServlet?accion=eliminar&id=<%= p.getIdCliente() %>"
                                class="btn btn-danger btn-sm"
                                onclick="return confirm('¿Seguro que deseas eliminar este cliente?');">
                                <i class="fa fa-trash"></i>
                            </a>
                        </td>
                    </tr>
                    <%  }
                        } else { %>
                    <tr>
                        <td colspan="6" class="text-muted">No hay clientes registrados.</td>
                    </tr>
                    <% } %>
                </tbody>
            </table>
        </div>
    </div>

    <!-- TARJETAS INFORMATIVAS -->
    <div class="row g-4 justify-content-center">
        <div class="col-md-4">
            <div class="card text-center border-0 shadow-sm">
                <div class="card-body">
                    <h5 class="card-title text-primary"><i class="fa fa-bar-chart"></i> Stock actual</h5>
                    <p class="card-text">Consulta y gestiona los niveles de inventario de tus clientes.</p>
                    <a href="#" class="btn btn-outline-primary btn-sm">Ver detalles</a>
                </div>
            </div>
        </div>
        <div class="col-md-4">
            <div class="card text-center border-0 shadow-sm">
                <div class="card-body">
                    <h5 class="card-title text-success"><i class="fa fa-plus-circle"></i> Nuevo cliente</h5>
                    <p class="card-text">Agrega clientes fácilmente con el formulario superior.</p>
                    <a href="#" class="btn btn-outline-success btn-sm">Agregar</a>
                </div>
            </div>
        </div>
    </div>

</main>

<%@include file="/includes/footer.jsp"%>
