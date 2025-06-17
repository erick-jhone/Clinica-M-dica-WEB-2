package com.ifto.clinica.controller;

import com.ifto.clinica.model.entity.Consulta;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;

@Controller
@RequestMapping("/agenda")
public class AgendaController {

    @GetMapping("/listar")
    public String listar() {
        return "agenda/agenda";
    }

}
