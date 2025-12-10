package com.calificacionlocales.dto;

import java.util.Date;

public class ValoracionDTO {

    private int id;
    private int localId;
    private int usuarioId;
    private String comentario;
    private int puntaje;
    private Date fecha;
    private String estado;
    private int reportes; // <-- NUEVO
    private boolean esReportadaPorUsuario;

    // --- Getters y Setters ---
    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public int getLocalId() {
        return localId;
    }

    public void setLocalId(int localId) {
        this.localId = localId;
    }

    public int getUsuarioId() {
        return usuarioId;
    }

    public void setUsuarioId(int usuarioId) {
        this.usuarioId = usuarioId;
    }

    public String getComentario() {
        return comentario;
    }

    public void setComentario(String comentario) {
        this.comentario = comentario;
    }

    public int getPuntaje() {
        return puntaje;
    }

    public void setPuntaje(int puntaje) {
        this.puntaje = puntaje;
    }

    public Date getFecha() {
        return fecha;
    }

    public void setFecha(Date fecha) {
        this.fecha = fecha;
    }

    public String getEstado() {
        return estado;
    }

    public void setEstado(String estado) {
        this.estado = estado;
    }

    public int getReportes() {
        return reportes;
    } // <-- NUEVO

    public void setReportes(int reportes) {
        this.reportes = reportes;
    } // <-- NUEVO

    public boolean isEsReportadaPorUsuario() {
        return esReportadaPorUsuario;
    }

    // Setter
    public void setEsReportadaPorUsuario(boolean esReportadaPorUsuario) {
        this.esReportadaPorUsuario = esReportadaPorUsuario;
    }
}
