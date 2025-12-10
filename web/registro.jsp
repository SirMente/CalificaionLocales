<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="es">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Registro - CalificaLocales</title>
        <link href="https://fonts.googleapis.com/css2?family=Montserrat:wght@400;700&family=Open+Sans:wght@400;600&display=swap" rel="stylesheet">
        <style>
            body {
                font-family: 'Open Sans', sans-serif;
                background-color: #f4f7f6;
                margin: 0;
                padding: 0;
                display: flex;
                flex-direction: column;
                align-items: center;
                justify-content: center;
                min-height: 100vh;
            }

            .registro-container {
                background-color: #ffffff;
                padding: 40px;
                border-radius: 10px;
                box-shadow: 0 5px 20px rgba(0, 0, 0, 0.1);
                width: 100%;
                max-width: 450px;
                text-align: center;
            }

            .registro-container h2 {
                font-family: 'Montserrat', sans-serif;
                font-size: 32px;
                color: #3a3a3a;
                margin-bottom: 20px;
            }

            .registro-form label {
                display: block;
                text-align: left;
                margin-bottom: 8px;
                font-weight: 600;
                color: #555;
            }

            .registro-form input {
                width: calc(100% - 20px);
                padding: 12px;
                margin-bottom: 20px;
                border: 1px solid #ccc;
                border-radius: 5px;
                font-size: 16px;
            }

            .registro-form button {
                width: 100%;
                padding: 15px;
                background-color: #4CAF50;
                color: white;
                border: none;
                border-radius: 5px;
                font-size: 18px;
                font-weight: bold;
                cursor: pointer;
                transition: background-color 0.3s ease;
            }

            .registro-form button:hover {
                background-color: #45a049;
            }

            .login-link {
                margin-top: 20px;
                font-size: 14px;
            }

            .login-link a {
                color: #4CAF50;
                text-decoration: none;
                font-weight: 600;
            }

            .login-link a:hover {
                text-decoration: underline;
            }

            /* ALERTAS */
            .alerta {
                padding: 12px;
                border-radius: 6px;
                margin-bottom: 20px;
                font-weight: bold;
            }

            .alerta-error {
                color: #d32f2f;
                background-color: #ffebee;
            }

            .alerta-exito {
                color: #2e7d32;
                background-color: #e8f5e9;
            }
        </style>
    </head>
    <body>

        <div class="registro-container">

            <%-- 🔔 ALERTAS DINÁMICAS --%>
            <%
                String error = request.getParameter("error");
            %>

            <% if ("passwords_no_coinciden".equals(error)) { %>
            <div class="alerta alerta-error">❌ Las contraseñas no coinciden. Inténtalo de nuevo.</div>
            <% } else if ("email_existente".equals(error)) { %>
            <div class="alerta alerta-error">⚠️ El correo ya está registrado. Usa otro.</div>
            <% } else if ("no_se_pudo_registrar".equals(error)) { %>
            <div class="alerta alerta-error">⚠️ No se pudo completar el registro. Intenta más tarde.</div>
            <% }%>

            <h2>Crear Cuenta</h2>
            <form class="registro-form" action="RegistroServlet" method="POST">
                <label for="nombre">Nombre de usuario:</label>
                <input type="text" id="nombre" name="nombre" required>

                <label for="email">Correo electrónico:</label>
                <input type="email" id="email" name="email" required>

                <label for="password">Contraseña:</label>
                <input type="password" id="password" name="password" required>

                <label for="confirm-password">Confirmar contraseña:</label>
                <input type="password" id="confirm-password" name="confirm-password" required>

                <button type="submit">Registrarse</button>
            </form>

            <p class="login-link">¿Ya tienes una cuenta? <a href="login.jsp">Iniciar sesión</a></p>
        </div>

    </body>
</html>
