<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="es">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">

        <%
            // Scriptlet JSP necesario para el Navbar (MANTENIDO DEL INDEX)
            HttpSession currentSession = request.getSession(false);
            boolean usuarioLogeado = (currentSession != null && currentSession.getAttribute("usuarioLogeado") != null);
            String rolUsuario = usuarioLogeado ? (String) currentSession.getAttribute("rolUsuario") : "";
            String nombreUsuario = usuarioLogeado ? (String) currentSession.getAttribute("nombreUsuario") : "";
        %>

        <title>Mi Perfil - CalificaLocales</title>

        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
        <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css" rel="stylesheet">
        <link href="https://fonts.googleapis.com/css2?family=Montserrat:wght@600;800&family=Open+Sans:wght@400;600&display=swap" rel="stylesheet">

        <style>
            /* --- ESTILOS GENERALES DEL INDEX (MANTENIDOS) --- */
            body {
                font-family: 'Open Sans', sans-serif;
                background-color: #f9fafc;
                color: #333;
            }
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

            /* --- ESTILOS ESPECÍFICOS DEL PERFIL --- */
            .content-section {
                padding: 60px 0;
                min-height: calc(100vh - 150px);
            }
            .profile-header {
                background-color: #f1f8e9;
                color: #212529;
                padding: 30px;
                border-radius: 8px 8px 0 0;
            }
            .text-green {
                color: #4CAF50 !important;
            }
            .btn-green {
                background-color: #4CAF50;
                border-color: #4CAF50;
                color: white;
            }
            .btn-green:hover {
                background-color: #409244;
                border-color: #409244;
                color: white;
            }
            .bg-green {
                background-color: #4CAF50 !important;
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
                        <li class="nav-item"><a class="nav-link" href="<%= request.getContextPath()%>/LocalController?action=list">Explorar Locales</a></li>

                        <% if (usuarioLogeado) {%>

                        <li class="nav-item">
                            <a class="nav-link active fw-bold" aria-current="page" href="<%= request.getContextPath()%>/perfil">
                                <i class="bi bi-person-circle me-1"></i> Hola, <%= nombreUsuario%>
                            </a>
                        </li>

                        <% if ("administrador".equals(rolUsuario)) {%>
                        <li class="nav-item">
                            <a class="nav-link text-warning fw-bold" href="<%= request.getContextPath()%>/admin/dashboard">
                                <i class="bi bi-gear-fill"></i> Dashboard
                            </a>
                        </li>
                        <li class="nav-item ms-lg-3">
                            <a class="btn btn-success" href="<%= request.getContextPath()%>/admin/local?action=add">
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

        <section class="content-section container">
            <h1 class="mb-5 fw-bold text-dark text-center"><i class="bi bi-person-vcard me-2 text-green"></i> Mi Cuenta</h1>

            <c:if test="${not empty param.status}">
                <div class="alert alert-success alert-dismissible fade show text-center" role="alert">
                    <c:choose>
                        <c:when test="${param.status == 'password_changed'}">🔒 Contraseña cambiada con éxito.</c:when>
                        <c:when test="${param.status == 'updated'}">✅ Perfil actualizado exitosamente.</c:when>
                    </c:choose>
                    <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
                </div>
            </c:if>

            <c:if test="${not empty param.error}">
                <div class="alert alert-danger alert-dismissible fade show text-center" role="alert">
                    <c:choose>
                        <c:when test="${param.error == 'pass_mismatch'}">❌ La nueva contraseña y su confirmación no coinciden.</c:when>
                        <c:when test="${param.error == 'invalid_current_pass'}">❌ La contraseña actual ingresada es incorrecta.</c:when>
                        <c:when test="${param.error == 'update_failed'}">❌ No se pudo completar la operación. Intente de nuevo.</c:when>
                        <c:otherwise>❌ Ocurrió un error inesperado.</c:otherwise>
                    </c:choose>
                    <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
                </div>
            </c:if>

            <div class="row justify-content-center">

                <div class="col-lg-8 col-xl-6">
                    <div class="card shadow-lg mb-4 border-0">
                        <div class="profile-header text-center">
                            <i class="bi bi-person-badge-fill display-4 text-green"></i>
                            <h3 class="mt-2 mb-1">${usuarioActual.nombre}</h3>
                            <span class="badge ${usuarioActual.rol eq 'administrador' ? 'bg-danger' : 'bg-primary'}">${usuarioActual.rol}</span>
                        </div>
                        <div class="card-body p-4">
                            <h4 class="text-green border-bottom pb-2 mb-3"><i class="bi bi-info-circle me-2"></i> Datos Personales</h4>
                            <ul class="list-group list-group-flush mb-4">
                                <li class="list-group-item d-flex justify-content-between align-items-center">
                                    <span class="fw-bold"><i class="bi bi-envelope me-2"></i> Email:</span>
                                    <span><c:out value="${usuarioActual.email}"/></span>
                                </li>
                                <li class="list-group-item d-flex justify-content-between align-items-center">
                                    <span class="fw-bold"><i class="bi bi-calendar-check me-2"></i> Miembro desde:</span>
                                    <span><c:out value="${usuarioActual.fechaRegistro}"/></span> 
                                </li>
                            </ul>

                            <h4 class="text-green border-bottom pb-2 mb-3"><i class="bi bi-bar-chart-line me-2"></i> Mis Contribuciones</h4>
                            <div class="row text-center mb-4">
                                <div class="col-6">
                                    <div class="fs-2 fw-bold text-green">${totalValoraciones}</div>
                                    <div class="text-muted">Valoraciones Hechas</div>
                                </div>
                                <div class="col-6">
                                    <div class="fs-2 fw-bold text-primary">${usuarioActual.puntos != null ? usuarioActual.puntos : 0}</div>
                                    <div class="text-muted">Puntos Acumulados</div>
                                </div>
                            </div>

                            <div class="d-grid gap-2">
                                <a href="<%= request.getContextPath()%>/perfil?action=edit" class="btn btn-outline-green">
                                    <i class="bi bi-pencil-square"></i> Editar Datos
                                </a>
                                <button type="button" class="btn btn-warning" data-bs-toggle="modal" data-bs-target="#changePasswordModal">
                                    <i class="bi bi-lock"></i> Cambiar Contraseña
                                </button>
                                <a href="<%= request.getContextPath()%>/perfil?action=myreviews" class="btn btn-outline-secondary">
                                    <i class="bi bi-chat-dots"></i> Ver Mis Reseñas
                                </a>
                            </div>
                        </div>
                    </div>
                </div>

            </div>
        </section>

        <div class="modal fade" id="changePasswordModal" tabindex="-1" aria-labelledby="changePasswordModalLabel" aria-hidden="true">
            <div class="modal-dialog">
                <div class="modal-content">
                    <div class="modal-header bg-dark text-white">
                        <h5 class="modal-title" id="changePasswordModalLabel"><i class="bi bi-lock-fill me-2"></i> Cambiar Contraseña</h5>
                        <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal" aria-label="Close"></button>
                    </div>
                    <div class="modal-body">
                        <form action="<%= request.getContextPath()%>/perfil" method="POST">
                            <input type="hidden" name="action" value="changePassword">
                            <div class="mb-3">
                                <label for="currentPassword" class="form-label">Contraseña Actual</label>
                                <input type="password" class="form-control" id="currentPassword" name="currentPassword" required>
                            </div>
                            <div class="mb-3">
                                <label for="newPassword" class="form-label">Nueva Contraseña</label>
                                <input type="password" class="form-control" id="newPassword" name="newPassword" required pattern=".{6,}" title="La contraseña debe tener al menos 6 caracteres">
                            </div>
                            <div class="mb-3">
                                <label for="confirmNewPassword" class="form-label">Confirmar Nueva Contraseña</label>
                                <input type="password" class="form-control" id="confirmNewPassword" name="confirmNewPassword" required>
                                <div class="form-text">Mínimo 6 caracteres.</div>
                            </div>
                            <div class="d-grid mt-4">
                                <button type="submit" class="btn btn-green">
                                    <i class="bi bi-key"></i> Guardar Nueva Contraseña
                                </button>
                            </div>
                        </form>
                    </div>
                </div>
            </div>
        </div>


        <footer>
            <p>&copy; 2025 CalificaLocales. Todos los derechos reservados.</p>
            <p>UTP – para Arequipa</p>
        </footer>

        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
    </body>
</html>