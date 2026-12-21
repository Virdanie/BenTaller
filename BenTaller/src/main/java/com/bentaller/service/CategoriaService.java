package com.bentaller.service;

import java.util.List;

import org.springframework.stereotype.Service;

import com.bentaller.model.Categoria;
import com.bentaller.repository.CategoriaRepository;

@Service
public class CategoriaService {

    private CategoriaRepository categoriaRepository;

    // En vez de usar @Autowired, se inyecta por constructor. Es estándar en Springboot
    public CategoriaService(CategoriaRepository categoriaRepository) {
        this.categoriaRepository = categoriaRepository;
    }

    public List<Categoria> listaCategorias() {
        return categoriaRepository.findAll();
    }

}
