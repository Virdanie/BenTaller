package com.bentaller.controller;

import java.time.LocalDateTime;
import java.util.HashMap;
import java.util.Map;

import org.springframework.security.core.Authentication;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseBody;

import com.bentaller.model.Anotacion;
import com.bentaller.model.Manual;
import com.bentaller.model.Usuario;
import com.bentaller.repository.AnotacionRepository;
import com.bentaller.repository.ManualRepository;
import com.bentaller.repository.UsuarioRepository;
import com.bentaller.service.UsuarioService;

@Controller
public class ManualController {

    private final AnotacionRepository anotacionRepository;
    private final ManualRepository manualRepository;
    private final UsuarioRepository usuarioRepository;
    private final UsuarioService usuarioService;

    public ManualController(AnotacionRepository anotacionRepository, ManualRepository manualRepository,
            UsuarioRepository usuarioRepository, UsuarioService usuarioService) {
        this.anotacionRepository = anotacionRepository;
        this.manualRepository = manualRepository;
        this.usuarioRepository = usuarioRepository;
        this.usuarioService = usuarioService;
    }

    @GetMapping("/listado-manuales")
    public String varManuales(Model model, Authentication auth) {
        model.addAttribute("manuales", manualRepository.findAll());
        model.addAttribute("isAdmin", usuarioService.admin(auth));

        return "manuales :: listado-manuales";
    }

    @GetMapping("/obtener-anotaciones")
    @ResponseBody
    public Map<String, Object> obtenerAnotaciones(@RequestParam Integer idManual, Authentication auth) {
        Map<String, Object> respuesta = new HashMap<>();

        respuesta.put("notas", anotacionRepository.findByManual_IdManualOrderByFechaDesc(idManual));
        respuesta.put("isAdmin", usuarioService.admin(auth));

        return respuesta;
    }

    @PostMapping("/guardar-anotacion")
    @ResponseBody
    public Anotacion guardarAnotacion(@RequestParam Integer idManual, @RequestParam String texto, Authentication auth) {

        // Guardar anotaciones requiere un login
        if (auth == null) {
            return null;
        }

        Usuario usuarioLogin = usuarioRepository.findByNombre(auth.getName());
        Manual manual = manualRepository.findById(idManual).orElse(null);

        Anotacion nueva = new Anotacion();
        nueva.setManual(manual);
        nueva.setTexto(texto);
        nueva.setFecha(LocalDateTime.now());
        nueva.setUsuario(usuarioLogin);

        return anotacionRepository.save(nueva);
    }

    @PostMapping("/borrar-anotacion")
    @ResponseBody
    public String borrarAnotacion(@RequestParam Integer idAnotaciones, Authentication auth) {

        if (usuarioService.admin(auth)) {
            anotacionRepository.deleteById(idAnotaciones);
            return "OK";
        }
        return "Acción no autorizada!";
    }

}
