package com.bentaller.repository;

import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import com.bentaller.model.Usuario;

@Repository
public interface UsuarioRepository extends JpaRepository<Usuario, Integer> {

    Usuario findByNombre(String usuario);

    Usuario findByIdUsuario(Integer idUsuario);

    List<Usuario> findByActivo(boolean activo);
}
