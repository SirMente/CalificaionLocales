package com.calificacionlocales.servlets;

import com.calificacionlocales.dao.impl.RecompensaDAOImpl;
import com.calificacionlocales.dao.impl.UsuarioDAOImpl;
import com.calificacionlocales.dto.RecompensaDTO;
import java.io.IOException;
import java.sql.SQLException;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/recompensas")
public class RecompensasServlet extends HttpServlet {

    private RecompensaDAOImpl recompensaDAO = new RecompensaDAOImpl();
    private UsuarioDAOImpl usuarioDAO = new UsuarioDAOImpl();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        // Asumimos que el usuario está logueado
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("usuarioId") == null) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }

        // Obtener el ID del usuario logueado
        Integer usuarioId = (Integer) session.getAttribute("usuarioId");
        String action = request.getParameter("action");

        try {
            // ⭐ 1. Obtener y establecer los puntos del usuario en la sesión
            // (Asume que UsuarioDAOImpl tiene un método para obtener puntos por ID)
            int puntosActuales = usuarioDAO.getPuntosByUserId(usuarioId); // ⭐ NUEVA LÍNEA CLAVE
            session.setAttribute("puntosUsuario", puntosActuales); // ⭐ Almacenar en sesión

            if ("canjear".equals(action)) {
                doPost(request, response);
                return;
            }
            
            // 2. Acción por defecto: Listar recompensas
            List<RecompensaDTO> recompensas = recompensaDAO.findAllActive();
            request.setAttribute("recompensas", recompensas);
            
        } catch (SQLException e) {
            e.printStackTrace();
            request.setAttribute("error", "Error al cargar los datos: " + e.getMessage());
        }
        
        request.getRequestDispatcher("/usuario/recompensas.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        HttpSession session = request.getSession(false);
        Integer usuarioId = (Integer) session.getAttribute("usuarioId");
        
        String recompensaIdStr = request.getParameter("recompensaId");
        String puntosStr = request.getParameter("puntosRequeridos");
        
        String mensaje;
        String tipoMensaje;

        try {
            int recompensaId = Integer.parseInt(recompensaIdStr);
            int puntosRequeridos = Integer.parseInt(puntosStr);

            if (recompensaDAO.canjearRecompensa(usuarioId, recompensaId, puntosRequeridos)) {
                mensaje = "¡Canje exitoso! Revisa tu historial de canjes para ver tu código.";
                tipoMensaje = "success";
            } else {
                mensaje = "Canje fallido: Puntos insuficientes o recompensa no disponible.";
                tipoMensaje = "danger";
            }

        } catch (NumberFormatException e) {
            mensaje = "Error: Parámetros inválidos para el canje.";
            tipoMensaje = "danger";
        } catch (SQLException e) {
            e.printStackTrace();
            mensaje = "Error de base de datos durante el canje.";
            tipoMensaje = "danger";
        }
        
        session.setAttribute("mensaje", mensaje);
        session.setAttribute("tipoMensaje", tipoMensaje);
        // Redirigir a GET para limpiar la URL y mostrar el mensaje
        response.sendRedirect(request.getContextPath() + "/recompensas");
    }
}