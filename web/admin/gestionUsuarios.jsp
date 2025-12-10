<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="es">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Gestión de Usuarios - Admin</title>

        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
        <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css" rel="stylesheet">

        <style>
            /* --- ESTILOS DEL DASHBOARD PARA COHERENCIA --- */
            #sidebar {
                width: 250px;
                height: 100vh;
                position: fixed;
                background-color: #212529; /* Color oscuro del Dashboard */
                color: #fff;
                padding-top: 20px;
            }
            #sidebar .nav-link {
                color: #adb5bd;
                padding: 10px 15px;
                margin-bottom: 5px;
            }
            #sidebar .nav-link.active {
                background-color: #4CAF50; /* Verde de la marca (Elemento activo) */
                color: #fff;
                border-radius: 5px;
            }
            #sidebar .nav-link:hover {
                color: #fff;
                background-color: #343a40;
            }
            #content {
                margin-left: 250px;
                padding: 20px;
                min-height: 100vh;
            }
            /* --- ESTILOS DE BOTONES PERSONALIZADOS --- */
            .btn-green {
                background-color: #4CAF50; /* Verde de la marca */
                border-color: #4CAF50;
                color: white;
            }
            .btn-green:hover {
                background-color: #409244;
                border-color: #409244;
                color: white;
            }
            .btn-outline-green {
                color: #4CAF50;
                border-color: #4CAF50;
            }
            .btn-outline-green:hover {
                background-color: #4CAF50;
                color: white;
            }
            /* Consistencia del Header de la Tarjeta */
            .card-header.bg-dark {
                background-color: #343a40 !important;
            }
        </style>
    </head>
    <body>

        <div id="sidebar" class="d-none d-md-block">
            <a href="${pageContext.request.contextPath}/index.jsp" class="text-decoration-none">
                <h4 class="text-center mb-4" style="color:#4CAF50;">CalificaL</h4>
            </a> 
            <nav class="nav flex-column">
                <a class="nav-link" href="${pageContext.request.contextPath}/admin/dashboard">
                    <i class="bi bi-speedometer2"></i> Dashboard
                </a>
                <a class="nav-link" href="${pageContext.request.contextPath}/admin/local?action=list">
                    <i class="bi bi-geo-alt"></i> Gestión de Locales
                </a>

                <a class="nav-link active" href="${pageContext.request.contextPath}/admin/usuario?action=list">
                    <i class="bi bi-people"></i> Gestión de Usuarios
                </a>

                <a class="nav-link" href="${pageContext.request.contextPath}/admin/valoraciones/list">
                    <i class="bi bi-chat-dots"></i> Moderación de Reseñas
                </a>
                <hr class="mx-3 border-secondary">
                <a class="nav-link" href="${pageContext.request.contextPath}/LogoutServlet">
                    <i class="bi bi-box-arrow-right"></i> Cerrar Sesión
                </a>
            </nav>
        </div>

        <div id="content">
            <h1 class="mb-4 text-dark"><i class="bi bi-people"></i> Gestión de Usuarios</h1>

            <c:if test="${not empty param.status}">
                <div class="alert alert-success alert-dismissible fade show" role="alert">
                    <c:choose>
                        <c:when test="${param.status eq 'created'}">Usuario creado exitosamente.</c:when>
                        <c:when test="${param.status eq 'updated'}">Usuario actualizado exitosamente.</c:when>
                        <c:when test="${param.status eq 'deleted'}">Usuario eliminado exitosamente.</c:when>
                        <c:otherwise>Operación exitosa.</c:otherwise>
                    </c:choose>
                    <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
                </div>
            </c:if>
            <c:if test="${not empty param.error}">
                <div class="alert alert-danger alert-dismissible fade show" role="alert">
                    <c:choose>
                        <c:when test="${param.error eq 'list_db_error'}">Error al cargar la lista de usuarios. Por favor, intente de nuevo.</c:when>
                        <c:when test="${param.error eq 'user_not_found'}">El usuario solicitado no fue encontrado.</c:when>
                        <c:when test="${param.error eq 'invalid_id'}">ID de usuario no válido.</c:when>
                        <c:when test="${param.error eq 'delete_failed'}">Fallo al eliminar el usuario.</c:when>
                        <c:when test="${param.error eq 'db_error'}">Error en la base de datos al procesar la solicitud.</c:when>
                        <c:otherwise>Ocurrió un error inesperado.</c:otherwise>
                    </c:choose>
                    <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
                </div>
            </c:if>

            <div class="card mb-4 shadow-sm">
                <div class="card-header bg-dark text-white fw-bold">
                    <i class="bi bi-search"></i> Filtros de Búsqueda
                </div>
                <div class="card-body">
                    <form action="${pageContext.request.contextPath}/admin/usuario" method="get" class="row g-3">
                        <input type="hidden" name="action" value="list">
                        <div class="col-md-5">
                            <label for="query" class="form-label">Buscar por Nombre o Email</label>
                            <input type="text" class="form-control" id="query" name="query" 
                                   value="${requestScope.currentQuery != null ? requestScope.currentQuery : ''}" 
                                   placeholder="Ej: Juan o correo@ejemplo.com">
                        </div>
                        <div class="col-md-4">
                            <label for="rol" class="form-label">Filtrar por Rol</label>
                            <select class="form-select" id="rol" name="rol">
                                <option value="">Todos los Roles</option>
                                <option value="administrador" ${requestScope.currentRol eq 'administrador' ? 'selected' : ''}>Administrador</option>
                                <option value="usuario" ${requestScope.currentRol eq 'usuario' ? 'selected' : ''}>Usuario</option>
                            </select>
                        </div>
                        <div class="col-md-3 d-flex align-items-end">
                            <button type="submit" class="btn btn-green w-100 me-2">
                                <i class="bi bi-funnel"></i> Filtrar
                            </button>
                            <a href="${pageContext.request.contextPath}/admin/usuario?action=list" class="btn btn-outline-secondary w-100">
                                <i class="bi bi-x-circle"></i> Limpiar
                            </a>
                        </div>
                    </form>
                </div>
            </div>

            <div class="d-flex justify-content-between align-items-center mb-3">
                <h3>Lista de Usuarios</h3>
                <a href="${pageContext.request.contextPath}/admin/usuario?action=add" class="btn btn-green">
                    <i class="bi bi-person-add"></i> Nuevo Usuario
                </a>
            </div>

            <div class="table-responsive">
                <table class="table table-striped table-hover shadow-sm">
                    <thead class="table-dark">
                        <tr>
                            <th>ID</th>
                            <th>Nombre</th>
                            <th>Email</th>
                            <th>Rol</th>
                            <th>Puntos</th>
                            <th>Registro</th>
                            <th class="text-center">Acciones</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:choose>
                            <c:when test="${not empty usersList}">
                                <c:forEach var="user" items="${usersList}">
                                    <tr>
                                        <td>${user.id}</td>
                                        <td>${user.nombre}</td>
                                        <td>${user.email}</td>
                                        <td><span class="badge ${user.rol eq 'administrador' ? 'bg-danger' : 'bg-primary'}">${user.rol}</span></td>
                                        <td>${user.puntos}</td>
                                        <td>${user.fechaRegistro}</td>
                                        <td class="text-center">
                                            <a href="${pageContext.request.contextPath}/admin/usuario?action=edit&id=${user.id}" 
                                               class="btn btn-sm btn-warning me-1" title="Editar">
                                                <i class="bi bi-pencil"></i>
                                            </a>
                                            <button type="button" class="btn btn-sm btn-danger" title="Eliminar"
                                                    data-bs-toggle="modal" data-bs-target="#deleteModal" 
                                                    data-user-id="${user.id}" data-user-name="${user.nombre}">
                                                <i class="bi bi-trash"></i>
                                            </button>
                                        </td>
                                    </tr>
                                </c:forEach>
                            </c:when>
                            <c:otherwise>
                                <tr>
                                    <td colspan="7" class="text-center text-muted">No se encontraron usuarios que coincidan con los filtros.</td>
                                </tr>
                            </c:otherwise>
                        </c:choose>
                    </tbody>
                </table>
            </div>

            <div class="modal fade" id="deleteModal" tabindex="-1" aria-labelledby="deleteModalLabel" aria-hidden="true">
                <div class="modal-dialog">
                    <div class="modal-content">
                        <div class="modal-header bg-danger text-white">
                            <h5 class="modal-title" id="deleteModalLabel"><i class="bi bi-exclamation-triangle-fill"></i> Confirmar Eliminación</h5>
                            <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                        </div>
                        <div class="modal-body">
                            ¿Estás seguro de que deseas eliminar al usuario <strong id="userNameToDelete"></strong> (ID: <span id="userIdToDelete"></span>)?
                            Esta acción es irreversible.
                        </div>
                        <div class="modal-footer">
                            <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancelar</button>
                            <a id="confirmDeleteButton" href="#" class="btn btn-danger">Eliminar Usuario</a>
                        </div>
                    </div>
                </div>
            </div>

        </div>

        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

        <script>
            // Script para manejar el modal de eliminación y pasar el ID de usuario
            var deleteModal = document.getElementById('deleteModal');
            deleteModal.addEventListener('show.bs.modal', function (event) {
                var button = event.relatedTarget;
                var userId = button.getAttribute('data-user-id');
                var userName = button.getAttribute('data-user-name');

                var userNameElement = deleteModal.querySelector('#userNameToDelete');
                var userIdElement = deleteModal.querySelector('#userIdToDelete');
                var confirmDeleteButton = deleteModal.querySelector('#confirmDeleteButton');

                userNameElement.textContent = userName;
                userIdElement.textContent = userId;

                // Generar el enlace de eliminación con la acción y el ID corregidos
                confirmDeleteButton.href = "${pageContext.request.contextPath}/admin/usuario?action=delete&id=" + userId;
            });
        </script>
    </body>
</html>