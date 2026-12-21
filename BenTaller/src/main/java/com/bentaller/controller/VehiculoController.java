package com.bentaller.controller;

import java.util.List;

import org.springframework.security.core.Authentication;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseBody;

import com.bentaller.model.Seguimiento;
import com.bentaller.model.Usuario;
import com.bentaller.model.Vehiculo;
import com.bentaller.repository.SeguimientoRepository;
import com.bentaller.repository.UsuarioRepository;
import com.bentaller.repository.VehiculoRepository;
import com.bentaller.service.UsuarioService;

@Controller
public class VehiculoController {

    private final UsuarioService usuarioService;
    private final VehiculoRepository vehiculoRepository;
    private final SeguimientoRepository seguimientoRepository;
    private final UsuarioRepository usuarioRepository;

    public VehiculoController(VehiculoRepository vehiculoRepository, SeguimientoRepository seguimientoRepository,
            UsuarioRepository usuarioRepository, UsuarioService usuarioService) {
        this.vehiculoRepository = vehiculoRepository;
        this.seguimientoRepository = seguimientoRepository;
        this.usuarioRepository = usuarioRepository;
        this.usuarioService = usuarioService;
    }

    @GetMapping("/vehiculos/seguimiento")
    public String seguimiento(Model model, Authentication auth) {

        List<Vehiculo> listaVehiculos = vehiculoRepository.findAll();
        model.addAttribute("vehiculos", listaVehiculos);

        return "seguimiento :: menu-seguimiento";
    }

    @PostMapping("/vehiculos/guardar-vehiculo")
    @ResponseBody
    public String guardarVehiculo(Vehiculo vehiculo) {

        if (vehiculoRepository.existsByMatriculaIgnoreCase(vehiculo.getMatricula())) {

            return "DUPLICADO";
        }

        try {
            vehiculoRepository.save(vehiculo);
            return "OK";
        } catch (Exception e) {

            return "ERROR";
        }
    }

    @PostMapping("/vehiculos/borrar-vehiculo")
    @ResponseBody
    public String borrarVehiculo(@RequestParam Integer idVehiculo) {
        try {

            vehiculoRepository.deleteById(idVehiculo);
            return "OK";
        } catch (Exception e) {

            return "ERROR";
        }
    }

    @GetMapping("/vehiculos/obtener-entradas")
    @ResponseBody // Para devolver una lista json al ajax
    public List<Seguimiento> obtenerEntradas(@RequestParam Integer idVehiculo, Authentication auth) {
        Usuario user = usuarioRepository.findByNombre(auth.getName());

        if (usuarioService.admin(auth)) {
            return seguimientoRepository.findByVehiculo_IdVehiculoOrderByFechaDesc(idVehiculo);
        } else {
            return seguimientoRepository.findByVehiculo_IdVehiculoAndUsuario_IdUsuarioOrderByFechaDesc(idVehiculo,
                    user.getIdUsuario());
        }
    }

    @PostMapping("/vehiculos/guardar-entrada")
    @ResponseBody
    public String guardarEntrada(@RequestParam Integer idVehiculo, @RequestParam String entrada,
            @RequestParam String texto, Authentication auth) {
        if (auth == null)
            return "ERROR";

        Usuario usuario = usuarioRepository.findByNombre(auth.getName());
        Vehiculo vehiculo = vehiculoRepository.findById(idVehiculo).orElse(null);

        if (vehiculo != null) {
            Seguimiento nuevaEntrada = new Seguimiento();
            nuevaEntrada.setEntrada(entrada);
            nuevaEntrada.setTexto(texto);
            nuevaEntrada.setFecha(java.time.LocalDateTime.now());
            nuevaEntrada.setVehiculo(vehiculo);
            nuevaEntrada.setUsuario(usuario);

            seguimientoRepository.save(nuevaEntrada);
            return "OK";
        }

        return "ERROR";
    }

    @PostMapping("/vehiculos/borrar-entrada")
    @ResponseBody
    public String borrarEntrada(@RequestParam Integer idSeguimiento) {
        try {
            seguimientoRepository.deleteById(idSeguimiento);
            return "OK";
        } catch (Exception e) {
            return "ERROR";
        }
    }

}
