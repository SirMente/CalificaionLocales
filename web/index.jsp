<!DOCTYPE html>
<html lang="es">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <%
            HttpSession currentSession = request.getSession(false);
            boolean usuarioLogeado = (currentSession != null && currentSession.getAttribute("usuarioLogeado") != null);
            String rolUsuario = usuarioLogeado ? (String) currentSession.getAttribute("rolUsuario") : "";
        %>
        <title>CalificaLocales | Tu guía local en Arequipa</title>

        <!-- Bootstrap -->
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
        <!-- Iconos -->
        <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css" rel="stylesheet">
        <!-- Google Fonts -->
        <link href="https://fonts.googleapis.com/css2?family=Montserrat:wght@600;800&amp;family=Open+Sans:wght@400;600&amp;display=swap" rel="stylesheet" />

        <style>
            body {
                font-family: 'Open Sans', sans-serif;
                background-color: #f9fafc;
                color: #333;
            }
            /* NAVBAR */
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

            /* HERO SECTION */
            .hero {
                background: linear-gradient(rgba(0,0,0,0.5), rgba(0,0,0,0.5)),
                    url('https://blogs.ucontinental.edu.pe/wp-content/uploads/2024/08/arequipa-la-ciudad-que-desafia-volcanes-y-forja-arequipenos-que-nunca-se-rinden-universidad-continental-2.jpg')
                    no-repeat center center/cover;
                color: white;
                text-align: center;
                padding: 160px 20px;
            }
            .hero h1 {
                font-family: 'Montserrat', sans-serif;
                font-weight: 800;
                font-size: 58px;
                text-shadow: 2px 2px 6px rgba(0,0,0,0.6);
            }
            .hero p {
                font-size: 20px;
                max-width: 800px;
                margin: 20px auto;
            }
            .hero .btn {
                padding: 14px 30px;
                font-weight: 600;
                border-radius: 50px;
            }

            /* SECCIÓN COMO FUNCIONA */
            .how-it-works {
                padding: 80px 0;
                text-align: center;
            }
            .how-it-works h2 {
                font-family: 'Montserrat', sans-serif;
                font-weight: 700;
                font-size: 40px;
                margin-bottom: 50px;
                color: #2e7d32;
            }
            .step {
                padding: 30px;
                border-radius: 12px;
                background-color: #fff;
                box-shadow: 0 3px 10px rgba(0,0,0,0.1);
                transition: transform 0.3s;
            }
            .step:hover {
                transform: translateY(-5px);
            }
            .step i {
                font-size: 45px;
                color: #4CAF50;
                margin-bottom: 15px;
            }

            /* TESTIMONIOS */
            .testimonios {
                background-color: #f1f8e9;
                padding: 80px 0;
                text-align: center;
            }
            .testimonios h2 {
                font-family: 'Montserrat', sans-serif;
                color: #388e3c;
                margin-bottom: 50px;
            }
            .testimonial {
                background: white;
                border-radius: 15px;
                padding: 30px;
                max-width: 350px;
                margin: 0 auto;
                box-shadow: 0 3px 15px rgba(0,0,0,0.1);
                transition: transform 0.3s;
            }
            .testimonial:hover {
                transform: translateY(-5px);
            }
            .testimonial img {
                width: 80px;
                height: 80px;
                border-radius: 50%;
                margin-bottom: 15px;
            }
            .testimonial p {
                font-style: italic;
                color: #555;
            }
            .testimonial h5 {
                margin-top: 10px;
                font-weight: bold;
            }

            /* CALL TO ACTION */
            .cta {
                background: linear-gradient(135deg, #4CAF50, #007bff);
                color: white;
                text-align: center;
                padding: 80px 20px;
            }
            .cta h2 {
                font-family: 'Montserrat', sans-serif;
                font-size: 36px;
                margin-bottom: 20px;
            }
            .cta p {
                font-size: 18px;
                margin-bottom: 30px;
            }
            .cta .btn-light {
                color: #007bff;
                font-weight: 600;
            }

            /* FOOTER */
            footer {
                background-color: #212529;
                color: #bbb;
                text-align: center;
                padding: 30px 10px;
            }
        </style>
    </head>

    <body>

        <!-- Navbar -->
        <nav class="navbar navbar-expand-lg navbar-dark sticky-top">
            <div class="container">
                <a class="navbar-brand" href="#">CalificaL</a>
                <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
                    <span class="navbar-toggler-icon"></span>
                </button>

                <div class="collapse navbar-collapse justify-content-end" id="navbarNav">
                    <ul class="navbar-nav align-items-lg-center">
                        <li class="nav-item"><a class="nav-link" href="#">Inicio</a></li>
                        <li class="nav-item"><a class="nav-link" href="LocalController?action=list">Explorar Locales</a></li>
                        <li class="nav-item"><a class="nav-link" href="recompensas">Recompensas</a></li>

                        <% if (usuarioLogeado) {
                                String nombreUsuario = (String) currentSession.getAttribute("nombreUsuario");%>

                        <li class="nav-item"><a class="nav-link" href="<%= request.getContextPath()%>/perfil">
                                Hola, <%= nombreUsuario%>
                            </a></li>

                        <% if ("administrador".equals(rolUsuario)) {%>

                        <li class="nav-item">
                            <a class="nav-link text-warning fw-bold" href="<%= request.getContextPath()%>/admin/dashboard">
                                <i class="bi bi-gear-fill"></i> Dashboard
                            </a>
                        </li>

                        <li class="nav-item ms-lg-3">
                            <a class="btn btn-success" href="<%= request.getContextPath()%>/admin/local">
                                <i class="bi bi-plus-circle-fill"></i> Agregar Local
                            </a>
                        </li>
                        <% } %>

                        <li class="nav-item"><a class="nav-link" href="LogoutServlet">Cerrar Sesión</a></li>
                            <% } else { %>
                        <li class="nav-item"><a class="nav-link" href="login.jsp">Iniciar Sesión</a></li>
                        <li class="nav-item"><a class="nav-link" href="registro.jsp">Registrarse</a></li>
                            <% }%>
                    </ul>
                </div>
            </div>
        </nav>

        <!-- Hero Section -->
        <section class="hero">
            <h1>Descubre y Califica los Mejores Locales de Arequipa</h1>
            <p>Comparte tus experiencias y ayuda a otros a encontrar los mejores lugares para comer, beber y disfrutar.</p>
            <a href="LocalController?action=list" class="btn btn-success me-3">Explorar Locales</a>
            <a href="registro.jsp" class="btn btn-outline-light">Únete Gratis</a>
        </section>

        <!-- Cómo Funciona -->
        <section class="how-it-works container">
            <h2>¿Cómo Funciona?</h2>
            <div class="row gy-4">
                <div class="col-md-4">
                    <div class="step">
                        <i class="bi bi-search"></i>
                        <h4>Encuentra un Local</h4>
                        <p>Busca por nombre o categoría el lugar que deseas calificar.</p>
                    </div>
                </div>
                <div class="col-md-4">
                    <div class="step">
                        <i class="bi bi-star-fill"></i>
                        <h4>Deja tu Opinión</h4>
                        <p>Califica tu experiencia y deja un comentario para ayudar a otros usuarios.</p>
                    </div>
                </div>
                <div class="col-md-4">
                    <div class="step">
                        <i class="bi bi-geo-alt"></i>
                        <h4>Descubre Nuevos Lugares</h4>
                        <p>Explora los locales mejor valorados por la comunidad.</p>
                    </div>
                </div>
            </div>
        </section>

        <!-- Testimonios -->
        <section class="testimonios">
            <div class="container">
                <h2>Lo que dicen nuestros usuarios</h2>
                <div class="row gy-4 justify-content-center">
                    <div class="col-md-4">
                        <div class="testimonial">
                            <img src="https://randomuser.me/api/portraits/women/44.jpg" alt="Usuario 1">
                            <p>?Gracias a CalificaL descubrí lugares increíbles que no conocía. Las reseñas son muy útiles.?</p>
                            <h5>- Mariana C.</h5>
                        </div>
                    </div>
                    <div class="col-md-4">
                        <div class="testimonial">
                            <img src="https://randomuser.me/api/portraits/men/21.jpg" alt="Usuario 2">
                            <p>?La interfaz es fácil de usar y me encanta poder compartir mis experiencias con otros.?</p>
                            <h5>- Carlos R.</h5>
                        </div>
                    </div>
                    <div class="col-md-4">
                        <div class="testimonial">
                            <img src="https://randomuser.me/api/portraits/men/34.jpg" alt="Usuario 3">
                            <p>?Excelente app. Ahora siempre reviso las valoraciones antes de probar un nuevo local.?</p>
                            <h5>- Jorge M.</h5>
                        </div>
                    </div>
                </div>
            </div>
        </section>

        <!-- Call To Action -->
        <section class="cta">
            <h2>¿Listo para calificar tus locales favoritos?</h2>
            <p>Únete hoy y forma parte de la comunidad que mejora la experiencia local en Arequipa.</p>
            <a href="registro.jsp" class="btn btn-light">Comienza Ahora</a>
        </section>

        <!-- Footer -->
        <footer>
            <p>&copy; 2025 CalificaLocales. Todos los derechos reservados.</p>
            <p>UTP? para Arequipa</p>
        </footer>

        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
    </body>
</html>
