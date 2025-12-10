<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html lang="es">
    <head>
        <meta charset="UTF-8">
        <title>Explorar Locales - CalificaLocales</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
        <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css" rel="stylesheet">
        <link href="https://fonts.googleapis.com/css2?family=Montserrat:wght@600;800&family=Open+Sans:wght@400;600&display=swap" rel="stylesheet">

        <style>
            /* --- ESTILOS GENERALES --- */
            body {
                font-family: 'Open Sans', sans-serif;
                background-color: #f9fafc;
                color: #333;
                min-height: 100vh;
                display: flex;
                flex-direction: column;
            }
            .navbar { background-color: #212529; }
            .navbar .navbar-brand { color: #4CAF50; font-family: 'Montserrat', sans-serif; font-weight: 700; font-size: 28px; }
            .footer { background-color: #222; color: #bbb; text-align: center; padding: 40px 20px; font-size: 14px; border-top: 1px solid #333; margin-top: auto; }

            /* --- ESTILOS DE CARDS MEJORADOS --- */
            .local-card {
                border: none;
                border-radius: 1rem;
                transition: transform 0.3s ease, box-shadow 0.3s ease;
                height: 100%;
                overflow: hidden;
            }
            .local-card:hover {
                transform: translateY(-8px);
                box-shadow: 0 12px 25px rgba(0, 0, 0, 0.15);
            }
            .card-img-container {
                height: 200px;
                overflow: hidden;
            }
            .card-img-container .card-img-top {
                width: 100%;
                height: 100%;
                object-fit: cover;
                transition: transform 0.5s;
            }
            .local-card:hover .card-img-top {
                transform: scale(1.05);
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
            /* Descuento Badge Estilos */
            .discount-badge {
                position: absolute;
                top: 15px;
                left: 15px;
                background-color: #dc3545; /* Rojo */
                color: white;
                padding: 5px 12px;
                border-radius: 8px;
                font-weight: bold;
                box-shadow: 0 2px 8px rgba(0, 0, 0, 0.2);
            }
            
            /* Estrellas Visuales */
            .star-rating {
                font-size: 1.1rem;
                color: gold;
            }
            .star-rating .bi-star-fill, .star-rating .bi-star-half {
                color: gold;
            }
            .star-rating .bi-star {
                color: #ccc; /* Estrellas vacías grises */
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
                        <li class="nav-item"><a class="nav-link active fw-bold" href="LocalController?action=list">Explorar Locales</a></li>
                        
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
                                    <a class="btn btn-success" href="LocalController?action=add">
                                        <i class="bi bi-plus-circle-fill"></i> Agregar Local
                                    </a>
                                </li>
                            </c:if>
                            
                            <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/LogoutServlet">Cerrar Sesión</a></li>
                        </c:if>

                        <c:if test="${not sessionScope.usuarioLogeado}">
                            <li class="nav-item"><a class="nav-link" href="login.jsp">Iniciar Sesión</a></li>
                            <li class="nav-item"><a class="nav-link" href="registro.jsp">Registrarse</a></li>
                        </c:if>
                    </ul>
                </div>
            </div>
        </nav>

        <div class="container mt-5 mb-5">
            <h1 class="mb-4 text-center fw-bold text-success">
                <i class="bi bi-search"></i> Encuentra el local perfecto
            </h1>

            <form action="LocalController" method="GET" class="mb-5 p-4 shadow-sm bg-white rounded-3 border">
                <input type="hidden" name="action" value="list">
                <div class="row g-3 align-items-end">
                    
                    <div class="col-md-7">
                        <label for="search" class="form-label fw-bold">Buscar por Nombre o Dirección</label>
                        <div class="input-group">
                            <span class="input-group-text"><i class="bi bi-funnel"></i></span>
                            <input type="text" class="form-control form-control-lg" id="search" name="search" 
                                   placeholder="Ej: Pollería El Buen Sabor" value="${param.search}">
                        </div>
                    </div>

                    <div class="col-md-3">
                        <label for="categoria" class="form-label fw-bold">Categoría</label>
                        <select class="form-select form-select-lg" id="categoria" name="categoria">
                            <option value="">Todas las Categorías</option>
                            <%-- 
                                DEBES TENER UNA LISTA DE CATEGORÍAS (ej. categoriasList) 
                                CARGADA EN TU CONTROLLER Y PASADA AL REQUEST
                            --%>
                            <c:forEach var="cat" items="${categoriasList}">
                                <option value="${cat}" <c:if test="${param.categoria == cat}">selected</c:if>>
                                    ${cat}
                                </option>
                            </c:forEach>
                        </select>
                    </div>
                    
                    <div class="col-md-2 d-grid">
                        <button type="submit" class="btn btn-success btn-lg">
                            <i class="bi bi-search"></i> Buscar
                        </button>
                    </div>
                </div>
            </form>
            <div class="row">
                <c:choose>
                    <c:when test="${not empty locales}">
                        <c:forEach var="l" items="${locales}">
                            <div class="col-md-6 col-lg-4 mb-4">
                                <div class="card local-card shadow">

                                    <div class="card-img-container">
                                        <img src="${pageContext.request.contextPath}/${l.rutaImagen}"
                                             class="card-img-top" alt="${l.nombre}">
                                        
                                        <%-- Descuento Badge (Si aplica) --%>
                                        <c:if test="${l.descuentoPorcentaje > 0}">
                                            <span class="discount-badge">-${l.descuentoPorcentaje}%</span>
                                        </c:if>

                                        <%-- Rating Badge (Siempre visible) --%>
                                        <div class="rating-section">
                                            <%-- 
                                                Asumo que tienes el atributo 'l.ratingPromedio' y 'l.totalResenas'
                                                Si no lo tienes, deberás cargarlo en tu Controller
                                            --%>
                                            <i class="bi bi-star-fill"></i> 
                                            <span class="fs-6">${l.ratingPromedio != null ? l.ratingPromedio : '0.0'}</span>
                                        </div>
                                    </div>

                                    <div class="card-body">
                                        <h5 class="card-title text-dark fw-bold">${l.nombre}</h5>
                                        
                                        <%-- Estrellas Visuales --%>
                                        <div class="star-rating mb-2">
                                            <c:set var="rating" value="${l.ratingPromedio != null ? l.ratingPromedio : 0.0}" />
                                            
                                            <c:forEach begin="1" end="5" var="i">
                                                <c:choose>
                                                    <c:when test="${rating >= i}">
                                                        <i class="bi bi-star-fill"></i>
                                                    </c:when>
                                                    <c:when test="${rating > (i - 1) && rating < i}">
                                                        <i class="bi bi-star-half"></i>
                                                    </c:when>
                                                    <c:otherwise>
                                                        <i class="bi bi-star"></i>
                                                    </c:otherwise>
                                                </c:choose>
                                            </c:forEach>
                                            <small class="text-muted ms-2">(${l.totalResenas != null ? l.totalResenas : 0} reseñas)</small>
                                        </div>

                                        <p class="card-text text-muted mb-3">
                                            <i class="bi bi-tag-fill me-1"></i> ${l.categoria} <br>
                                            <i class="bi bi-geo-alt-fill me-1"></i> ${l.direccion} <br>
                                            <i class="bi bi-cash me-1"></i> S/. <fmt:formatNumber value="${l.precioEstimado}" pattern="0.00"/>
                                        </p>
                                        
                                        <a href="LocalController?action=detail&id=${l.id}" class="btn btn-primary mt-auto">
                                            <i class="bi bi-box-arrow-in-right"></i> Ver detalles y reseñas
                                        </a>
                                    </div>
                                </div>
                            </div>
                        </c:forEach>
                    </c:when>
                    <c:otherwise>
                        <div class="alert alert-warning text-center mt-4">
                            <i class="bi bi-exclamation-triangle-fill"></i> No se encontraron locales con los criterios de búsqueda.
                        </div>
                    </c:otherwise>
                </c:choose>
            </div>
            
            <%-- Mensaje de no resultados (Mantenido) --%>
            <c:if test="${empty locales and empty param.search}">
                <div class="alert alert-warning text-center">
                    No se encontraron locales registrados aún.
                </div>
            </c:if>
        </div>

        <footer class="footer">
            <div class="container">
                <p>&copy; 2025 CalificaLocales. Todos los derechos reservados.</p>
                <p>Diseñado para la comunidad de Arequipa. | <a href="#">Contáctanos</a></p>
            </div>
        </footer>

        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
    </body>
</html>