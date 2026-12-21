package com.bentaller.model;

import java.time.LocalDateTime;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.JoinColumn;
import jakarta.persistence.ManyToOne;
import jakarta.persistence.Table;

@Entity
@Table(name = "anotaciones")
public class Anotacion {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)

    @Column(name = "id_anotaciones")
    private Integer idAnotaciones;

    @ManyToOne
    @JoinColumn(name = "id_manual")
    private Manual manual;

    // ManyToOne porque un usuario va a poder poseer varias anotaciones. JoinColumn
    // para referenciar la relación entre el id del usuario, y su nombre. 
    // Se crea el objeto Usuario del tirón, en vez de un integer, string, etc
    @ManyToOne
    @JoinColumn(name = "id_usuario")
    private Usuario usuario;

    @Column(name = "texto", columnDefinition = "TEXT") // Algunas descripciones tienen más de 255 caracteres. Hay que especificar la longitud en este caso
    private String texto;
    private LocalDateTime fecha;

    public Anotacion() {
    }

    public Integer getIdAnotaciones() {
        return idAnotaciones;
    }

    public void setIdAnotaciones(Integer idAnotaciones) {
        this.idAnotaciones = idAnotaciones;
    }

    public Manual getManual() {
        return manual;
    }

    public void setManual(Manual manual) {
        this.manual = manual;
    }

    public Usuario getUsuario() {
        return usuario;
    }

    public void setUsuario(Usuario usuario) {
        this.usuario = usuario;
    }

    public String getTexto() {
        return texto;
    }

    public void setTexto(String texto) {
        this.texto = texto;
    }

    public LocalDateTime getFecha() {
        return fecha;
    }

    public void setFecha(LocalDateTime fecha) {
        this.fecha = fecha;
    }

}
