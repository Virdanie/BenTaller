package com.bentaller.controller;

import org.springframework.security.core.Authentication;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseBody;

import com.bentaller.model.Usuario;
import com.bentaller.service.UsuarioService;

@Controller
public class UsuarioController {

    private final UsuarioService usuarioService;

    public UsuarioController( UsuarioService usuarioService) {
        this.usuarioService = usuarioService;
    }

    @GetMapping("/usuarios/listado")
    public String listadoUsuarios(Model model) {
        model.addAttribute("usuarios", usuarioService.listarActivos());
        model.addAttribute("usuario", new Usuario()); // objeto vacío para el formulario del modal

        return "usuarios :: menu-usuarios";
    }

    @PostMapping("/usuarios/borrar")
    @ResponseBody
    public String borrarUsuario(@RequestParam Integer idUsuario, Authentication auth) {
        try {

            usuarioService.borrar(idUsuario, auth.getName());
            return "OK";

        } catch (Exception e) {

            if ("ERROR_PROPIO_USUARIO".equals(e.getMessage())) {
                return "ERROR_PROPIO_USUARIO";

            }

            return "ERROR";
        }
    }

    @PostMapping("/crear-usuario")
    @ResponseBody
    public String registrarUsuario(Usuario usuario) {
        try {

           usuarioService.registrar(usuario);
           return "OK";

        } catch (Exception e) {
            
            if ("DUPLICADO".equals(e.getMessage())) {
                return "DUPLICADO";
                
            }
            return "ERROR";
        }

    }

}
