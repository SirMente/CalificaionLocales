package com.calificacionlocales.dao;

import com.calificacionlocales.dto.ValoracionDTO;
import java.sql.SQLException;
import java.util.List;

public interface ValoracionDAO {

    boolean save(ValoracionDTO valoracion) throws Exception;

    // Recupera valoraciones y si el usuario actual las ha reportado
    List<ValoracionDTO> findByLocalId(int localId, Integer usuarioId) throws Exception;

    double calcularPromedio(int localId) throws Exception;
    
    boolean deleteByLocalId(int localId) throws Exception;

    // Reporte Único: Lógica de negocio principal (Verificar, Insertar reporte, Actualizar contador)
    boolean reportarValoracionUnico(int valoracionId, int usuarioId) throws SQLException;
    
    // Inserción y Actualización
    void insertarValoracionYActualizarLocal(int usuarioId, int localId, int puntaje, String comentario) throws SQLException;
    
    // OPCIONAL: Se mantiene solo si otros componentes fuera del DAOImpl lo necesitan.
    // Si solo lo usa findByLocalId, se recomienda hacerlo private/protected en el DAOImpl y quitarlo aquí.
    boolean hasUserReported(int valoracionId, int usuarioId) throws SQLException;
}