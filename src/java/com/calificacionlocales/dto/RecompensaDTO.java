package com.calificacionlocales.dto;

public class RecompensaDTO {

    private int id;
    private String nombre;
    private String descripcion;
    private int puntosRequeridos;
    private boolean activo; // Usamos boolean para el campo 'activo' (1=true, 0=false)

    // Constructor vacío (necesario para frameworks)
    public RecompensaDTO() {
    }

    // Constructor completo
    public RecompensaDTO(int id, String nombre, String descripcion, int puntosRequeridos, boolean activo) {
        this.id = id;
        this.nombre = nombre;
        this.descripcion = descripcion;
        this.puntosRequeridos = puntosRequeridos;
        this.activo = activo;
    }

    // Getters y Setters
    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public String getNombre() {
        return nombre;
    }

    public void setNombre(String nombre) {
        this.nombre = nombre;
    }

    public String getDescripcion() {
        return descripcion;
    }

    public void setDescripcion(String descripcion) {
        this.descripcion = descripcion;
    }

    public int getPuntosRequeridos() {
        return puntosRequeridos;
    }

    public void setPuntosRequeridos(int puntosRequeridos) {
        this.puntosRequeridos = puntosRequeridos;
    }

    public boolean isActivo() {
        return activo;
    }

    public void setActivo(boolean activo) {
        this.activo = activo;
    }
}
