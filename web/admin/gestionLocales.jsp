<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="es">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Gestión de Locales - CalificaLocales</title>

        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
        <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css" rel="stylesheet">

        <style>
            /* --- ESTILOS DEL DASHBOARD PARA COHERENCIA --- */
            #sidebar {
                width: 250px;
                height: 100vh;
                position: fixed;
                background-color: #212529; /* Gris Oscuro */
                color: #fff;
                padding-top: 20px;
                box-shadow: 2px 0 5px rgba(0,0,0,0.1);
            }
            #sidebar .nav-link {
                color: #adb5bd;
                padding: 12px 15px;
                margin-bottom: 5px;
                transition: background-color 0.3s, color 0.3s;
            }
            #sidebar .nav-link:hover {
                color: #fff;
                background-color: #343a40;
            }
            #sidebar .nav-link.active {
                background-color: #4CAF50; /* Color de acento Verde */
                color: #fff;
                border-radius: 5px;
            }
            #content {
                margin-left: 250px;
                padding: 20px 30px;
                min-height: 100vh;
                background-color: #f8f9fa;
            }
            @media (max-width: 768px) {
                #sidebar {
                    display: none;
                }
                #content {
                    margin-left: 0;
                }
            }

            /* --- ESTILOS DE BOTONES PERSONALIZADOS (Iguales a Gestion Usuarios) --- */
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
            /* Color de los filtros consistente */
            .card-header.bg-dark {
                background-color: #343a40 !important;
                color: white !important;
            }

            /* Estilos específicos para las Tarjetas de Locales */
            .card-local .img-fluid {
                height: 150px;
                width: 100%;
                object-fit: cover;
                border-top-left-radius: 0.5rem;
                border-top-right-radius: 0.5rem;
            }
            .card-local {
                height: 100%;
                border-radius: 0.5rem;
                transition: transform 0.2s, box-shadow 0.2s;
                border: 1px solid #e9ecef;
            }
            .card-local:hover {
                transform: translateY(-5px);
                box-shadow: 0 8px 16px rgba(0,0,0,0.15);
            }
            .card-title {
                color: #4CAF50; /* Cambiado a verde de la marca */
                font-weight: 600;
            }
        </style>
    </head>
    <body>

        <div class="modal fade" id="confirmDeleteModal" tabindex="-1" aria-labelledby="confirmDeleteModalLabel" aria-hidden="true">
            <div class="modal-dialog">
                <div class="modal-content">
                    <div class="modal-header bg-danger text-white">
                        <h5 class="modal-title" id="confirmDeleteModalLabel"><i class="bi bi-exclamation-triangle-fill me-2"></i> Confirmar Eliminación</h5>
                        <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal" aria-label="Cerrar"></button>
                    </div>
                    <div class="modal-body">
                        <p>¿Estás seguro de que deseas eliminar el local <span id="localNombrePlaceholder" class="fw-bold text-danger"></span>?</p>
                        <div class="alert alert-warning mt-3 small">
                            Advertencia: Esta acción es irreversible. Se eliminarán permanentemente el local y TODAS sus valoraciones asociadas.
                        </div>
                    </div>
                    <div class="modal-footer">
                        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancelar</button>
                        <a id="confirmDeleteButton" href="#" class="btn btn-danger"><i class="bi bi-trash"></i> Eliminar Definitivamente</a>
                    </div>
                </div>
            </div>
        </div>

        <div id="sidebar" class="d-none d-md-block">
            <a href="${pageContext.request.contextPath}/index.jsp" class="text-decoration-none">
                <h4 class="text-center mb-4" style="color:#4CAF50;">CalificaL</h4>
            </a> 
            <nav class="nav flex-column">
                <a class="nav-link" href="${pageContext.request.contextPath}/admin/dashboard">
                    <i class="bi bi-speedometer2"></i> Dashboard
                </a>
                <a class="nav-link active" href="${pageContext.request.contextPath}/admin/local?action=list"> 
                    <i class="bi bi-geo-alt"></i> Gestión de Locales
                </a>
                <a class="nav-link" href="${pageContext.request.contextPath}/admin/usuario?action=list">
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
            <h1 class="mb-4 fw-bold text-dark"><i class="bi bi-geo-alt-fill me-2" style="color:#4CAF50;"></i>Gestión de Locales</h1>

            <c:if test="${not empty param.status}">
                <div class="alert 
                     <c:choose>
                         <c:when test="${param.status == 'created'}">alert-success</c:when>
                         <c:when test="${param.status == 'updated'}">alert-success</c:when>
                         <c:when test="${param.status == 'deleted'}">alert-info</c:when>
                         <c:otherwise>alert-success</c:otherwise>
                     </c:choose> 
                     alert-dismissible fade show" role="alert">

                    <c:choose>
                        <c:when test="${param.status == 'created'}">✅ Local creado exitosamente.</c:when>
                        <c:when test="${param.status == 'updated'}">✏️ Local actualizado exitosamente.</c:when>
                        <c:when test="${param.status == 'deleted'}">🗑️ Local eliminado exitosamente.</c:when>
                        <c:otherwise>Operación completada exitosamente.</c:otherwise>
                    </c:choose>

                    <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
                </div>
            </c:if>

            <c:if test="${not empty param.error}">
                <div class="alert alert-danger alert-dismissible fade show" role="alert">
                    ❌ Ocurrió un error durante la operación. (Código: ${param.error})
                    <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
                </div>
            </c:if>

            <div class="card shadow-sm mb-4">
                <div class="card-header bg-dark fw-bold">
                    <i class="bi bi-search me-1"></i> Filtros de Locales
                </div>
                <div class="card-body">
                    <form action="${pageContext.request.contextPath}/admin/local" method="GET" class="row g-3 align-items-center">
                        <input type="hidden" name="action" value="list"> 
                        <div class="col-md-5">
                            <label for="searchQuery" class="form-label visually-hidden">Buscar</label>
                            <div class="input-group">
                                <span class="input-group-text"><i class="bi bi-search"></i></span>
                                <input type="text" class="form-control" id="searchQuery" name="query" 
                                       placeholder="Buscar por Nombre o Categoría..." value="${param.query}">
                            </div>
                        </div>

                        <div class="col-md-4">
                            <label for="priceRange" class="form-label visually-hidden">Precio Máximo Estimado</label>
                            <div class="input-group">
                                <span class="input-group-text"><i class="bi bi-currency-dollar"></i></span>
                                <input type="number" class="form-control" id="priceRange" name="maxPrice" 
                                       placeholder="Precio Máximo (ej: 50)" step="any" value="${param.maxPrice}">
                            </div>
                        </div>

                        <div class="col-md-3 d-flex justify-content-end">
                            <button type="submit" class="btn btn-green me-2"><i class="bi bi-funnel"></i> Filtrar</button>
                            <a href="${pageContext.request.contextPath}/admin/local?action=list" class="btn btn-outline-secondary">Limpiar</a>
                        </div>
                    </form>
                </div>
            </div>

            <div class="d-flex justify-content-between align-items-center mb-4">
                <h5 class="text-dark">Locales Encontrados: **${localesList.size()}**</h5>
                <a href="${pageContext.request.contextPath}/admin/local?action=add" class="btn btn-green">
                    <i class="bi bi-plus-circle-fill me-2"></i> Añadir Nuevo Local
                </a>
            </div>

            <div class="row">
                <c:choose>
                    <c:when test="${not empty localesList}">
                        <c:forEach var="local" items="${localesList}">
                            <div class="col-xxl-3 col-xl-4 col-lg-6 col-md-6 mb-4">
                                <div class="card card-local shadow-sm">
                                    <c:choose>
                                        <c:when test="${not empty local.rutaImagen}">
                                            <img src="${pageContext.request.contextPath}/${local.rutaImagen}" 
                                                 class="img-fluid" 
                                                 alt="Imagen de ${local.nombre}">
                                        </c:when>
                                        <c:otherwise>
                                            <div class="d-flex flex-column align-items-center justify-content-center bg-secondary-subtle text-muted p-4" style="height: 150px;">
                                                <i class="bi bi-image-fill fs-3 mb-1"></i>
                                                <small>Sin Imagen</small>
                                            </div>
                                        </c:otherwise>
                                    </c:choose>

                                    <div class="card-body">
                                        <h5 class="card-title text-truncate" title="${local.nombre}">${local.nombre}</h5>
                                        <p class="card-text small text-muted mb-2"><i class="bi bi-tag me-1"></i>${local.categoria}</p>

                                        <div class="d-flex justify-content-between align-items-center mb-3">
                                            <span class="badge bg-warning text-dark me-2">
                                                ⭐ ${local.promedioPuntaje != null && local.promedioPuntaje > 0 ? local.promedioPuntaje : '0.0'}
                                            </span>
                                            <small class="fw-bold" style="color:#4CAF50;">
                                                <i class="bi bi-currency-dollar"></i> ${local.precioEstimado != null ? local.precioEstimado : 'N/A'}
                                            </small>
                                        </div>

                                        <div class="btn-group w-100" role="group">
                                            <a href="${pageContext.request.contextPath}/admin/local?action=edit&id=${local.id}" 
                                               class="btn btn-warning btn-sm" title="Editar">
                                                <i class="bi bi-pencil"></i>
                                            </a>
                                            <a href="${pageContext.request.contextPath}/LocalController?action=detail&id=${local.id}" 
                                               class="btn btn-info btn-sm" title="Ver en Web" target="_blank">
                                                <i class="bi bi-eye"></i>
                                            </a>

                                            <button type="button" class="btn btn-danger btn-sm" title="Eliminar Local"
                                                    data-bs-toggle="modal" data-bs-target="#confirmDeleteModal"
                                                    data-local-id="${local.id}" data-local-name="${local.nombre}">
                                                <i class="bi bi-trash"></i>
                                            </button>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </c:forEach>
                    </c:when>
                    <c:otherwise>
                        <div class="alert alert-info" role="alert">
                            <i class="bi bi-info-circle me-2"></i> No se encontraron locales que coincidan con los criterios de búsqueda.
                        </div>
                    </c:otherwise>
                </c:choose>
            </div>
        </div>

        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

        <script>
            // Script para manejar el modal de eliminación y pasar el ID de local
            var deleteModal = document.getElementById('confirmDeleteModal');
            deleteModal.addEventListener('show.bs.modal', function (event) {
                var button = event.relatedTarget; // Botón que disparó el modal
                var localId = button.getAttribute('data-local-id');
                var localName = button.getAttribute('data-local-name');

                var localNameElement = deleteModal.querySelector('#localNombrePlaceholder');
                var confirmDeleteButton = deleteModal.querySelector('#confirmDeleteButton');

                localNameElement.textContent = localName;

                // Generar el enlace de eliminación con el action y el ID
                confirmDeleteButton.href = "${pageContext.request.contextPath}/admin/local?action=delete&id=" + localId;
            });
        </script>
    </body>
</html>