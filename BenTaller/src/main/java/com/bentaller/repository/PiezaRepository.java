package com.bentaller.repository;

import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import com.bentaller.model.Pieza;

@Repository
public interface PiezaRepository extends JpaRepository<Pieza, Integer> {

    List<Pieza> findByProducto_IdProducto(Integer idProducto);

    List<Pieza> findByVehiculo_MatriculaIgnoreCase(String matricula);

    List<Pieza> findByProducto_IdProductoAndVehiculo_MatriculaIgnoreCase(Integer idProducto, String matricula);
}
