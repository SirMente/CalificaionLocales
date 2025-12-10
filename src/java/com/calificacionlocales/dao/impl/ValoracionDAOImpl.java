package com.calificacionlocales.dao.impl;

import com.calificacionlocales.dao.ValoracionDAO;
import com.calificacionlocales.dto.ValoracionDTO;
import com.calificacionlocales.util.DBUtil;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class ValoracionDAOImpl implements ValoracionDAO {

    @Override
    public boolean save(ValoracionDTO v) throws Exception {
        String sql = "INSERT INTO valoraciones (local_id, usuario_id, comentario, puntaje, estado, reportes) VALUES (?, ?, ?, ?, 'pendiente', 0)";
        try (Connection c = DBUtil.getConnection(); PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setInt(1, v.getLocalId());
            ps.setInt(2, v.getUsuarioId());
            ps.setString(3, v.getComentario());
            ps.setInt(4, v.getPuntaje());
            return ps.executeUpdate() > 0;
        }
    }

    @Override
    public void insertarValoracionYActualizarLocal(int usuarioId, int localId, int puntaje, String comentario) throws SQLException {

        Connection c = null;
        try {
            c = DBUtil.getConnection();
            c.setAutoCommit(false); // Iniciar transacción

            // 1. Insertar la nueva valoración (asumiendo que 'save' usa DTO, lo simularemos)
            String sqlInsert = "INSERT INTO valoraciones (usuario_id, local_id, puntaje, comentario, estado, reportes) "
                    + "VALUES (?, ?, ?, ?, 'pendiente', 0)";

            try (PreparedStatement ps = c.prepareStatement(sqlInsert)) {
                ps.setInt(1, usuarioId);
                ps.setInt(2, localId);
                ps.setInt(3, puntaje);
                ps.setString(4, comentario);
                ps.executeUpdate();
            }

            // 2. Recalcular el promedio solo de valoraciones aprobadas (asumiendo que necesitas un nuevo método)
            double promedio = 0;
            String sqlPromedio = "SELECT AVG(puntaje) AS promedio FROM valoraciones WHERE local_id = ? AND estado='aprobado'";

            try (PreparedStatement psPromedio = c.prepareStatement(sqlPromedio)) {
                psPromedio.setInt(1, localId);
                try (ResultSet rs = psPromedio.executeQuery()) {
                    if (rs.next()) {
                        promedio = rs.getDouble("promedio");
                    }
                }
            }

            // 3. Actualizar promedio en tabla locales
            String sqlUpdateLocal = "UPDATE locales SET promedio = ? WHERE id = ?";
            try (PreparedStatement psUpdate = c.prepareStatement(sqlUpdateLocal)) {
                psUpdate.setDouble(1, promedio);
                psUpdate.setInt(2, localId);
                psUpdate.executeUpdate();
            }

            c.commit(); // Confirmar transacción

        } catch (SQLException e) {
            if (c != null) {
                try {
                    c.rollback(); // Deshacer si hay error
                } catch (SQLException ex) {
                    ex.printStackTrace();
                }
            }
            throw e; // Relanzar la excepción para que el Servlet la maneje
        } finally {
            if (c != null) {
                try {
                    c.setAutoCommit(true);
                    c.close();
                } catch (SQLException e) {
                    e.printStackTrace();
                }
            }
        }
    }

    @Override
    public List<ValoracionDTO> findByLocalId(int localId, Integer usuarioId) throws Exception {
    // String sql = "SELECT * FROM valoraciones WHERE local_id = ? ORDER BY fecha DESC";
    // ⭐ MODIFICACIÓN: Añado la carga de 'reportes' en el SELECT ⭐
    String sql = "SELECT id, local_id, usuario_id, comentario, puntaje, fecha, reportes FROM valoraciones WHERE local_id = ? ORDER BY fecha DESC";
    
    List<ValoracionDTO> list = new ArrayList<>();
    
    // ⭐ El parámetro usuarioId ahora es necesario para la verificación de reporte.
    try (Connection c = DBUtil.getConnection(); PreparedStatement ps = c.prepareStatement(sql)) {
        ps.setInt(1, localId);
        try (ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                ValoracionDTO v = new ValoracionDTO();
                v.setId(rs.getInt("id"));
                v.setLocalId(rs.getInt("local_id"));
                v.setUsuarioId(rs.getInt("usuario_id"));
                v.setComentario(rs.getString("comentario"));
                v.setPuntaje(rs.getInt("puntaje"));
                v.setFecha(rs.getTimestamp("fecha"));
                // ⭐ CARGAR EL CAMPO 'REPORTES' ⭐
                v.setReportes(rs.getInt("reportes")); 

                // ⭐ LÓGICA CLAVE: VERIFICAR SI EL USUARIO LOGUEADO YA REPORTÓ ESTA VALORACIÓN ⭐
                if (usuarioId != null) {
                    // Llamamos al método de verificación que ya tienes
                    boolean yaReporto = hasUserReported(v.getId(), usuarioId);
                    v.setEsReportadaPorUsuario(yaReporto);
                } else {
                    v.setEsReportadaPorUsuario(false); // No está logueado, no puede reportar
                }
                
                list.add(v);
            }
        }
    }
    return list;
}

    @Override
    public double calcularPromedio(int localId) throws Exception {
        String sql = "SELECT AVG(puntaje) AS promedio FROM valoraciones WHERE local_id = ?";
        try (Connection c = DBUtil.getConnection(); PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setInt(1, localId);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return rs.getDouble("promedio");
                }
            }
        }
        return 0;
    }

    @Override
    public boolean deleteByLocalId(int localId) throws Exception {
        String sql = "DELETE FROM valoraciones WHERE local_id = ?";

        try (Connection c = DBUtil.getConnection(); PreparedStatement ps = c.prepareStatement(sql)) {

            ps.setInt(1, localId);
            ps.executeUpdate();
            // Nota: Devolvemos 'true' si no hay excepción, incluso si rows=0 (significa que no había valoraciones).
            return true;

        } catch (SQLException e) {
            throw new Exception("Error al eliminar las valoraciones del local ID: " + localId, e);
        }
    }

    public int contarValoracionesPorUsuario(int usuarioId) {
        int total = 0;
        String sql = "SELECT COUNT(*) AS totalValoraciones FROM valoraciones WHERE usuario_id = ?";

        try (Connection conn = DBUtil.getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, usuarioId);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                total = rs.getInt("totalValoraciones");
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return total;
    }

    

    @Override // Asegúrate de que esta firma esté en la interfaz ValoracionDAO
    public boolean reportarValoracionUnico(int valoracionId, int usuarioId) throws SQLException {
        // SQLs para los 3 pasos
        String sqlCheck = "SELECT COUNT(*) FROM reportes_valoracion WHERE valoracion_id = ? AND usuario_id = ?";
        String sqlInsertReport = "INSERT INTO reportes_valoracion (valoracion_id, usuario_id) VALUES (?, ?)";
        String sqlUpdateCount = "UPDATE valoraciones SET reportes = reportes + 1 WHERE id = ?"; 
        
        Connection c = null; 

        try {
            c = DBUtil.getConnection();
            c.setAutoCommit(false); // 🌟 INICIO de la Transacción 🌟

            // Paso 1: Verificar si ya reportó (Misma Conexión c)
            try (PreparedStatement psCheck = c.prepareStatement(sqlCheck)) {
                psCheck.setInt(1, valoracionId);
                psCheck.setInt(2, usuarioId);
                try (ResultSet rs = psCheck.executeQuery()) {
                    if (rs.next() && rs.getInt(1) > 0) {
                        c.rollback(); // Deshacer cualquier cosa si ya reportó
                        return false; 
                    }
                }
            }

            // Paso 2: Registrar el nuevo reporte (Misma Conexión c)
            try (PreparedStatement psInsert = c.prepareStatement(sqlInsertReport)) {
                psInsert.setInt(1, valoracionId);
                psInsert.setInt(2, usuarioId);
                if (psInsert.executeUpdate() > 0) {
                    
                    // Paso 3: Incrementar el contador (Misma Conexión c)
                    try(PreparedStatement psUpdate = c.prepareStatement(sqlUpdateCount)) {
                        psUpdate.setInt(1, valoracionId);
                        psUpdate.executeUpdate(); 
                    }
                    
                    c.commit(); // ✅ COMMIT: Confirmar ambos cambios a la vez
                    return true;
                }
            }
            
            c.rollback(); // Rollback si no se insertó nada
            return false;
            
        } catch (SQLException e) {
            if (c != null) {
                try {
                    c.rollback(); // Rollback si hay un error
                } catch (SQLException ex) {
                    ex.printStackTrace();
                }
            }
            throw e; // Relanzar la excepción para que el Servlet la atrape
        } finally {
            if (c != null) {
                try {
                    c.setAutoCommit(true);
                    c.close(); // Cerrar la conexión
                } catch (SQLException e) {
                    e.printStackTrace();
                }
            }
        }
    }

    
    @Override
public boolean hasUserReported(int valoracionId, int usuarioId) {
    // ⭐️ CORRECCIÓN: Usar el nombre de tabla auxiliar correcto.
    String SQL = "SELECT COUNT(*) FROM reportes_valoracion WHERE valoracion_id = ? AND usuario_id = ?"; 

    try (Connection conn = DBUtil.getConnection(); 
             PreparedStatement ps = conn.prepareStatement(SQL)) {
        
        ps.setInt(1, valoracionId);
        ps.setInt(2, usuarioId);

        try (ResultSet rs = ps.executeQuery()) {
            if (rs.next()) {
                return rs.getInt(1) > 0;
            }
        }
    } catch (SQLException e) {
        System.err.println("Error de BD al verificar reporte: " + e.getMessage());
        e.printStackTrace();
    }
    return false;
}

}
