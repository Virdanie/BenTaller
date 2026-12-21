package com.bentaller.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import com.bentaller.model.Vehiculo;

@Repository
public interface VehiculoRepository extends JpaRepository<Vehiculo, Integer> {

    // para no repetir vehículos
    boolean existsByMatriculaIgnoreCase(String matricula);

}
