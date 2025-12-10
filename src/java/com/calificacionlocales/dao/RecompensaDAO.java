package com.calificacionlocales.dao;

import com.calificacionlocales.dto.RecompensaDTO;
import java.sql.SQLException;
import java.util.List;

public interface RecompensaDAO {

    /**
     * Obtiene todas las recompensas que están activas (activo = 1).
     */
    List<RecompensaDTO> findAllActive() throws SQLException;

    /**
     * Obtiene una recompensa por su ID.
     */
    RecompensaDTO findById(int recompensaId) throws SQLException;

    /**
     * Procesa el canje de la recompensa, restando puntos al usuario y
     * registrando el canje. (Necesitarás una tabla auxiliar 'canjes' o
     * 'historial_recompensas').
     */
    boolean canjearRecompensa(int usuarioId, int recompensaId, int puntosRequeridos) throws SQLException;
    
    
    

    List<RecompensaDTO> findAll() throws SQLException; // Obtiene TODAS (activas e inactivas)

    boolean save(RecompensaDTO recompensa) throws SQLException;

    boolean update(RecompensaDTO recompensa) throws SQLException;

    boolean delete(int recompensaId) throws SQLException;
}
