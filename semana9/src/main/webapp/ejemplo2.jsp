<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Panel JSP con Sidebar</title>

<!-- Bootstrap 5 -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
<!-- Íconos Bootstrap -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css" rel="stylesheet">

</head>
<body class="d-flex flex-column vh-100 overflow-hidden">
  <!-- HEADER -->
  <header class="d-flex justify-content-between align-items-center px-3 py-2 bg-light border-bottom">
    <div class="d-flex align-items-center">
      <button class="btn btn-outline-dark me-3" id="toggleSidebar">
        <i class="bi bi-list fs-4"></i>
      </button>
      <h1 class="h5 fw-bold mb-0">Mi Aplicación Web Cueto 2025555555555</h1>
    </div>
  </header>
  
  
  <!-- CONTENEDOR PRINCIPAL -->
<div class="container-fluid flex-grow-1 ">
<div class="row flex-nowrap overflow-hidden">


    <!-- SIDEBAR -->
    <nav id="sidebar" class="col-auto col-md-3 col-xl-2 bg-dark text-white d-flex flex-column align-items-start min-vh-100 transition">
      
      <!-- Logo -->
      <a href="../index.jsp" class="d-flex align-items-center text-white text-decoration-none w-100 p-3 border-bottom">
        <i class="bi bi-speedometer2 fs-4 me-2"></i>
        <span class="fs-5 fw-semibold">Panel Admin</span>
      </a>

      <!-- Perfil -->
      <div class="text-center w-100 p-3 border-bottom">
        <img src="https://cdn-icons-png.flaticon.com/512/3135/3135715.png" class="rounded-circle mb-2" width="70" height="70" alt="User">
        <div>Alexander Pierce</div>
        <small class="text-secondary">Administrador</small>
      </div>

      <!-- Buscador -->
      <form class="p-3 w-100">
        <div class="input-group input-group-sm">
          <input type="text" class="form-control" placeholder="Buscar...">
          <button class="btn btn-outline-light" type="button"><i class="bi bi-search"></i></button>
        </div>
      </form>

      <!-- Menú -->
      <ul class="nav nav-pills flex-column mb-auto w-100 px-2">
        <li class="nav-item">
          <a href="#" class="nav-link text-white active"><i class="bi bi-house-door me-2"></i> Dashboard</a>
        </li>

        <li>
          <a class="nav-link text-white" data-bs-toggle="collapse" href="#submenu1" role="button" aria-expanded="false">
            <i class="bi bi-grid me-2"></i> Módulos <i class="bi bi-chevron-down float-end"></i>
          </a>
          <div class="collapse" id="submenu1">
            <ul class="list-unstyled fw-normal pb-1 small">
              <li><a href="/semana9/pages/inicio.jsp" class="nav-link text-white ps-4">Inicio</a></li>
              <li><a href="/semana9/pages/productos.jsp" class="nav-link text-white ps-4">Productos</a></li>
              <li><a href="/semana9/pages/contacto.jsp" class="nav-link text-white ps-4">Contacto</a></li>
            </ul>
          </div>
        </li>

        <li>
          <a href="#" class="nav-link text-white"><i class="bi bi-bar-chart me-2"></i> Reportes</a>
        </li>

        <li>
          <a href="#" class="nav-link text-white"><i class="bi bi-gear me-2"></i> Configuración</a>
        </li>
      </ul>
    </nav>
    
    <!-- CONTENIDO -->
    <main class="col py-4">
      <div class="container">
        <h1>Hola mundo</h1>
        <p class="lead">Este es un ejemplo de JSP con menú lateral tipo AdminLTE y botón hamburguesa funcional.</p>
      </div>
    </main>
    
    </div>
</div>

<!-- FOOTER -->
<footer class="bg-dark text-white text-center py-3 mt-auto">
  <p class="mb-0">© 20255555555 Derechos reservados</p>
</footer>

<!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

<!-- Script para el botón hamburguesa -->
<script>
  const toggleBtn = document.getElementById('toggleSidebar');
  const sidebar = document.getElementById('sidebar');

  toggleBtn.addEventListener('click', () => {
    sidebar.classList.toggle('d-none');
  });
</script>

</body>
</html>
    
    
  
  