package com.calificacionlocales.dao.impl;

import com.calificacionlocales.dao.RecompensaDAO;
import com.calificacionlocales.dto.RecompensaDTO;
import com.calificacionlocales.util.DBUtil;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class RecompensaDAOImpl implements RecompensaDAO {

    private RecompensaDTO mapResultSetToDTO(ResultSet rs) throws SQLException {
        RecompensaDTO r = new RecompensaDTO();
        r.setId(rs.getInt("id"));
        r.setNombre(rs.getString("nombre"));
        r.setDescripcion(rs.getString("descripcion"));
        r.setPuntosRequeridos(rs.getInt("puntos_requeridos"));
        r.setActivo(rs.getInt("activo") == 1); // Convierte 1/0 a boolean
        return r;
    }

    @Override
    public List<RecompensaDTO> findAllActive() throws SQLException {
        // Obtenemos solo las recompensas activas
        String sql = "SELECT id, nombre, descripcion, puntos_requeridos, activo FROM recompensas WHERE activo = 1 ORDER BY puntos_requeridos ASC";
        List<RecompensaDTO> list = new ArrayList<>();

        try (Connection c = DBUtil.getConnection(); PreparedStatement ps = c.prepareStatement(sql); ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                list.add(mapResultSetToDTO(rs));
            }
        }
        return list;
    }

    @Override
    public RecompensaDTO findById(int recompensaId) throws SQLException {
        String sql = "SELECT id, nombre, descripcion, puntos_requeridos, activo FROM recompensas WHERE id = ?";
        RecompensaDTO recompensa = null;

        try (Connection c = DBUtil.getConnection(); PreparedStatement ps = c.prepareStatement(sql)) {

            ps.setInt(1, recompensaId);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    recompensa = mapResultSetToDTO(rs);
                }
            }
        }
        return recompensa;
    }

    @Override
    public boolean canjearRecompensa(int usuarioId, int recompensaId, int puntosRequeridos) throws SQLException {
        Connection c = null;

        // 1. Restar puntos al usuario. **Asegúrate que el campo de la tabla usuarios es 'puntos'** y la PK es 'id_usuario'.
        String sqlUpdatePuntos = "UPDATE usuarios SET puntos = puntos - ? WHERE id_usuario = ? AND puntos >= ?";

        // 2. Registrar el canje. (Asegúrate de que la tabla 'historial_canjes' exista)
        String sqlInsertCanje = "INSERT INTO historial_canjes (usuario_id, recompensa_id, puntos_canjeados) VALUES (?, ?, ?)";

        try {
            c = DBUtil.getConnection();
            c.setAutoCommit(false); // 🌟 Iniciar Transacción

            // Paso 1: Restar los puntos
            try (PreparedStatement psPuntos = c.prepareStatement(sqlUpdatePuntos)) {
                psPuntos.setInt(1, puntosRequeridos);
                psPuntos.setInt(2, usuarioId);
                psPuntos.setInt(3, puntosRequeridos); // Condición WHERE puntos >= ?

                if (psPuntos.executeUpdate() == 0) {
                    // Si no se actualiza, es porque no tenía suficientes puntos (puntos < puntosRequeridos)
                    c.rollback();
                    return false;
                }
            }

            // Paso 2: Registrar el canje
            try (PreparedStatement psCanje = c.prepareStatement(sqlInsertCanje)) {
                psCanje.setInt(1, usuarioId);
                psCanje.setInt(2, recompensaId);
                psCanje.setInt(3, puntosRequeridos);
                psCanje.executeUpdate();
            }

            c.commit(); // ✅ Confirmar Transacción
            return true;

        } catch (SQLException e) {
            if (c != null) {
                c.rollback();
            }
            throw e;
        } finally {
            if (c != null) {
                try {
                    c.setAutoCommit(true);
                    c.close();
                } catch (SQLException ex) {
                    ex.printStackTrace();
                }
            }
        }
    }

    @Override
    public List<RecompensaDTO> findAll() throws SQLException {
        // Obtenemos TODAS las recompensas, ordenadas por ID
        String sql = "SELECT id, nombre, descripcion, puntos_requeridos, activo FROM recompensas ORDER BY id DESC";
        List<RecompensaDTO> list = new ArrayList<>();

        try (Connection c = DBUtil.getConnection(); PreparedStatement ps = c.prepareStatement(sql); ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                list.add(mapResultSetToDTO(rs));
            }
        }
        return list;
    }

    @Override
    public boolean save(RecompensaDTO recompensa) throws SQLException {
        String sql = "INSERT INTO recompensas (nombre, descripcion, puntos_requeridos, activo) VALUES (?, ?, ?, ?)";

        try (Connection c = DBUtil.getConnection(); PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setString(1, recompensa.getNombre());
            ps.setString(2, recompensa.getDescripcion());
            ps.setInt(3, recompensa.getPuntosRequeridos());
            // Convierte boolean a int (1 o 0)
            ps.setInt(4, recompensa.isActivo() ? 1 : 0);
            return ps.executeUpdate() > 0;
        }
    }

    @Override
    public boolean update(RecompensaDTO recompensa) throws SQLException {
        String sql = "UPDATE recompensas SET nombre=?, descripcion=?, puntos_requeridos=?, activo=? WHERE id=?";

        try (Connection c = DBUtil.getConnection(); PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setString(1, recompensa.getNombre());
            ps.setString(2, recompensa.getDescripcion());
            ps.setInt(3, recompensa.getPuntosRequeridos());
            ps.setInt(4, recompensa.isActivo() ? 1 : 0);
            ps.setInt(5, recompensa.getId());
            return ps.executeUpdate() > 0;
        }
    }

    @Override
    public boolean delete(int recompensaId) throws SQLException {
        String sql = "DELETE FROM recompensas WHERE id=?";
        try (Connection c = DBUtil.getConnection(); PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setInt(1, recompensaId);
            return ps.executeUpdate() > 0;
        }
    }
}
