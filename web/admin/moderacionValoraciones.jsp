<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Moderación de Reseñas - CalificaLocales</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css" rel="stylesheet">
    <style>
        #sidebar { width: 250px; height: 100vh; position: fixed; background-color: #212529; color: #fff; padding-top: 20px; }
        #sidebar .nav-link { color: #adb5bd; padding: 10px 15px; margin-bottom: 5px; }
        #sidebar .nav-link.active { background-color: #4CAF50; color: #fff; border-radius: 5px; }
        #sidebar .nav-link:hover { color: #fff; background-color: #343a40; }
        #content { margin-left: 250px; padding: 20px; min-height: 100vh; }
        @media (max-width: 768px) { #sidebar { display: none; } #content { margin-left: 0; } }
    </style>
</head>
<body>
    <!-- Sidebar -->
    <div id="sidebar" class="d-none d-md-block">
        <a href="${pageContext.request.contextPath}/index.jsp" class="text-decoration-none">
            <h4 class="text-center mb-4" style="color:#4CAF50;">CalificaL</h4>
        </a>
        <nav class="nav flex-column">
            <a class="nav-link" href="${pageContext.request.contextPath}/admin/dashboard"><i class="bi bi-speedometer2"></i> Dashboard</a>
            <a class="nav-link" href="${pageContext.request.contextPath}/admin/local?action=list"><i class="bi bi-geo-alt"></i> Gestión de Locales</a>
            <a class="nav-link" href="${pageContext.request.contextPath}/admin/usuario?action=list"><i class="bi bi-people"></i> Gestión de Usuarios</a>
            <a class="nav-link active" href="${pageContext.request.contextPath}/admin/valoraciones/list"><i class="bi bi-chat-dots"></i> Moderación de Reseñas</a>
            <hr class="mx-3 border-secondary">
            <a class="nav-link" href="${pageContext.request.contextPath}/LogoutServlet"><i class="bi bi-box-arrow-right"></i> Cerrar Sesión</a>
        </nav>
    </div>

    <!-- Content -->
    <div id="content">
        <h1 class="mb-4 text-dark"><i class="bi bi-chat-dots"></i> Moderación de Reseñas</h1>

        <!-- Mensaje de acción -->
        <c:if test="${not empty mensaje}">
            <div class="alert alert-success" role="alert">${mensaje}</div>
        </c:if>

        <div class="card shadow-sm">
            <div class="card-header bg-warning text-dark fw-bold">
                <i class="bi bi-list-columns-reverse"></i> Reseñas Pendientes / Reportadas
            </div>
            <div class="card-body">
                <div class="table-responsive">
                    <table class="table table-striped table-hover align-middle">
                        <thead class="table-light">
                            <tr>
                                <th>ID</th>
                                <th>Usuario</th>
                                <th>Local</th>
                                <th>Comentario</th>
                                <th>Puntaje</th>
                                <th>Reportes</th>
                                <th>Acciones</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:choose>
                                <c:when test="${not empty valoracionesPendientes}">
                                    <c:forEach var="v" items="${valoracionesPendientes}">
                                        <tr>
                                            <td>${v.idValoracion}</td>
                                            <td>${v.usuario}</td>
                                            <td>${v.local}</td>
                                            <td>${v.comentario}</td>
                                            <td>${v.puntaje}</td>
                                            <td>${v.reportes}</td>
                                            <td>
                                                <a href="${pageContext.request.contextPath}/admin/valoraciones/list?action=aprobar&id=${v.idValoracion}" 
                                                   class="btn btn-success btn-sm">Aprobar</a>
                                                <a href="${pageContext.request.contextPath}/admin/valoraciones/list?action=rechazar&id=${v.idValoracion}" 
                                                   class="btn btn-danger btn-sm">Rechazar</a>
                                            </td>
                                        </tr>
                                    </c:forEach>
                                </c:when>
                                <c:otherwise>
                                    <tr>
                                        <td colspan="7" class="text-center text-muted">No hay reseñas pendientes o reportadas.</td>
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
