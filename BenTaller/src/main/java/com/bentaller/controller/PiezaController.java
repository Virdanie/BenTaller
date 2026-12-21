package com.bentaller.controller;

import java.util.List;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseBody;

import com.bentaller.model.Pieza;
import com.bentaller.repository.PiezaRepository;

import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@Controller
public class PiezaController {

    private final PiezaRepository piezaRepository;

    public PiezaController(PiezaRepository piezaRepository) {
        this.piezaRepository = piezaRepository;
    }

    @GetMapping("/buscar-piezas")
    public String buscarPiezas(
            @RequestParam(required = false) String matricula,
            @RequestParam(required = false) Integer idProducto,
            HttpSession session, // guardamos sesión para aplicar el filtro que tengamos, al navegar por el catálogo
            Model model,
            HttpServletResponse response) {

        if (matricula != null && !matricula.isEmpty()) {
            session.setAttribute("matriculaFiltro", matricula); // Guardar matrícula para filtrar
        }

        String matriculaSesion = (String) session.getAttribute("matriculaFiltro"); // recuperar matrícula para filtrar, si la hay

        // Buscar piezas de la bbdd
        List<Pieza> listaPiezas;

        if (matriculaSesion != null && !matriculaSesion.isEmpty()) {
            // Filtrando
            if (idProducto != null) {
                listaPiezas = piezaRepository.findByProducto_IdProductoAndVehiculo_MatriculaIgnoreCase(idProducto,
                        matriculaSesion);
            } else {
                listaPiezas = piezaRepository.findByVehiculo_MatriculaIgnoreCase(matriculaSesion);
            }

            // Verificar que la matrícula existe. Si matricula != null devuelve una lista vacía, la matrícula no existe o no tiene piezas

            if (matricula != null && listaPiezas.isEmpty()) {
                response.addHeader("Matricula-existe", "false");
            } else {
                response.addHeader("Matricula-existe", "true");
            }

        } else {
            // Sin filtrar
            if (idProducto != null) {
                listaPiezas = piezaRepository.findByProducto_IdProducto(idProducto);
            } else {
                listaPiezas = piezaRepository.findAll();
            }
            response.addHeader("Matricula-existe", "true");

        }

        model.addAttribute("piezas", listaPiezas);
        model.addAttribute("matriculaActiva", matriculaSesion);

        return "listadoPiezas :: listado-piezas";
    }

    @GetMapping("/limpiar-filtro-matricula")
    @ResponseBody
    public void limpiarFiltro(HttpSession session) {
        session.removeAttribute("matriculaFiltro");
    }

}
