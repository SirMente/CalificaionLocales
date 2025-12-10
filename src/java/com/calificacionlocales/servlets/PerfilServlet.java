package com.calificacionlocales.servlets;

import com.calificacionlocales.util.DBUtil;
import com.calificalocales.model.Usuario;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.time.LocalDateTime;
import java.util.logging.Level;
import java.util.logging.Logger;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/perfil")
public class PerfilServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private static final Logger LOGGER = Logger.getLogger(PerfilServlet.class.getName());

    // --- Obtener usuario completo desde DB
    private Usuario obtenerUsuarioCompleto(int userId) {
        String sql = "SELECT nombre, email, password, rol, puntos, fecha_registro FROM usuarios WHERE id_usuario = ?";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setInt(1, userId);
            try (ResultSet rs = pstmt.executeQuery()) {
                if (rs.next()) {
                    String nombre = rs.getString("nombre");
                    String email = rs.getString("email");
                    String contrasena = rs.getString("password");
                    String rol = rs.getString("rol");
                    int puntos = rs.getInt("puntos");
                    String fechaRegistroStr = rs.getString("fecha_registro");
                    LocalDateTime fechaRegistro = null;
                    if (fechaRegistroStr != null) {
                        fechaRegistro = LocalDateTime.parse(fechaRegistroStr.replace(" ", "T"));
                    }
                    return new Usuario(userId, nombre, email, contrasena, rol, puntos, fechaRegistro);
                }
            }
        } catch (SQLException ex) {
            LOGGER.log(Level.SEVERE, "Error al obtener usuario por ID", ex);
        }
        return null;
    }

    // --- Contar valoraciones del usuario
    private int obtenerTotalValoraciones(int userId) {
        String sql = "SELECT COUNT(*) AS totalValoraciones FROM valoraciones WHERE usuario_id = ?";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setInt(1, userId);
            try (ResultSet rs = pstmt.executeQuery()) {
                if (rs.next()) {
                    return rs.getInt("totalValoraciones");
                }
            }
        } catch (SQLException ex) {
            LOGGER.log(Level.SEVERE, "Error al contar valoraciones", ex);
        }
        return 0;
    }

    // --- GET: mostrar perfil
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        Integer usuarioId = (session != null) ? (Integer) session.getAttribute("usuarioId") : null;

        if (usuarioId == null) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }

        Usuario usuarioActual = obtenerUsuarioCompleto(usuarioId);
        if (usuarioActual == null) {
            session.invalidate();
            response.sendRedirect(request.getContextPath() + "/login.jsp?error=usuario_no_encontrado");
            return;
        }

        int totalValoraciones = obtenerTotalValoraciones(usuarioId);

        request.setAttribute("usuarioActual", usuarioActual);
        request.setAttribute("totalValoraciones", totalValoraciones);

        request.getRequestDispatcher("/perfilUsuario.jsp").forward(request, response);
    }

    // --- POST: manejar acciones como cambio de contraseña
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        Integer usuarioId = (session != null) ? (Integer) session.getAttribute("usuarioId") : null;

        if (usuarioId == null) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }

        Usuario usuarioActual = obtenerUsuarioCompleto(usuarioId);
        if (usuarioActual == null) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }

        String action = request.getParameter("action");
        if ("changePassword".equals(action)) {
            String currentPassword = request.getParameter("currentPassword");
            String newPassword = request.getParameter("newPassword");
            String confirmNewPassword = request.getParameter("confirmNewPassword");

            if (!newPassword.equals(confirmNewPassword)) {
                response.sendRedirect(request.getContextPath() + "/perfil?error=pass_mismatch");
                return;
            }

            if (!org.mindrot.jbcrypt.BCrypt.checkpw(currentPassword, usuarioActual.getContrasena())) {
                response.sendRedirect(request.getContextPath() + "/perfil?error=invalid_current_pass");
                return;
            }

            if (actualizarContrasenaEnDB(usuarioId, newPassword)) {
                response.sendRedirect(request.getContextPath() + "/perfil?status=password_changed");
            } else {
                response.sendRedirect(request.getContextPath() + "/perfil?error=update_failed");
            }
        } else {
            response.sendRedirect(request.getContextPath() + "/perfil");
        }
    }

    // --- Actualizar contraseña en la DB
    private boolean actualizarContrasenaEnDB(int userId, String newPassword) {
        String sql = "UPDATE usuarios SET password = ? WHERE id_usuario = ?";
        String hashedPassword = org.mindrot.jbcrypt.BCrypt.hashpw(newPassword, org.mindrot.jbcrypt.BCrypt.gensalt());

        try (Connection conn = DBUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setString(1, hashedPassword);
            pstmt.setInt(2, userId);
            return pstmt.executeUpdate() > 0;

        } catch (SQLException ex) {
            LOGGER.log(Level.SEVERE, "Error al actualizar contraseña", ex);
            return false;
        }
    }
}
