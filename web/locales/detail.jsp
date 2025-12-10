<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %> <%-- ¡Asegúrate de tener esta! --%>
<%@ page contentType="text/html; charset=UTF-8" %>

<!DOCTYPE html>
<html lang="es">
    <head>
        <title>Detalle del Local - ${local.nombre}</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
        <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css" rel="stylesheet">

        <style>
            /* --- ESTILOS GENERALES Y LAYOUT --- */
            body {
                font-family: 'Open Sans', sans-serif;
                background-color: #f9fafc;
                color: #333;
                min-height: 100vh;
                display: flex;
                flex-direction: column;
            }

            /* --- ESTILOS DEL NAVBAR --- */
            .navbar {
                background-color: #212529;
            }
            .navbar .navbar-brand {
                color: #4CAF50; /* Verde principal */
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

            /* --- ESTILOS ESPECÍFICOS --- */
            .card {
                border-radius: 1rem;
                overflow: hidden;
            }
            .img-local {
                width: 100%;
                height: 100%;
                object-fit: cover;
                border-top-left-radius: 1rem;
                border-bottom-left-radius: 1rem;
            }

            /* Rating Badge Estilos */
            .rating-section {
                position: absolute;
                top: 15px;
                right: 15px;
                background-color: #4CAF50; /* Color principal */
                color: white;
                padding: 5px 12px;
                border-radius: 8px;
                font-weight: bold;
                display: flex;
                align-items: center;
                box-shadow: 0 2px 8px rgba(0, 0, 0, 0.2);
            }
            .rating-section i {
                color: gold;
                margin-right: 5px;
            }

            /* Estrellas de Calificación */
            .star-rating {
                direction: rtl;
                display: inline-flex;
                gap: 4px;
            }
            .star-rating input {
                display: none;
            }
            .star-rating label {
                font-size: 1.5rem;
                color: #ccc;
                cursor: pointer;
                transition: color 0.2s;
            }
            .star-rating input:checked ~ label,
            .star-rating label:hover,
            .star-rating label:hover ~ label {
                color: #ffc107;
            }
            textarea {
                resize: none;
            }

            /* --- ESTILOS DEL FOOTER --- */
            .footer {
                background-color: #222;
                color: #bbb;
                text-align: center;
                padding: 40px 20px;
                font-size: 14px;
                border-top: 1px solid #333;
                margin-top: auto; /* IMPORTANTE: Empuja el footer al final */
            }
            .footer a {
                color: #4CAF50;
                text-decoration: none;
            }
            .footer a:hover {
                text-decoration: underline;
            }
        </style>
    </head>
    <body>

        <nav class="navbar navbar-expand-lg navbar-dark sticky-top">
            <div class="container">
                <a class="navbar-brand" href="${pageContext.request.contextPath}/index.jsp">CalificaL</a>
                <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
                    <span class="navbar-toggler-icon"></span>
                </button>

                <div class="collapse navbar-collapse justify-content-end" id="navbarNav">
                    <ul class="navbar-nav align-items-lg-center">
                        <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/index.jsp">Inicio</a></li>
                        <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/LocalController?action=list">Explorar Locales</a></li>

                        <c:if test="${sessionScope.usuarioLogeado}">

                            <li class="nav-item">
                                <a class="nav-link" href="${pageContext.request.contextPath}/perfil">
                                    <i class="bi bi-person-circle me-1"></i> Hola, ${sessionScope.nombreUsuario}
                                </a>
                            </li>

                            <c:if test="${sessionScope.rolUsuario eq 'administrador'}">
                                <li class="nav-item">
                                    <a class="nav-link text-warning fw-bold" href="${pageContext.request.contextPath}/admin/dashboard">
                                        <i class="bi bi-gear-fill"></i> Dashboard
                                    </a>
                                </li>
                                <li class="nav-item ms-lg-3">
                                    <a class="btn btn-success" href="${pageContext.request.contextPath}/LocalController?action=add">
                                        <i class="bi bi-plus-circle-fill"></i> Agregar Local
                                    </a>
                                </li>
                            </c:if>

                            <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/LogoutServlet">Cerrar Sesión</a></li>
                            </c:if>

                        <c:if test="${not sessionScope.usuarioLogeado}">
                            <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/login.jsp">Iniciar Sesión</a></li>
                            <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/registro.jsp">Registrarse</a></li>
                            </c:if>
                    </ul>
                </div>
            </div>
        </nav>

        <div class="container py-5">

            <%-- ✅ INICIO: MEJORA DE MENSAJES DE RESPUESTA DEL SERVLET ✅ --%>
                        <c:if test="${not empty mensajeCreacion}">
                                <div class="alert alert-success alert-dismissible fade show" role="alert">
                                        <i class="bi bi-check-circle-fill me-2"></i> <strong>¡Éxito!</strong> ${mensajeCreacion}
                                        <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
                                    </div>
                    <%-- ⭐ AÑADIR: ELIMINAR EL ATRIBUTO DE SESIÓN INMEDIATAMENTE DESPUÉS DE MOSTRARLO ⭐ --%>
                    <c:remove var="mensajeCreacion" scope="session"/> 
                            </c:if>
                        <c:if test="${not empty mensajeReporte}">
                                <%-- Determinar el tipo de alerta basado en el contenido del mensaje --%>
                                <c:set var="alertClass" value="alert-success"/>
                                <c:if test="${fn:contains(mensajeReporte, 'No se pudo')}">
                                        <c:set var="alertClass" value="alert-warning"/>
                                    </c:if>

                                    <div class="alert ${alertClass} alert-dismissible fade show" role="alert">
                                        <i class="bi bi-info-circle-fill me-2"></i> ${mensajeReporte}
                                        <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
                                    </div>
                    <%-- ⭐ AÑADIR: ELIMINAR EL ATRIBUTO DE SESIÓN INMEDIATAMENTE DESPUÉS DE MOSTRARLO ⭐ --%>
                    <c:remove var="mensajeReporte" scope="session"/> 
                            </c:if>
                        <%-- ❌ FIN: MEJORA DE MENSAJES DE RESPUESTA DEL SERVLET ❌ --%>


            <div class="card shadow-lg mb-4">
                <div class="row g-0">

                    <div class="col-md-5">
                        <c:choose>
                            <c:when test="${not empty local.rutaImagen}">
                                <img src="${pageContext.request.contextPath}/${local.rutaImagen}" 
                                     class="img-local rounded-start" 
                                     alt="Imagen de ${local.nombre}">
                            </c:when>
                            <c:otherwise>
                                <div class="bg-light text-center h-100 d-flex flex-column align-items-center justify-content-center p-4 rounded-start">
                                    <i class="bi bi-image-fill fs-1 text-muted"></i>
                                    <p class="text-muted mt-2">Imagen no disponible</p>
                                </div>
                            </c:otherwise>
                        </c:choose>
                    </div>

                    <div class="col-md-7">
                        <div class="card-body p-4 position-relative">
                            <h1 class="card-title mb-3">${local.nombre}</h1>
                            <p class="text-muted"><i class="bi bi-geo-alt-fill me-1"></i> ${local.direccion}</p>

                            <div class="d-flex flex-wrap gap-2 mb-3">
                                <span class="badge text-bg-secondary"><i class="bi bi-tag-fill me-1"></i> ${local.categoria}</span>
                                <span class="badge text-bg-info"><i class="bi bi-cash me-1"></i> S/. ${local.precioEstimado}</span>

                                <c:if test="${local.descuentoPorcentaje > 0}">
                                    <span class="badge text-bg-danger"><i class="bi bi-piggy-bank-fill me-1"></i> ${local.descuentoPorcentaje}% OFF</span>
                                </c:if>
                            </div>

                            <hr>

                            <h5>Descripción</h5>
                            <p>${local.descripcion}</p>

                            <div class="rating-section">
                                <i class="bi bi-star-fill"></i> 
                                <%-- Asumo que 'local.ratingPromedio' es el campo correcto y lo formateo --%>
                                <span class="fs-6">${local.ratingPromedio != null ? String.format("%.1f", local.ratingPromedio) : '0.0'}</span>
                                <c:if test="${local.totalResenas != null && local.totalResenas > 0}">
                                    <span class="ms-2 opacity-75">(${local.totalResenas})</span>
                                </c:if>
                            </div>
                        </div>
                    </div>
                </div>
            </div>

            <%-- ✅ INICIO: MEJORA DE LA SECCIÓN DE CALIFICACIÓN (Formulario) ✅ --%>
            <div class="card shadow-sm mb-5">
                <div class="card-body">
                    <h4 class="mb-4 text-primary">
                        <i class="bi bi-pencil-square"></i> Deja tu valoración
                    </h4>

                    <c:choose>
                        <c:when test="${sessionScope.usuarioId != null}">
                            <form action="${pageContext.request.contextPath}/ValoracionServlet" method="post" class="needs-validation" novalidate>
                                <input type="hidden" name="localId" value="${local.id}">

                                <div class="mb-3">
                                    <label class="form-label d-block fw-bold">Puntaje:</label>
                                    <div class="star-rating">
                                        <input type="radio" id="star5" name="puntaje" value="5" required>
                                        <label for="star5" title="5 Estrellas (Excelente)">★</label>
                                        <input type="radio" id="star4" name="puntaje" value="4">
                                        <label for="star4" title="4 Estrellas (Muy bueno)">★</label>
                                        <input type="radio" id="star3" name="puntaje" value="3">
                                        <label for="star3" title="3 Estrellas (Regular)">★</label>
                                        <input type="radio" id="star2" name="puntaje" value="2">
                                        <label for="star2" title="2 Estrellas (Malo)">★</label>
                                        <input type="radio" id="star1" name="puntaje" value="1">
                                        <label for="star1" title="1 Estrella (Muy malo)">★</label>
                                    </div>
                                    <div class="invalid-feedback">
                                        Por favor, selecciona un puntaje.
                                    </div>
                                </div>

                                <div class="mb-3">
                                    <label class="form-label fw-bold">Comentario:</label>
                                    <textarea name="comentario" class="form-control" rows="3" required placeholder="Describe tu experiencia de forma honesta..."></textarea>
                                    <div class="invalid-feedback">
                                        El comentario no puede estar vacío.
                                    </div>
                                </div>

                                <button type="submit" class="btn btn-success btn-lg w-100">
                                    <i class="bi bi-send-fill"></i> Enviar valoración
                                </button>
                            </form>
                        </c:when>

                        <c:otherwise>
                            <div class="alert alert-warning mt-3 mb-0 text-center">
                                <i class="bi bi-exclamation-triangle-fill me-2"></i> Debes <a href="${pageContext.request.contextPath}/login.jsp" class="alert-link fw-bold">iniciar sesión</a> para dejar una valoración.
                            </div>
                        </c:otherwise>
                    </c:choose>
                </div>
            </div>
            <%-- ❌ FIN: MEJORA DE LA SECCIÓN DE CALIFICACIÓN (Formulario) ❌ --%>


            <%-- ✅ INICIO: MEJORA DE LA SECCIÓN DE VALORACIONES RECIENTES ✅ --%>
            <div class="card shadow-sm">
                <div class="card-body">
                    <h4 class="mb-4 text-secondary">
                        <i class="bi bi-chat-dots"></i> Valoraciones de la comunidad
                    </h4>

                    <c:choose>
                        <c:when test="${empty valoraciones}">
                            <div class="alert alert-light text-center fst-italic mb-0">
                                <i class="bi bi-info-circle me-1"></i> Sé el primero en dejar una valoración para ${local.nombre}.
                            </div>
                        </c:when>
                        <c:otherwise>
                            <c:forEach var="v" items="${valoraciones}">
                                <div class="border-bottom pb-3 mb-3">
                                    <div class="d-flex justify-content-between align-items-center">
                                        <%-- Estrellas dinámicas --%>
                                        <span class="fw-bold text-warning">
                                            <c:forEach begin="1" end="${v.puntaje}">⭐</c:forEach>
                                            <c:forEach begin="${v.puntaje + 1}" end="5"><span class="text-muted opacity-50">★</span></c:forEach>
                                            ${v.puntaje}/5
                                        </span>
                                        <%-- Formateo de fecha (asumo que 'fecha' ya viene formateada o es un String) --%>
                                        <small class="text-muted"><i class="bi bi-calendar"></i> ${v.fecha}</small>
                                    </div>
                                    <p class="mb-1 mt-2">${v.comentario}</p>
                                    <small class="text-muted">Publicado por Usuario #${v.usuarioId}</small>

                                    <c:if test="${sessionScope.usuarioId != null}">
                                        <c:choose>
                                            <%-- Mostrar el botón SOLO si:
                                                 1. No es su propia valoración.
                                                 2. La propiedad 'esReportadaPorUsuario' es nula o false.
                                            --%>
                                            <c:when test="${sessionScope.usuarioId != v.usuarioId && v.esReportadaPorUsuario != true}">
                                                <form action="${pageContext.request.contextPath}/ValoracionServlet" method="post" class="mt-2 d-inline-block">
                                                    <input type="hidden" name="valoracionId" value="${v.id}">
                                                    <input type="hidden" name="localId" value="${local.id}">
                                                    <button type="submit" name="action" value="reportar" class="btn btn-sm btn-outline-danger">
                                                        <i class="bi bi-flag-fill me-1"></i> Reportar
                                                    </button>
                                                </form>
                                            </c:when>

                                            <%-- Mensaje si ya reportó (La propiedad debe ser cargada como true) --%>
                                            <c:when test="${v.esReportadaPorUsuario == true}">
                                                <span class="badge text-bg-secondary mt-2"><i class="bi bi-check-circle-fill me-1"></i> Reportado</span>
                                            </c:when>

                                            <%-- otherwise: no muestra nada (es su reseña o v.esReportadaPorUsuario es null/false pero es su reseña) --%>
                                        </c:choose>
                                    </c:if>
                                </div>
                            </c:forEach>

                        </c:otherwise>
                    </c:choose>
                </div>
            </div>
            <%-- ❌ FIN: MEJORA DE LA SECCIÓN DE VALORACIONES RECIENTES ❌ --%>
        </div>

        <footer class="footer">
            <div class="container">
                <p>&copy; 2025 CalificaLocales. Todos los derechos reservados.</p>
                <p>Diseñado para la comunidad de Arequipa. | <a href="#">Contáctanos</a></p>
            </div>
        </footer>

        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

        <%-- JavaScript para la validación de Bootstrap --%>
        <script>
            (function () {
                'use strict'
                var forms = document.querySelectorAll('.needs-validation')
                Array.prototype.slice.call(forms)
                        .forEach(function (form) {
                            form.addEventListener('submit', function (event) {
                                if (!form.checkValidity()) {
                                    event.preventDefault()
                                    event.stopPropagation()
                                }
                                form.classList.add('was-validated')
                            }, false)
                        })
            })()
        </script>
    </body>
</html>