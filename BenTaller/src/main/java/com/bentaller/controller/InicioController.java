package com.bentaller.controller;

import java.util.List;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;

import com.bentaller.model.Categoria;
import com.bentaller.model.Usuario;
import com.bentaller.service.CategoriaService;

@Controller
public class InicioController {

    private final CategoriaService categoriaService;

    public InicioController(CategoriaService categoriaService) {
        this.categoriaService = categoriaService;
    }

    @GetMapping("/")
    public String index(Model model) {

        List<Categoria> listaCategorias = categoriaService.listaCategorias();

        model.addAttribute("categorias", listaCategorias);
        model.addAttribute("usuario", new Usuario()); // para el formulario de registro
        return "index";
    }

}
