package com.calificacionlocales.servlets;

import com.calificacionlocales.dao.impl.LocalDAOImpl;
import com.calificacionlocales.dao.impl.ValoracionDAOImpl;
import com.calificacionlocales.dto.LocalDTO;
import com.calificacionlocales.dto.ValoracionDTO;
import java.io.IOException;
import java.util.Arrays;
import java.util.List;
import java.util.stream.Collectors;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

/**
 * Servlet Controller para manejar las acciones relacionadas con los Locales,
 * como listar (con filtros) y ver el detalle (incluyendo sus valoraciones).
 * * URL Patterns: /LocalController, /locales
 */
@WebServlet(name = "LocalController", urlPatterns = {"/LocalController", "/locales"})
public class LocalController extends HttpServlet {

    // Simulación de Categorías (Se recomienda obtenerlas de la DB en un proyecto real)
    private List<String> getAllCategories() {
        return Arrays.asList("Restaurante", "Bar", "Cafetería", "Heladería", "Pastelería", "Comida Rápida", "Otros");
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");
        
        // 🔹 Inicialización de DAOs
        // Nota: En un entorno de producción, estos deberían inyectarse o ser Singletons.
        LocalDAOImpl localDao = new LocalDAOImpl();
        ValoracionDAOImpl valoracionDao = new ValoracionDAOImpl();
        
        // 🔹 Obtener ID de Usuario de la Sesión para lógica condicional (reporte)
        HttpSession session = request.getSession(false);
        Integer usuarioId = (session != null) ? (Integer) session.getAttribute("usuarioId") : null;

        try {
            // 1. Cargar la lista de categorías para el filtro en el JSP
            request.setAttribute("categoriasList", getAllCategories());

            // ------------------------------------
            // 🛠️ ACCIÓN: LISTAR LOCALES (list)
            // ------------------------------------
            if (action == null || action.equals("list")) {
                
                String searchTerm = request.getParameter("search");
                String category = request.getParameter("categoria");
                
                // Lógica de Filtrado (llama al método findFiltered del DAO)
                List<LocalDTO> locales = localDao.findFiltered(searchTerm, category);
                
                // Cálculo de Rating y Reseñas para cada local
                for (LocalDTO local : locales) {
                    // Es mejor optimizar el cálculo en el DAO para evitar N+1 queries,
                    // pero se mantiene aquí para completar la lógica de la capa de presentación.
                    List<ValoracionDTO> valoraciones = valoracionDao.findByLocalId(local.getId(), null); // No necesitamos el usuarioId para la lista general
                    
                    double promedio = 0.0;
                    if (valoraciones != null && !valoraciones.isEmpty()) {
                        promedio = valoraciones.stream()
                                .collect(Collectors.averagingDouble(ValoracionDTO::getPuntaje));
                    }
                    
                    // Asignar al DTO (Redondeo a un decimal)
                    local.setRatingPromedio(Math.round(promedio * 10.0) / 10.0); 
                    local.setTotalResenas(valoraciones != null ? valoraciones.size() : 0);
                }

                request.setAttribute("locales", locales);
                
                RequestDispatcher rd = request.getRequestDispatcher("/locales/list.jsp"); 
                rd.forward(request, response);

            // ------------------------------------
            // 🛠️ ACCIÓN: DETALLE DE LOCAL (detail)
            // ------------------------------------
            } else if (action.equals("detail")) {
                int id = Integer.parseInt(request.getParameter("id"));
                LocalDTO local = localDao.findById(id);

                if (local == null) {
                    response.sendError(HttpServletResponse.SC_NOT_FOUND, "Local no encontrado.");
                    return;
                }

                // 🌟 Lógica clave: Pasar el usuarioId al DAO para verificar reportes
                // Esto llama a findByLocalId(id, usuarioId) y setea esReportadaPorUsuario en el DTO.
                List<ValoracionDTO> valoraciones = valoracionDao.findByLocalId(id, usuarioId);

                // ✅ Calcular estadísticas del local
                double promedio = 0.0;
                if (valoraciones != null && !valoraciones.isEmpty()) {
                    promedio = valoraciones.stream()
                            // Asegura que solo se usan valoraciones con un puntaje válido
                            .mapToInt(ValoracionDTO::getPuntaje)
                            .average()
                            .orElse(0.0);
                }

                // ✅ Asignar las estadísticas al DTO
                local.setRatingPromedio(Math.round(promedio * 10.0) / 10.0);
                local.setTotalResenas(valoraciones != null ? valoraciones.size() : 0);

                // 💡 Nota: La lógica de verificar si el usuario ya reportó CADA valoración
                // ha sido movida eficientemente dentro de ValoracionDAOImpl.findByLocalId(id, usuarioId).
                // Si tu DAO aún no lo hace, deberías modificarlo como se sugirió en la respuesta anterior.
                
                request.setAttribute("local", local);
                request.setAttribute("valoraciones", valoraciones);
                request.setAttribute("usuarioId", usuarioId); // Util para la lógica de la vista (formulario)

                RequestDispatcher rd = request.getRequestDispatcher("/locales/detail.jsp");
                rd.forward(request, response);
                
            } else {
                 response.sendRedirect(request.getContextPath() + "/LocalController?action=list");
            }

        } catch (NumberFormatException e) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "ID de local inválido o parámetro faltante.");
        } catch (Exception e) {
            // Loguear error de la DB o lógica para debug
            e.printStackTrace();
            throw new ServletException("Error General en LocalController: " + e.getMessage(), e);
        }
    }
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        // Por simplicidad, el POST redirige al GET (ideal para filtros, búsquedas y evitar reenvíos)
        doGet(request, response);
    }
}