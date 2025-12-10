<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Gestión de Recompensas - CalificaLocales Admin</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css" rel="stylesheet">
    <style>
        /* Estilos del sidebar y contenido (igual que moderacionValoraciones.jsp) */
        #sidebar { width: 250px; height: 100vh; position: fixed; background-color: #212529; color: #fff; padding-top: 20px; }
        #sidebar .nav-link { color: #adb5bd; padding: 10px 15px; margin-bottom: 5px; }
        #sidebar .nav-link.active { background-color: #4CAF50; color: #fff; border-radius: 5px; }
        #sidebar .nav-link:hover { color: #fff; background-color: #343a40; }
        #content { margin-left: 250px; padding: 20px; min-height: 100vh; }
        @media (max-width: 768px) { #sidebar { display: none; } #content { margin-left: 0; } }
    </style>
</head>
<body>
    <div id="sidebar" class="d-none d-md-block">
        <a href="${pageContext.request.contextPath}/index.jsp" class="text-decoration-none">
            <h4 class="text-center mb-4" style="color:#4CAF50;">CalificaL</h4>
        </a>
        <nav class="nav flex-column">
            <a class="nav-link" href="${pageContext.request.contextPath}/admin/dashboard"><i class="bi bi-speedometer2"></i> Dashboard</a>
            <a class="nav-link" href="${pageContext.request.contextPath}/admin/local?action=list"><i class="bi bi-geo-alt"></i> Locales</a>
            <a class="nav-link" href="${pageContext.request.contextPath}/admin/usuario?action=list"><i class="bi bi-people"></i> Usuarios</a>
            <a class="nav-link" href="${pageContext.request.contextPath}/admin/valoraciones/list"><i class="bi bi-chat-dots"></i> Moderación</a>
            <a class="nav-link active" href="${pageContext.request.contextPath}/admin/recompensas"><i class="bi bi-gift"></i> Recompensas</a>
            <hr class="mx-3 border-secondary">
            <a class="nav-link" href="${pageContext.request.contextPath}/LogoutServlet"><i class="bi bi-box-arrow-right"></i> Cerrar Sesión</a>
        </nav>
    </div>

    <div id="content">
        <h1 class="mb-4 text-dark"><i class="bi bi-gift"></i> Gestión de Recompensas</h1>

        <c:if test="${not empty mensaje}">
            <div class="alert alert-success" role="alert">${mensaje}</div>
        </c:if>

        <div class="card shadow-sm">
            <div class="card-header bg-success text-white fw-bold d-flex justify-content-between align-items-center">
                <span><i class="bi bi-list-columns-reverse"></i> Recompensas del Sistema</span>
                <a href="${pageContext.request.contextPath}/admin/recompensas?action=new" 
                   class="btn btn-warning btn-sm text-dark fw-bold">
                    <i class="bi bi-plus-circle"></i> Nueva Recompensa
                </a>
            </div>
            <div class="card-body">
                <div class="table-responsive">
                    <table class="table table-striped table-hover align-middle">
                        <thead class="table-light">
                            <tr>
                                <th>ID</th>
                                <th>Nombre</th>
                                <th>Descripción</th>
                                <th>Puntos Requeridos</th>
                                <th>Estado</th>
                                <th>Acciones</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:choose>
                                <c:when test="${not empty listaRecompensas}">
                                    <c:forEach var="r" items="${listaRecompensas}">
                                        <tr>
                                            <td>${r.id}</td>
                                            <td>${r.nombre}</td>
                                            <td>${r.descripcion}</td>
                                            <td><span class="badge bg-warning text-dark">${r.puntosRequeridos}</span></td>
                                            <td>
                                                <c:if test="${r.activo}">
                                                    <span class="badge bg-success"><i class="bi bi-check-circle"></i> Activa</span>
                                                </c:if>
                                                <c:if test="${!r.activo}">
                                                    <span class="badge bg-danger"><i class="bi bi-x-circle"></i> Inactiva</span>
                                                </c:if>
                                            </td>
                                            <td>
                                                <a href="${pageContext.request.contextPath}/admin/recompensas?action=edit&id=${r.id}" 
                                                   class="btn btn-info btn-sm text-white" title="Editar">
                                                   <i class="bi bi-pencil"></i>
                                                </a>
                                                <a href="${pageContext.request.contextPath}/admin/recompensas?action=delete&id=${r.id}" 
                                                   class="btn btn-danger btn-sm" title="Eliminar"
                                                   onclick="return confirm('¿Estás seguro de que quieres eliminar esta recompensa?');">
                                                   <i class="bi bi-trash"></i>
                                                </a>
                                            </td>
                                        </tr>
                                    </c:forEach>
                                </c:when>
                                <c:otherwise>
                                    <tr>
                                        <td colspan="6" class="text-center text-muted">No hay recompensas registradas.</td>
                                    </tr>
                                </c:otherwise>
                            </c:choose>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>