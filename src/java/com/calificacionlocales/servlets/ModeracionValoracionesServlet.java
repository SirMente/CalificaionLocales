package com.calificacionlocales.servlets;

import com.calificacionlocales.dao.impl.UsuarioDAOImpl;
import com.calificacionlocales.dao.impl.ValoracionDAOImpl;
import com.calificacionlocales.util.DBUtil;
import java.io.IOException;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/admin/valoraciones/list")
public class ModeracionValoracionesServlet extends HttpServlet {

    // Instancias de DAO para las operaciones de negocio
    private ValoracionDAOImpl valoracionDAO = new ValoracionDAOImpl();
    private UsuarioDAOImpl usuarioDAO = new UsuarioDAOImpl();

    // DTO interno para el JSP (Es el mismo que tú definiste)
    public static class Valoracion {
        private int idValoracion;
        private String usuario;
        private String local;
        private String comentario;
        private int puntaje;
        private int reportes;
        
        // Constructor, getters, y setters (omito para brevedad, pero ya los tenías)
        public Valoracion(int idValoracion, String usuario, String local, String comentario, int puntaje, int reportes) {
            this.idValoracion = idValoracion;
            this.usuario = usuario;
            this.local = local;
            this.comentario = comentario;
            this.puntaje = puntaje;
            this.reportes = reportes;
        }

        public int getIdValoracion() { return idValoracion; }
        public String getUsuario() { return usuario; }
        public String getLocal() { return local; }
        public String getComentario() { return comentario; }
        public int getPuntaje() { return puntaje; }
        public int getReportes() { return reportes; }
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");
        String idStr = request.getParameter("id");

        // 1. Procesar aprobación o rechazo
        if (action != null && idStr != null) {
            try {
                int idValoracion = Integer.parseInt(idStr);
                
                if ("aprobar".equals(action)) {
                    // Acción: Aprobado (+5 puntos)
                    cambiarEstado(idValoracion, "aprobado"); // Cambia estado y resetea reportes
                    ajustarPuntosUsuario(idValoracion, 5); // Suma 5 puntos
                    request.setAttribute("mensaje", "✅ Reseña aprobada. Se han sumado 5 puntos al usuario.");
                    
                } else if ("rechazar".equals(action)) {
                    // Acción: Rechazado (-5 puntos)
                    cambiarEstado(idValoracion, "rechazado"); // Cambia estado y resetea reportes
                    ajustarPuntosUsuario(idValoracion, -5); // Resta 5 puntos
                    request.setAttribute("mensaje", "❌ Reseña rechazada. Se han restado 5 puntos al usuario.");
                }
                
            } catch (NumberFormatException e) {
                request.setAttribute("mensaje", "Error: ID de valoración inválido.");
            } catch (SQLException e) {
                 e.printStackTrace();
                 request.setAttribute("mensaje", "Error de Base de Datos al intentar moderar la valoración.");
            }
        }

        // 2. Listar todas las valoraciones pendientes o con reportes
        List<Valoracion> valoracionesPendientes = new ArrayList<>();
        
        // SQL para obtener las valoraciones, uniendo tablas para obtener nombres
        String sql = "SELECT v.id AS idValoracion, u.nombre AS usuario, l.nombre AS local, "
                    + "v.comentario, v.puntaje, v.reportes "
                    + "FROM valoraciones v "
                    + "JOIN usuarios u ON v.usuario_id = u.id_usuario "
                    + "JOIN locales l ON v.local_id = l.id "
                    + "WHERE v.estado = 'pendiente' OR v.reportes > 0 "
                    + "ORDER BY v.fecha DESC LIMIT 50";

        try (Connection conn = DBUtil.getConnection(); 
             PreparedStatement ps = conn.prepareStatement(sql); 
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                valoracionesPendientes.add(new Valoracion(
                    rs.getInt("idValoracion"), 
                    rs.getString("usuario"), 
                    rs.getString("local"), 
                    rs.getString("comentario"), 
                    rs.getInt("puntaje"),
                    rs.getInt("reportes")
                ));
            }

        } catch (SQLException e) {
            e.printStackTrace();
            request.setAttribute("error", "Error al cargar las valoraciones: " + e.getMessage());
        }

        // 3. Despachar a la vista JSP
        request.setAttribute("valoracionesPendientes", valoracionesPendientes);
        request.getRequestDispatcher("/admin/moderacionValoraciones.jsp").forward(request, response);
    }
    
    // -------------------------------------------------------------------------
    // MÉTODOS AUXILIARES
    // -------------------------------------------------------------------------

    /**
     * Cambia el estado de la valoración y resetea el contador de reportes a 0.
     * @param idValoracion ID de la valoración.
     * @param estado El nuevo estado ('aprobado' o 'rechazado').
     */
    private void cambiarEstado(int idValoracion, String estado) throws SQLException {
        // ⭐ Uso de la Conexión en el Servlet solo para la actualización de estado simple.
        try (Connection conn = DBUtil.getConnection(); 
             PreparedStatement ps = conn.prepareStatement("UPDATE valoraciones SET estado=?, reportes=0 WHERE id=?")) { 
            ps.setString(1, estado);
            ps.setInt(2, idValoracion);
            ps.executeUpdate();
        } 
    }

    /**
     * Obtiene el ID del usuario de la valoración y llama al UsuarioDAO para ajustar sus puntos.
     * @param idValoracion ID de la valoración.
     * @param puntosAjuste La cantidad de puntos a sumar (positivo) o restar (negativo).
     */
    private void ajustarPuntosUsuario(int idValoracion, int puntosAjuste) throws SQLException {
        int usuarioId = 0;
        
        // 1. Obtener el ID del usuario
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement("SELECT usuario_id FROM valoraciones WHERE id=?")) {
            
            ps.setInt(1, idValoracion);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    usuarioId = rs.getInt("usuario_id");
                }
            }
        }
        
        // 2. Ajustar los puntos usando el DAO
        if (usuarioId > 0) {
            // Llama al método corregido en UsuarioDAOImpl
            usuarioDAO.actualizarPuntosUsuario(usuarioId, puntosAjuste); 
        }
    }
}