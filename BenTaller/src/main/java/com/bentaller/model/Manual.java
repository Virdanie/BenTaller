package com.bentaller.model;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.Table;

@Entity
@Table(name = "manuales")
public class Manual {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)

    @Column(name = "id_manual")
    private Integer idManual;

    private String titulo;

    @Column(name = "nombre_archivo")
    private String nombreArchivo;

    public Manual() {
    }

    public Integer getIdManual() {
        return idManual;
    }

    public void setIdManual(Integer idManual) {
        this.idManual = idManual;
    }

    public String getTitulo() {
        return titulo;
    }

    public void setTitulo(String titulo) {
        this.titulo = titulo;
    }

    public String getNombreArchivo() {
        return nombreArchivo;
    }

    public void setNombreArchivo(String nombreArchivo) {
        this.nombreArchivo = nombreArchivo;
    }

}
