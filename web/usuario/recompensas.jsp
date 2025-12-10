<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="es">
    <head>
        <meta charset="UTF-8">
        <title>Canjear Recompensas - CalificaLocales</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
        <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css" rel="stylesheet">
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
            .navbar {
                background-color: #212529;
            }
            .navbar .navbar-brand {
                color: #4CAF50;
                font-family: 'Montserrat', sans-serif;
                font-weight: 700;
                font-size: 28px;
            }
            .footer {
                background-color: #222;
                color: #bbb;
                text-align: center;
                padding: 40px 20px;
                font-size: 14px;
                border-top: 1px solid #333;
                margin-top: auto;
            }

            /* Estilos de la barra lateral (adaptados del dashboard) */
            #sidebar {
                width: 250px;
                height: 100vh;
                position: fixed;
                background-color: #212529;
                color: #fff;
                padding-top: 20px;
            }
            #sidebar .nav-link {
                color: #adb5bd;
                padding: 10px 15px;
                margin-bottom: 5px;
            }
            #sidebar .nav-link.active {
                background-color: #4CAF50;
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
            @media (max-width: 768px) {
                #sidebar {
                    display: none;
                }
                #content {
                    margin-left: 0;
                }
            }
            /* Estilo específico para las tarjetas de recompensa */
            .reward-card {
                border-left: 5px solid #4CAF50;
                transition: transform 0.2s;
            }
            .reward-card:hover {
                transform: translateY(-5px);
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

        <div id="content">
            <h1 class="mb-4 text-dark"><i class="bi bi-gift"></i> Centro de Recompensas</h1>

            <c:if test="${not empty sessionScope.mensaje}">
                <div class="alert alert-${sessionScope.tipoMensaje} alert-dismissible fade show" role="alert">
                    ${sessionScope.mensaje}
                    <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
                </div>
                <%-- Limpiar mensajes después de mostrarlos --%>
                <c:remove var="mensaje" scope="session"/>
                <c:remove var="tipoMensaje" scope="session"/>
            </c:if>

            <c:if test="${not empty requestScope.error}">
                <div class="alert alert-danger" role="alert">${requestScope.error}</div>
            </c:if>

            <div class="row">
                <div class="col-md-4 mb-4">
                    <div class="card shadow-sm text-center border-info">
                        <div class="card-body">
                            <h5 class="card-title text-info"><i class="bi bi-star-fill"></i> Tus Puntos</h5>
                            <%-- Aquí se mostraría el total de puntos del usuario logueado. 
                                Asumo que tienes el atributo 'puntosUsuario' en sesión o request --%>
                            <p class="fs-1 fw-bold">${sessionScope.puntosUsuario != null ? sessionScope.puntosUsuario : 'N/A'}</p>
                            <p class="card-text text-muted">Gana más puntos valorando locales y reportando contenido inapropiado.</p>
                        </div>
                    </div>
                </div>

                <c:choose>
                    <c:when test="${not empty recompensas}">
                        <c:forEach var="recompensa" items="${recompensas}">
                            <div class="col-md-4 mb-4">
                                <div class="card shadow-sm reward-card h-100">
                                    <div class="card-body">
                                        <h5 class="card-title text-success"><i class="bi bi-cash-stack"></i> ${recompensa.nombre}</h5>
                                        <p class="card-text text-muted">${recompensa.descripcion}</p>
                                        <hr>
                                        <p class="fw-bold mb-2">
                                            <i class="bi bi-diamond-fill text-warning"></i> 
                                            ${recompensa.puntosRequeridos} Puntos
                                        </p>

                                        <%-- Formulario de Canje (Usa POST) --%>
                                        <form method="POST" action="${pageContext.request.contextPath}/recompensas">
                                            <input type="hidden" name="action" value="canjear">
                                            <input type="hidden" name="recompensaId" value="${recompensa.id}">
                                            <input type="hidden" name="puntosRequeridos" value="${recompensa.puntosRequeridos}">

                                            <%-- Habilitar/Deshabilitar el botón basado en puntos del usuario --%>
                                            <c:set var="canBeRedeemed" value="${sessionScope.puntosUsuario >= recompensa.puntosRequeridos}"/>

                                            <button type="submit" class="btn ${canBeRedeemed ? 'btn-success' : 'btn-secondary'}" 
                                                    ${canBeRedeemed ? '' : 'disabled'}>
                                                <i class="bi ${canBeRedeemed ? 'bi-check-circle' : 'bi-x-circle'}"></i> 
                                                ${canBeRedeemed ? 'Canjear Ahora' : 'Puntos Insuficientes'}
                                            </button>
                                        </form>
                                    </div>
                                </div>
                            </div>
                        </c:forEach>
                    </c:when>
                    <c:otherwise>
                        <div class="col-12">
                            <div class="alert alert-info text-center" role="alert">
                                <i class="bi bi-info-circle"></i> Actualmente no hay recompensas activas disponibles.
                            </div>
                        </div>
                    </c:otherwise>
                </c:choose>
            </div>
        </div>

        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
    </body>
</html>