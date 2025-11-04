<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"
    import="entidades.Producto, java.util.List" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="ISO-8859-1">
    <title>Gestión de Productos</title>

    <%-- Font Awesome (iconos) --%>
    <link rel="stylesheet"
          href="https://maxcdn.bootstrapcdn.com/font-awesome/4.7.0/css/font-awesome.min.css">

    <%-- Bootstrap (estilos) --%>
    <link rel="stylesheet"
          href="https://stackpath.bootstrapcdn.com/bootstrap/4.4.1/css/bootstrap.min.css">
</head>

<body class="bg-light">

    <div class="container mt-5">
        <h1 class="text-center mb-4"><i class="fa fa-cubes"></i> Gestión de Productos</h1>

        <%-- BLOQUE FORMULARIO --%>
        <%
            Producto productoEditar = (Producto) request.getAttribute("productoEditar");
        %>

        <div class="card mb-5">
            <div class="card-header bg-primary text-white">
                <%= (productoEditar != null) ? "Editar Producto" : "Registrar Producto" %>
            </div>

            <div class="card-body">
                <form action="/semana3/ProductoServlet3" method="post">
                    <input type="hidden" name="id"
                           value="<%= (productoEditar != null) ? productoEditar.getIdproducto() : "" %>">

                    <div class="form-row">
                        <div class="form-group col-md-6">
                            <label for="descripcion">Descripción *</label>
                            <input id="descripcion" name="descri" type="text" class="form-control"
                                   placeholder="Ej. Arroz extra"
                                   value="<%= (productoEditar != null) ? productoEditar.getDescripcion() : "" %>"
                                   required>
                        </div>

                        <div class="form-group col-md-3">
                            <label for="unidad">Unidad de medida *</label>
                            <select id="unidad" name="unidad" class="form-control" required>
                                <option value="">-- Seleccione --</option>
                                <option value="Kg" <%= (productoEditar != null && "Kg".equals(productoEditar.getUmedida())) ? "selected" : "" %>>Kilogramo (Kg)</option>
                                <option value="L" <%= (productoEditar != null && "L".equals(productoEditar.getUmedida())) ? "selected" : "" %>>Litro (L)</option>
                                <option value="Und" <%= (productoEditar != null && "Und".equals(productoEditar.getUmedida())) ? "selected" : "" %>>Unidad (Und)</option>
                                <option value="Caja" <%= (productoEditar != null && "Caja".equals(productoEditar.getUmedida())) ? "selected" : "" %>>Caja</option>
                            </select>
                        </div>

                        <div class="form-group col-md-3">
                            <label for="precio">Precio *</label>
                            <input id="precio" name="precio" type="number" step="0.01" min="0"
                                   class="form-control" placeholder="0.00"
                                   value="<%= (productoEditar != null) ? productoEditar.getPrecio() : "" %>" required>
                        </div>
                    </div>

                    <div class="form-row">
                        <div class="form-group col-md-3">
                            <label for="stock">Stock *</label>
                            <input id="stock" name="stock" type="number" min="0" class="form-control"
                                   placeholder="0"
                                   value="<%= (productoEditar != null) ? productoEditar.getStock() : "" %>"
                                   required>
                        </div>
                    </div>

                    <div class="text-center">
                        <button type="submit" class="btn btn-success mr-2" name="accion"
                                value="<%= (productoEditar != null) ? "actualizar" : "guardar" %>">
                            <i class="fa <%= (productoEditar != null) ? "fa-refresh" : "fa-save" %>"></i>
                            <%= (productoEditar != null) ? "Actualizar" : "Guardar" %>
                        </button>

                        <button type="reset" class="btn btn-outline-primary">
                            <i class="fa fa-eraser"></i> Limpiar
                        </button>
                    </div>
                </form>
            </div>
        </div>

        <%-- LISTA DE PRODUCTOS --%>
        <h2 class="text-center mb-3"><i class="fa fa-list"></i> Lista de Productos</h2>

        <div class="table-responsive">
            <table class="table table-bordered table-hover table-striped bg-white">
                <thead class="thead-dark">
                    <tr>
                        <th>ID</th>
                        <th>Descripción</th>
                        <th>Unidad</th>
                        <th>Precio</th>
                        <th>Stock</th>
                        <th class="text-center">Acciones</th>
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
                        <td class="text-center">
                            <form action="/semana3/ProductoServlet3" method="get" class="d-inline">
                                <input type="hidden" name="id" value="<%= p.getIdproducto() %>">
                                <button type="submit" name="accion" value="editar" class="btn btn-warning btn-sm">
                                    <i class="fa fa-pencil"></i> Editar
                                </button>
                            </form>
                            <a href="/semana3/ProductoServlet3?accion=eliminar&id=<%= p.getIdproducto() %>"
                               class="btn btn-danger btn-sm"
                               onclick="return confirm('¿Seguro que deseas eliminar este producto?');">
                                <i class="fa fa-trash"></i> Eliminar
                            </a>
                        </td>
                    </tr>
                <%  }
                    } else { %>
                    <tr>
                        <td colspan="6" class="text-center text-muted">No hay productos registrados.</td>
                    </tr>
                <% } %>
                </tbody>
            </table>
        </div>
        
        
   <div class="row">
  <div class="col-sm-4 mb-3 mb-sm-0">
    <div class="card">
      <div class="card-body">
        <h5 class="card-title">Special title treatment</h5>
        <p class="card-text">With supporting text below as a natural lead-in to additional content.</p>
        <a href="#" class="btn btn-primary">Go somewhere</a>
      </div>
    </div>
  </div>
  <div class="col-sm-4">
    <div class="card">
      <div class="card-body">
        <h5 class="card-title">Special title treatment</h5>
        <p class="card-text">With supporting text below as a natural lead-in to additional content.</p>
        <a href="#" class="btn btn-primary">Go somewhere</a>
      </div>
    </div>
  </div>
  <div class="col-sm-4">
    <div class="card">
      <div class="card-body">
        <h5 class="card-title">Special title treatment</h5>
        <p class="card-text">With supporting text below as a natural lead-in to additional content.</p>
        <a href="#" class="btn btn-primary">Go somewhere</a>
      </div>
    </div>
  </div>
</div>
        
    </div>
    
    
    

    <%-- Bootstrap Scripts --%>
    <script src="https://code.jquery.com/jquery-3.4.1.slim.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/popper.js@1.16.0/dist/umd/popper.min.js"></script>
    <script src="https://stackpath.bootstrapcdn.com/bootstrap/4.4.1/js/bootstrap.min.js"></script>
</body>
</html>
