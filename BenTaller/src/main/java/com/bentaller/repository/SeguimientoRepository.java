package com.bentaller.repository;

import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import com.bentaller.model.Seguimiento;

@Repository
public interface SeguimientoRepository extends JpaRepository<Seguimiento, Integer> {

    // Para usuario, que sólo vea lo suyo
    List<Seguimiento> findByVehiculo_IdVehiculoAndUsuario_IdUsuarioOrderByFechaDesc(Integer idVehiculo, Integer idusuario);
    
    // Para admin, que lo vea todo
    List<Seguimiento> findByVehiculo_IdVehiculoOrderByFechaDesc(Integer idVehiculo);
}
