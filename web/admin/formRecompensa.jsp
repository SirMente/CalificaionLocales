<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title><c:out value="${recompensa.id > 0 ? 'Editar' : 'Nueva'}" /> Recompensa - CalificaLocales Admin</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css" rel="stylesheet">
    <style>
        /* Estilos del sidebar y contenido (igual que gestionRecompensas.jsp) */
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
        <h1 class="mb-4 text-dark">
            <i class="bi bi-gift"></i> 
            <c:out value="${recompensa.id > 0 ? 'Editar Recompensa' : 'Nueva Recompensa'}" />
        </h1>
        
        <div class="card shadow-sm">
            <div class="card-header bg-success text-white fw-bold">
                Datos de la Recompensa
            </div>
            <div class="card-body">
                <form action="${pageContext.request.contextPath}/admin/recompensas" method="POST">
                    
                    <%-- Determinar la acción y si es una actualización --%>
                    <c:choose>
                        <c:when test="${recompensa.id > 0}">
                            <input type="hidden" name="action" value="update">
                            <input type="hidden" name="id" value="${recompensa.id}">
                        </c:when>
                        <c:otherwise>
                            <input type="hidden" name="action" value="insert">
                        </c:otherwise>
                    </c:choose>

                    <div class="mb-3">
                        <label for="nombre" class="form-label">Nombre</label>
                        <input type="text" class="form-control" id="nombre" name="nombre" 
                               value="${recompensa.nombre}" required>
                    </div>

                    <div class="mb-3">
                        <label for="descripcion" class="form-label">Descripción</label>
                        <textarea class="form-control" id="descripcion" name="descripcion" rows="3" required>${recompensa.descripcion}</textarea>
                    </div>

                    <div class="mb-3">
                        <label for="puntosRequeridos" class="form-label">Puntos Requeridos</label>
                        <input type="number" class="form-control" id="puntosRequeridos" name="puntosRequeridos" 
                               value="${recompensa.puntosRequeridos}" min="1" required>
                    </div>
                    
                    <div class="mb-3 form-check">
                        <input type="checkbox" class="form-check-input" id="activo" name="activo" 
                               <c:if test="${recompensa.activo}">checked</c:if>>
                        <label class="form-check-label" for="activo">Activa (Visible para usuarios)</label>
                    </div>

                    <div class="d-flex justify-content-between">
                        <a href="${pageContext.request.contextPath}/admin/recompensas" class="btn btn-secondary">
                            <i class="bi bi-arrow-left-circle"></i> Cancelar
                        </a>
                        <button type="submit" class="btn btn-success">
                            <i class="bi bi-save"></i> 
                            <c:out value="${recompensa.id > 0 ? 'Guardar Cambios' : 'Crear Recompensa'}" />
                        </button>
                    </div>
                </form>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>