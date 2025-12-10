<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="es">
    <head>
        <meta charset="UTF-8">
        <title>Admin Dashboard - CalificaLocales</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
        <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css" rel="stylesheet">
        <style>
            /* Estilos personalizados para el Sidebar */
            #sidebar {
                width: 250px;
                height: 100vh;
                position: fixed;
                background-color: #212529; /* Color oscuro similar al navbar */
                color: #fff;
                padding-top: 20px;
            }
            #sidebar .nav-link {
                color: #adb5bd;
                padding: 10px 15px;
                margin-bottom: 5px;
            }
            #sidebar .nav-link.active {
                background-color: #4CAF50; /* Verde de la marca */
                color: #fff;
                border-radius: 5px;
            }
            #sidebar .nav-link:hover {
                color: #fff;
                background-color: #343a40;
            }
            #content {
                margin-left: 250px; /* Desplaza el contenido para hacer espacio al sidebar */
                padding: 20px;
                min-height: 100vh;
            }
            /* Para pantallas pequeñas, oculta el sidebar y el contenido ocupa todo el ancho */
            @media (max-width: 768px) {
                #sidebar {
                    display: none;
                }
                #content {
                    margin-left: 0;
                }
            }
        </style>
    </head>

    <body>

        <div id="sidebar" class="d-none d-md-block">
            <a href="${pageContext.request.contextPath}/index.jsp" class="text-decoration-none">
                <h4 class="text-center mb-4" style="color:#4CAF50;">CalificaL</h4>
            </a> 
            <nav class="nav flex-column">
                <a class="nav-link active" href="${pageContext.request.contextPath}/admin/dashboard">
                    <i class="bi bi-speedometer2"></i> Dashboard
                </a>
                <a class="nav-link" href="${pageContext.request.contextPath}/admin/local?action=list">
                    <i class="bi bi-geo-alt"></i> Gestión de Locales
                </a>
                <a class="nav-link" href="${pageContext.request.contextPath}/admin/usuario?action=list">
                    <i class="bi bi-people"></i> Gestión de Usuarios
                </a>
                <a class="nav-link" href="${pageContext.request.contextPath}/admin/valoraciones/list">
                    <i class="bi bi-chat-dots"></i> Moderación de Reseñas
                </a>
                
                <a class="nav-link" href="${pageContext.request.contextPath}/admin/recompensas">
                    <i class="bi bi-gift"></i> Gestión de Recompensas
                </a>
                
                <hr class="mx-3 border-secondary">
                <a class="nav-link" href="${pageContext.request.contextPath}/LogoutServlet">
                    <i class="bi bi-box-arrow-right"></i> Cerrar Sesión
                </a>
            </nav>
        </div>

        <div id="content">
            <h1 class="mb-4 text-dark"><i class="bi bi-speedometer2"></i> Panel de Control</h1>

            <c:if test="${not empty mensaje}">
                <div class="alert alert-success" role="alert">${mensaje}</div>
            </c:if>

            <div class="row mb-5">

                <div class="col-md-3 mb-3">
                    <div class="card text-white bg-success shadow-sm">
                        <div class="card-body">
                            <div class="fs-4 fw-bold">${totalLocales}</div>
                            <div class="text-white-50">Locales Registrados</div>
                        </div>
                        <a href="${pageContext.request.contextPath}/admin/local?action=list" class="card-footer text-white text-decoration-none">Ver Locales <i class="bi bi-arrow-right-circle"></i></a>
                    </div>
                </div>

                <div class="col-md-3 mb-3">
                    <div class="card text-white bg-primary shadow-sm">
                        <div class="card-body">
                            <div class="fs-4 fw-bold">${totalUsuarios}</div>
                            <div class="text-white-50">Usuarios Activos</div>
                        </div>
                        <a href="${pageContext.request.contextPath}/admin/usuario?action=list" class="card-footer text-white text-decoration-none">Gestionar Usuarios <i class="bi bi-arrow-right-circle"></i></a>
                    </div>
                </div>

                <div class="col-md-3 mb-3">
                    <div class="card text-white bg-warning shadow-sm">
                        <div class="card-body">
                            <div class="fs-4 fw-bold">${valoracionesPendientes}</div>
                            <div class="text-white-50">Reseñas Pendientes</div>
                        </div>
                         <a href="${pageContext.request.contextPath}/admin/valoraciones/list" class="card-footer text-white text-decoration-none">Moderar Reseñas <i class="bi bi-arrow-right-circle"></i></a>
                    </div>
                </div>
                
                <div class="col-md-3 mb-3">
                    <div class="card text-white bg-info shadow-sm">
                        <div class="card-body">
                            <div class="fs-4 fw-bold"><i class="bi bi-gift"></i></div>
                            <div class="text-white-50">Gestión de Recompensas</div>
                        </div>
                         <a href="${pageContext.request.contextPath}/admin/recompensas" class="card-footer text-white text-decoration-none">Configurar Recompensas <i class="bi bi-arrow-right-circle"></i></a>
                    </div>
                </div>
                </div> 

            <hr/>

            <div class="row">

                <div class="col-lg-8 mb-4">
                    <div class="card shadow-sm">
                        <div class="card-header bg-dark text-white fw-bold">
                            <i class="bi bi-list-columns-reverse"></i> Últimos 10 Locales Registrados
                        </div>
                        <div class="card-body">

                            <div class="table-responsive">
                                <table class="table table-striped table-hover">
                                    <thead class="table-light">
                                        <tr>
                                            <th>ID</th>
                                            <th>Nombre</th>
                                            <th>Categoría</th>
                                            <th>Registro</th>
                                            <th class="text-center">Acciones</th>
                                        </tr>
                                    </thead>
                                    <tbody>
                                        <c:forEach var="local" items="${ultimosLocales}">
                                            <tr>
                                                <td>${local.id}</td>
                                                <td>
                                                    <img src="${pageContext.request.contextPath}/${local.rutaImagen}" 
                                                            alt="${local.nombre}" style="width: 30px; height: 30px; object-fit: cover; border-radius: 4px;" class="me-2">
                                                     ${local.nombre}
                                                </td>
                                                <td><span class="badge bg-primary">${local.categoria}</span></td>
                                                <td>${local.fechaRegistro}</td>
                                                <td class="text-center">
                                                    <a href="${pageContext.request.contextPath}/LocalController?action=detail&id=${local.id}" 
                                                       class="btn btn-info btn-sm" title="Ver en Web" target="_blank">
                                                         <i class="bi bi-eye"></i>
                                                     </a>
                                                     <a href="${pageContext.request.contextPath}/admin/local?action=edit&id=${local.id}" 
                                                        class="btn btn-warning btn-sm" title="Editar">
                                                         <i class="bi bi-pencil"></i>
                                                     </a>
                                                     <a href="${pageContext.request.contextPath}/admin/local?action=delete&id=${local.id}" 
                                                        class="btn btn-danger btn-sm" 
                                                        title="Eliminar"
                                                        onclick="return confirm('¿Estás seguro de que quieres eliminar ${local.nombre}? Se eliminarán todas sus valoraciones.');">
                                                         <i class="bi bi-trash"></i>
                                                     </a>
                                                </td>
                                            </tr>
                                        </c:forEach>
                                        <c:if test="${empty ultimosLocales}">
                                            <tr>
                                                <td colspan="5" class="text-center text-muted">Aún no hay locales registrados.</td>
                                            </tr>
                                        </c:if>
                                    </tbody>
                                </table>
                            </div>

                            <a href="${pageContext.request.contextPath}/admin/local?action=list" class="btn btn-sm btn-outline-primary mt-3">Ver la gestión completa de locales</a>
                        </div>
                    </div>
                </div>

                <div class="col-lg-4 mb-4">
                    <div class="card shadow-sm">
                        <div class="card-header bg-danger text-white fw-bold">
                            <i class="bi bi-exclamation-triangle-fill"></i> Reseñas Reportadas
                        </div>
                        <div class="card-body">
                            <p class="card-text">Lista de las 5 valoraciones más recientes o aquellas que requieren revisión. (<strong class="text-danger">${reportesActivos}</strong>)</p>
                             <a href="${pageContext.request.contextPath}/admin/valoraciones/list" class="btn btn-sm btn-outline-danger">Ir a Moderación</a>
                        </div>
                    </div>
                </div>

            </div>

        </div>

        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
    </body>

</html>