<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Iniciar Sesión - CalificaLocales</title>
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

        .login-container {
            background-color: #ffffff;
            padding: 40px;
            border-radius: 10px;
            box-shadow: 0 5px 20px rgba(0, 0, 0, 0.1);
            width: 100%;
            max-width: 450px;
            text-align: center;
        }

        .login-container h2 {
            font-family: 'Montserrat', sans-serif;
            font-size: 32px;
            color: #3a3a3a;
            margin-bottom: 20px;
        }

        .login-form label {
            display: block;
            text-align: left;
            margin-bottom: 8px;
            font-weight: 600;
            color: #555;
        }

        .login-form input {
            width: calc(100% - 20px);
            padding: 12px;
            margin-bottom: 20px;
            border: 1px solid #ccc;
            border-radius: 5px;
            font-size: 16px;
        }

        .login-form button {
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

        .login-form button:hover {
            background-color: #45a049;
        }

        .registro-link {
            margin-top: 20px;
            font-size: 14px;
        }

        .registro-link a {
            color: #4CAF50;
            text-decoration: none;
            font-weight: 600;
        }

        .registro-link a:hover {
            text-decoration: underline;
        }

        .error-message {
            color: #d32f2f;
            background-color: #ffebee;
            padding: 10px;
            border-radius: 5px;
            margin-bottom: 20px;
        }
    </style>
</head>
<body>

    <div class="login-container">

        <%-- 🔔 ALERTAS DINÁMICAS --%>
        <%
            String error = request.getParameter("error");
            String login = request.getParameter("login");
        %>

        <% if ("credenciales_invalidas".equals(error)) { %>
            <div class="error-message">
                ❌ Credenciales incorrectas. Verifica tu correo y contraseña.
            </div>
        <% } else if ("exitoso".equals(login)) { %>
            <div style="color:#2e7d32; background-color:#e8f5e9; padding:10px; border-radius:5px; margin-bottom:20px;">
                ✅ Inicio de sesión exitoso. ¡Bienvenido!
            </div>
        <% } %>

        <h2>Iniciar Sesión</h2>
        <form class="login-form" action="LoginServlet" method="POST">
            <label for="email">Correo electrónico:</label>
            <input type="email" id="email" name="email" required>

            <label for="password">Contraseña:</label>
            <input type="password" id="password" name="password" required>

            <button type="submit">Iniciar Sesión</button>
        </form>
        <p class="registro-link">¿No tienes una cuenta? <a href="registro.jsp">Regístrate</a></p>
    </div>

</body>
</html>
