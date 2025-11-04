<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"
    import="entidades.Producto, java.util.List" %>

<%@include file="/includes/header.jsp"%>
<%@include file="/includes/menu.jsp"%>

<main class="container py-5" style="max-width: 1100px;">

    <!-- TÍTULO -->
    <h1 class="text-center mb-4 text-primary fw-bold">
        <i class="fa fa-cubes"></i> Gestión de Productos
    </h1>

    <!-- BLOQUE FORMULARIO -->
    <%
        Producto productoEditar = (Producto) request.getAttribute("productoEditar");
    
    %>

    <div class="card shadow-sm border-0 mb-5">
        <div class="card-header bg-primary text-white text-center fw-semibold">
            <%= (productoEditar != null) ? "Editar Producto" : "Registrar Producto" %>
        </div>

        <div class="card-body px-4">
            <form action="/semana9/ProductoServlet3" method="post" class="row g-3 needs-validation" novalidate>
                <input type="hidden" name="id"
                    value="<%= (productoEditar != null) ? productoEditar.getIdproducto() : "" %>">

                <div class="col-md-12">
                    <label for="descripcion" class="form-label fw-semibold">Descripción *</label>
                    <input id="descripcion" name="descri" type="text" class="form-control"
                        placeholder="Ej. Arroz extra"
                        value="<%= (productoEditar != null) ? productoEditar.getDescripcion() : "" %>"
                        required>
                </div>

                <div class="col-md-4">
                    <label for="unidad" class="form-label fw-semibold">Unidad de medida *</label>
                    <select id="unidad" name="unidad" class="form-select" required>
                        <option value="">-- Seleccione --</option>
                        <option value="Kg" <%= (productoEditar != null && "Kg".equals(productoEditar.getUmedida())) ? "selected" : "" %>>Kilogramo (Kg)</option>
                        <option value="L" <%= (productoEditar != null && "L".equals(productoEditar.getUmedida())) ? "selected" : "" %>>Litro (L)</option>
                        <option value="Und" <%= (productoEditar != null && "Und".equals(productoEditar.getUmedida())) ? "selected" : "" %>>Unidad (Und)</option>
                        <option value="Caja" <%= (productoEditar != null && "Caja".equals(productoEditar.getUmedida())) ? "selected" : "" %>>Caja</option>
                    </select>
                </div>

                <div class="col-md-4">
                    <label for="precio" class="form-label fw-semibold">Precio *</label>
                    <input id="precio" name="precio" type="number" step="0.01" min="0"
                        class="form-control" placeholder="0.00"
                        value="<%= (productoEditar != null) ? productoEditar.getPrecio() : "" %>"
                        required>
                </div>

                <div class="col-md-4">
                    <label for="stock" class="form-label fw-semibold">Stock *</label>
                    <input id="stock" name="stock" type="number" min="0"
                        class="form-control" placeholder="0"
                        value="<%= (productoEditar != null) ? productoEditar.getStock() : "" %>"
                        required>
                </div>

                <div class="col-12 text-center mt-3">
                    <button type="submit" class="btn btn-success px-4" name="accion"
                        value="<%= (productoEditar != null) ? "actualizar" : "guardar" %>">
                        <i class="fa <%= (productoEditar != null) ? "fa-refresh" : "fa-save" %>"></i>
                        <%= (productoEditar != null) ? "Actualizar" : "Guardar" %>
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
            <i class="fa fa-list"></i> Lista de Productos
        </div>
        <div class="card-body table-responsive">
            <table class="table table-hover align-middle text-center mb-0">
                <thead class="table-primary text-white">
                    <tr>
                        <th>ID</th>
                        <th>Descripción</th>
                        <th>Unidad</th>
                        <th>Precio</th>
                        <th>Stock</th>
                        <th>Acciones</th>
                    </tr>
                </thead>
                <tbody>
                    <%
                        List<Producto> lista = (List<Producto>) request.getAttribute("listaProductos");
                        if (lista != null && !lista.isEmpty()) {
                            for (Producto p : lista) {
                    %>
                    <tr>
                        <td><%= p.getIdproducto() %></td>
                        <td><%= p.getDescripcion() %></td>
                        <td><%= p.getUmedida() %></td>
                        <td>S/ <%= p.getPrecio() %></td>
                        <td><%= p.getStock() %></td>
                        <td>
                            <form action="/semana3/ProductoServlet3" method="get" class="d-inline">
                                <input type="hidden" name="id" value="<%= p.getIdproducto() %>">
                                <button type="submit" name="accion" value="editar" class="btn btn-warning btn-sm me-1">
                                    <i class="fa fa-pencil"></i>
                                </button>
                            </form>
                            <a href="/semana3/ProductoServlet3?accion=eliminar&id=<%= p.getIdproducto() %>"
                                class="btn btn-danger btn-sm"
                                onclick="return confirm('¿Seguro que deseas eliminar este producto?');">
                                <i class="fa fa-trash"></i>
                            </a>
                        </td>
                    </tr>
                    <%  }
                        } else { %>
                    <tr>
                        <td colspan="6" class="text-muted">No hay productos registrados.</td>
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
                    <p class="card-text">Consulta y gestiona los niveles de inventario de tus productos.</p>
                    <a href="#" class="btn btn-outline-primary btn-sm">Ver detalles</a>
                </div>
            </div>
        </div>
        <div class="col-md-4">
            <div class="card text-center border-0 shadow-sm">
                <div class="card-body">
                    <h5 class="card-title text-success"><i class="fa fa-plus-circle"></i> Nuevo producto</h5>
                    <p class="card-text">Agrega productos fácilmente con el formulario superior.</p>
                    <a href="#" class="btn btn-outline-success btn-sm">Agregar</a>
                </div>
            </div>
        </div>
    </div>

</main>

<%@include file="/includes/footer.jsp"%>
