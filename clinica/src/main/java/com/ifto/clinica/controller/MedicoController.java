package com.ifto.clinica.controller;


import com.ifto.clinica.model.entity.Medico;
import com.ifto.clinica.model.repository.MedicoRepository;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;


@Controller
@RequestMapping("/medicos")
public class MedicoController {

    private final MedicoRepository medicoRepository;

    public MedicoController(MedicoRepository medicoRepository) {
        this.medicoRepository = medicoRepository;
    }

    @GetMapping
    public String listar(Model model) {
        model.addAttribute("medicos", medicoRepository.findAll());
        return "medico/listar";
    }

    @GetMapping("/novo")
    public String novo(Model model) {
        model.addAttribute("medico", new Medico());
        return "medico/form";
    }

    @PostMapping("/salvar")
    public String salvar(Medico medico) {
        medicoRepository.save(medico);
        return "redirect:/medicos";
    }

    @GetMapping("/editar/{id}")
    public String editar(@PathVariable Long id, Model model) {
        model.addAttribute("medico", medicoRepository.findById(id).orElseThrow());
        return "medico/form";
    }

    @GetMapping("/excluir/{id}")
    public String excluir(@PathVariable Long id) {
        medicoRepository.deleteById(id);
        return "redirect:/medicos";
    }

    @GetMapping("/{id}/consultas")
    public String consultasDoMedico(@PathVariable Long id, Model model) {
        Medico medico = medicoRepository.findById(id).orElseThrow();
        model.addAttribute("consultas", medico.getConsultas());
        model.addAttribute("medico", medico);
        return "medico/consultas";
    }
}