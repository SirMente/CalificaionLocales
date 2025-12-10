<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%
    // Lógica para el Navbar (Asumimos que está aquí o en un Tag File)
    HttpSession currentSession = request.getSession(false);
    boolean usuarioLogeado = (currentSession != null && currentSession.getAttribute("usuarioLogeado") != null);
    String rolUsuario = usuarioLogeado ? (String) currentSession.getAttribute("rolUsuario") : "";
    String nombreUsuario = usuarioLogeado ? (String) currentSession.getAttribute("nombreUsuario") : "";
%>

<!DOCTYPE html>
<html lang="es">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Nuevo Local | Panel Admin</title>

        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
        <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css" rel="stylesheet">
        <link href="https://fonts.googleapis.com/css2?family=Montserrat:wght@600;800&family=Open+Sans:wght@400;600&display=swap" rel="stylesheet">

        <style>
            /* Estilos heredados de index.jsp */
            body {
                font-family: 'Open Sans', sans-serif;
                background-color: #f9fafc;
                color: #333;
                min-height: 100vh;
                display: flex;
                flex-direction: column;
            }
            /* NAVBAR */
            .navbar {
                background-color: #212529;
            }
            .navbar .navbar-brand {
                color: #4CAF50;
                font-family: 'Montserrat', sans-serif;
                font-weight: 700;
                font-size: 28px;
            }
            .navbar .nav-link {
                color: white !important;
                margin-right: 15px;
                transition: color 0.3s;
            }
            .navbar .nav-link:hover {
                color: #4CAF50 !important;
            }

            /* Contenedor principal para empujar el footer */
            .main-content {
                flex: 1;
            }

            /* Footer */
            footer {
                background-color: #212529;
                color: #bbb;
                text-align: center;
                padding: 30px 10px;
                margin-top: auto; /* Esto empuja el footer hacia abajo */
            }
        </style>
    </head>

    <body>

        <nav class="navbar navbar-expand-lg navbar-dark sticky-top">
            <div class="container">
                <a class="navbar-brand" href="<%= request.getContextPath()%>/index.jsp">CalificaL</a>
                <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
                    <span class="navbar-toggler-icon"></span>
                </button>

                <div class="collapse navbar-collapse justify-content-end" id="navbarNav">
                    <ul class="navbar-nav align-items-lg-center">
                        <li class="nav-item"><a class="nav-link" href="<%= request.getContextPath()%>/index.jsp">Inicio</a></li>
                        <li class="nav-item"><a class="nav-link" href="<%= request.getContextPath()%>/locales?action=list">Explorar Locales</a></li>

                        <% if (usuarioLogeado) {%>
                        <li class="nav-item"><a class="nav-link" href="#">Hola, <%= nombreUsuario%></a></li>

                        <% if ("administrador".equals(rolUsuario)) {%>
                        <li class="nav-item">
                            <a class="nav-link text-warning fw-bold" href="<%= request.getContextPath()%>/admin/dashboard">
                                <i class="bi bi-gear-fill"></i> Dashboard
                            </a>
                        </li>
                        <li class="nav-item ms-lg-3">
                            <a class="btn btn-success active" href="<%= request.getContextPath()%>/admin/local">
                                <i class="bi bi-plus-circle-fill"></i> Agregar Local
                            </a>
                        </li>
                        <% }%>

                        <li class="nav-item"><a class="nav-link" href="<%= request.getContextPath()%>/LogoutServlet">Cerrar Sesión</a></li>
                            <% } else {%>
                        <li class="nav-item"><a class="nav-link" href="<%= request.getContextPath()%>/login.jsp">Iniciar Sesión</a></li>
                        <li class="nav-item"><a class="nav-link" href="<%= request.getContextPath()%>/registro.jsp">Registrarse</a></li>
                            <% }%>
                    </ul>
                </div>
            </div>
        </nav>

        <div class="container mt-5 mb-5">
            <div class="card shadow-lg border-0 p-4">
                <div class="card-body">
                    <h2 class="card-title text-success mb-4">
                        <i class="bi bi-shop"></i> 
                        <c:choose>
                            <c:when test="${modo eq 'editar'}">Editar Local: ${local.nombre}</c:when>
                            <c:otherwise>Registro de Nuevo Local</c:otherwise>
                        </c:choose>
                    </h2>
                    <hr>

                    <c:if test="${not empty requestScope.error}">
                        <div class="alert alert-danger" role="alert">
                            <strong>Error:</strong> ${requestScope.error}
                        </div>
                    </c:if>

                    <form action="${pageContext.request.contextPath}/admin/local" method="POST" enctype="multipart/form-data">

                        <c:if test="${modo eq 'editar'}">
                            <input type="hidden" name="id" value="${local.id}">
                        </c:if>

                        <div class="row">
                            <div class="col-md-6 mb-3">
                                <label for="nombre" class="form-label">Nombre del Local</label>
                                <input type="text" class="form-control" id="nombre" name="nombre" 
                                       value="<c:out value="${local.nombre}"/>" required>
                            </div>
                            <div class="col-md-6 mb-3">
                                <label for="direccion" class="form-label">Dirección</label>
                                <input type="text" class="form-control" id="direccion" name="direccion" 
                                       value="<c:out value="${local.direccion}"/>" required>
                            </div>
                        </div>

                        <div class="mb-3">
                            <label for="categoria" class="form-label">Categoría</label>
                            <select class="form-select" id="categoria" name="categoria" required>
                                <option value="">Seleccione una categoría</option>

                                <option value="Restaurante" <c:if test="${local.categoria eq 'Restaurante'}">selected</c:if>>Restaurante</option>
                                <option value="Cafe" <c:if test="${local.categoria eq 'Cafe'}">selected</c:if>>Café</option>
                                <option value="Bar" <c:if test="${local.categoria eq 'Bar'}">selected</c:if>>Bar</option>
                                <option value="Tienda" <c:if test="${local.categoria eq 'Tienda'}">selected</c:if>>Tienda</option>
                                </select>
                            </div>

                            <div class="mb-3">
                                <label for="imagen" class="form-label">Imagen del Local</label>
                                <input type="file" class="form-control" id="imagen" name="imagen" accept="image/*">
                                <div class="form-text">Solo si deseas cambiar la imagen existente.</div>

                            <c:if test="${modo eq 'editar' && not empty local.rutaImagen}">
                                <div class="mt-2">
                                    <small>Imagen actual:</small><br>
                                    <img src="${pageContext.request.contextPath}/${local.rutaImagen}" 
                                         alt="Imagen actual" style="width: 100px; height: 100px; object-fit: cover;">
                                </div>
                            </c:if>
                        </div>

                        <div class="mb-3">
                            <label for="descripcion" class="form-label">Descripción</label>
                            <textarea class="form-control" id="descripcion" name="descripcion" rows="4" required><c:out value="${local.descripcion}"/></textarea>
                        </div>

                        <div class="row">
                            <div class="col-md-6 mb-3">
                                <label for="precioEstimado" class="form-label">Precio Promedio (S/.)</label>
                                <input type="number" step="0.01" class="form-control" id="precioEstimado" name="precioEstimado" 
                                       value="<c:out value="${local.precioEstimado}"/>" required min="1">
                            </div>
                            <div class="col-md-6 mb-3">
                                <label for="descuentoPorcentaje" class="form-label">Descuento (%)</label>
                                <input type="number" class="form-control" id="descuentoPorcentaje" name="descuentoPorcentaje" 
                                       value="<c:out value="${local.descuentoPorcentaje}"/>" required min="0" max="100">
                            </div>
                        </div>

                        <button type="submit" class="btn btn-primary">
                            <c:if test="${modo eq 'editar'}">Guardar Cambios</c:if>
                            <c:if test="${modo eq 'agregar'}">Registrar Local</c:if>
                            </button>
                            <a href="${pageContext.request.contextPath}/admin/dashboard" class="btn btn-secondary">Cancelar</a>
                    </form>
                </div>
            </div>
        </div>

        <footer>
            <p>&copy; 2025 CalificaLocales. Todos los derechos reservados.</p>
            <p>UTP – Proyecto para Arequipa</p>
        </footer>

        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
    </body>
</html>