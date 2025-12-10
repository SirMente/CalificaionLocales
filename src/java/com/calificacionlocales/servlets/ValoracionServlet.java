package com.calificacionlocales.servlets;

import com.calificacionlocales.dao.ValoracionDAO; 
import com.calificacionlocales.dao.impl.ValoracionDAOImpl; 
import com.calificacionlocales.util.DBUtil;
import java.io.IOException;
import java.sql.*;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet(name = "ValoracionServlet", urlPatterns = {"/ValoracionServlet"})
public class ValoracionServlet extends HttpServlet {

    private ValoracionDAO valoracionDAO; 

    @Override
    public void init() throws ServletException {
        super.init();
        this.valoracionDAO = new ValoracionDAOImpl(); 
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        // 🔹 1️⃣ VALIDACIÓN DE SESIÓN REFORZADA 
        // ------------------------------------
        // Verificar si la sesión es válida Y si el ID de usuario existe.
        if (session == null || session.getAttribute("usuarioId") == null) {
            // Usamos 'login.jsp' con getContextPath() para asegurar la ruta correcta.
            // Nota: Es mejor usar getContextPath() al redirigir.
            response.sendRedirect(request.getContextPath() + "/login.jsp?error=debes_iniciar_sesion");
            return;
        }

        // Recuperar el ID de usuario de la sesión
        Integer usuarioId = (Integer) session.getAttribute("usuarioId"); 

        // ------------------------------------
        
        // 🔹 2️⃣ Determinar acción: reportar o crear valoración
        String action = request.getParameter("action");
        Integer localId = null; 

        try {
            if ("reportar".equals(action)) {
                
                // 🔹 Lógica de Reporte
                Integer valoracionId = Integer.parseInt(request.getParameter("valoracionId"));
                localId = Integer.parseInt(request.getParameter("localId")); 

                boolean reportadoExitosamente = valoracionDAO.reportarValoracionUnico(valoracionId, usuarioId);

                if (reportadoExitosamente) {
                    session.setAttribute("mensajeReporte", "Reporte registrado correctamente. Será revisado pronto.");
                } else {
                    session.setAttribute("mensajeReporte", "No se pudo registrar el reporte (ya lo reportaste o eres el autor).");
                }
                
                // Redirigir de vuelta al detalle del local
                response.sendRedirect(request.getContextPath() + "/LocalController?action=detail&id=" + localId);
                return;

            } else {
                
                // 🔹 Lógica de Creación de nueva valoración
                localId = Integer.parseInt(request.getParameter("localId"));
                int puntaje = Integer.parseInt(request.getParameter("puntaje"));
                String comentario = request.getParameter("comentario");

                valoracionDAO.insertarValoracionYActualizarLocal(usuarioId, localId, puntaje, comentario);
                
                session.setAttribute("mensajeCreacion", "Valoración enviada. Se publicará tras la moderación.");
                response.sendRedirect(request.getContextPath() + "/LocalController?action=detail&id=" + localId);
            }

        } catch (NumberFormatException e) {
            // Error de formato, ejemplo: localId o puntaje no es un número
            response.sendRedirect(request.getContextPath() + "/index.jsp?error=datos_invalidos");
        } catch (SQLException e) {
            // Error de base de datos
            e.printStackTrace();
            String redirectUrl = (localId != null) ? 
                request.getContextPath() + "/LocalController?action=detail&id=" + localId + "&error=bd" : 
                request.getContextPath() + "/LocalController?action=list&error=bd";
            response.sendRedirect(redirectUrl);
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect(request.getContextPath() + "/LocalController?action=list&error=general");
        }
    }
}