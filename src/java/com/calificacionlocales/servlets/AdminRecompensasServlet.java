package com.calificacionlocales.servlets;

import com.calificacionlocales.dao.RecompensaDAO;
import com.calificacionlocales.dao.impl.RecompensaDAOImpl;
import com.calificacionlocales.dto.RecompensaDTO;
import java.io.IOException;
import java.sql.SQLException;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/admin/recompensas")
public class AdminRecompensasServlet extends HttpServlet {

    private RecompensaDAO recompensaDAO = new RecompensaDAOImpl();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String action = request.getParameter("action");
        
        try {
            switch (action != null ? action : "list") {
                case "list":
                    listRecompensas(request, response);
                    break;
                case "edit":
                    showEditForm(request, response);
                    break;
                case "delete":
                    deleteRecompensa(request, response);
                    break;
                case "new":
                default:
                    showNewForm(request, response);
                    break;
            }
        } catch (SQLException e) {
            e.printStackTrace();
            request.setAttribute("mensaje", "Error de base de datos: " + e.getMessage());
             // Mostrar la lista con el error
        }
    }
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String action = request.getParameter("action");
        try {
            if ("insert".equals(action)) {
                insertRecompensa(request, response);
            } else if ("update".equals(action)) {
                updateRecompensa(request, response);
            }
        } catch (SQLException e) {
            e.printStackTrace();
            request.getSession().setAttribute("mensaje", "Error de BD al guardar: " + e.getMessage());
            response.sendRedirect(request.getContextPath() + "/admin/recompensas?action=list");
        }
    }

    private void listRecompensas(HttpServletRequest request, HttpServletResponse response) 
            throws SQLException, ServletException, IOException {
        
        List<RecompensaDTO> listaRecompensas = recompensaDAO.findAll();
        request.setAttribute("listaRecompensas", listaRecompensas);
        
        // El mensaje ya puede estar en el request (desde doGet) o en la sesión (desde doPost)
        String mensaje = (String) request.getSession().getAttribute("mensaje");
        if (mensaje != null) {
            request.setAttribute("mensaje", mensaje);
            request.getSession().removeAttribute("mensaje");
        }
        
        request.getRequestDispatcher("/admin/gestionRecompensas.jsp").forward(request, response);
    }

    private void showNewForm(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setAttribute("recompensa", new RecompensaDTO()); // DTO vacío para crear nuevo
        request.getRequestDispatcher("/admin/formRecompensa.jsp").forward(request, response);
    }

    private void showEditForm(HttpServletRequest request, HttpServletResponse response)
            throws SQLException, ServletException, IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        RecompensaDTO recompensaExistente = recompensaDAO.findById(id);
        request.setAttribute("recompensa", recompensaExistente);
        request.getRequestDispatcher("/admin/formRecompensa.jsp").forward(request, response);
    }

    private void insertRecompensa(HttpServletRequest request, HttpServletResponse response)
            throws SQLException, IOException {
        RecompensaDTO nuevaRecompensa = crearDTO(request, false);
        recompensaDAO.save(nuevaRecompensa);
        request.getSession().setAttribute("mensaje", "⭐ Recompensa creada con éxito.");
        response.sendRedirect(request.getContextPath() + "/admin/recompensas?action=list");
    }

    private void updateRecompensa(HttpServletRequest request, HttpServletResponse response)
            throws SQLException, IOException {
        RecompensaDTO recompensaActualizada = crearDTO(request, true);
        recompensaDAO.update(recompensaActualizada);
        request.getSession().setAttribute("mensaje", "✅ Recompensa ID " + recompensaActualizada.getId() + " actualizada.");
        response.sendRedirect(request.getContextPath() + "/admin/recompensas?action=list");
    }

    private void deleteRecompensa(HttpServletRequest request, HttpServletResponse response)
            throws SQLException, IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        recompensaDAO.delete(id);
        request.getSession().setAttribute("mensaje", "🗑️ Recompensa ID " + id + " eliminada.");
        response.sendRedirect(request.getContextPath() + "/admin/recompensas?action=list");
    }
    
    private RecompensaDTO crearDTO(HttpServletRequest request, boolean isUpdate) {
        RecompensaDTO dto = new RecompensaDTO();
        if (isUpdate) {
            dto.setId(Integer.parseInt(request.getParameter("id")));
        }
        dto.setNombre(request.getParameter("nombre"));
        dto.setDescripcion(request.getParameter("descripcion"));
        dto.setPuntosRequeridos(Integer.parseInt(request.getParameter("puntosRequeridos")));
        // El checkbox en HTML solo envía un valor si está marcado
        dto.setActivo("on".equals(request.getParameter("activo"))); 
        return dto;
    }
}