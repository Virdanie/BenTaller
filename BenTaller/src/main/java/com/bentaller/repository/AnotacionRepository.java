package com.bentaller.repository;

import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import com.bentaller.model.Anotacion;

@Repository
public interface AnotacionRepository extends JpaRepository<Anotacion, Integer> {
    List<Anotacion> findByManual_IdManualOrderByFechaDesc(Integer idManual);
}
