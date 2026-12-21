package com.bentaller.controller;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.PostMapping;

import com.bentaller.model.Usuario;
import com.bentaller.service.UsuarioService;

@Controller
public class RegistroController {

    private final UsuarioService usuarioService;

    public RegistroController(UsuarioService usuarioService) {
        this.usuarioService = usuarioService;
    }

    @PostMapping("/registro")
    public String registrarUsuario(Usuario usuario) {

        try {

            usuarioService.registrar(usuario);
            return "redirect:/?registrado = true";

        } catch (Exception e) {

            if ("DUPLICADO".equals(e.getMessage())) {
                return "redirect:/?error_duplicado=true";

            }
            return "redirect:/?error=true";
        }
    }
}
