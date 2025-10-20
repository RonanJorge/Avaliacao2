package br.edu.fateczl.Avaliacao2.controller;

import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.validation.BindingResult;
import org.springframework.validation.annotation.Validated;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;


import br.edu.fateczl.Avaliacao2.model.Candidato;
import br.edu.fateczl.Avaliacao2.repository.ICandidatoRepository;
import jakarta.servlet.http.HttpSession;

import org.springframework.ui.Model;

@Controller
public class CandidatoController {

    @Autowired
    private ICandidatoRepository candidatoRepository;

    // === Cadastro ===
    @GetMapping("/cadastroCandidato")
    public String abrirCadastro(@ModelAttribute("candidato") Candidato candidato) {
        return "cadastroCandidato";
    }

    @PostMapping("/candidato")
    public String salvarCandidato(@Validated @ModelAttribute("candidato") Candidato candidato, 
                                  BindingResult result,
                                  RedirectAttributes redirectAttributes) {
        if (result.hasErrors()) {
            return "cadastroCandidato";
        }
        candidato.setDataCadastro(LocalDateTime.now());
        candidatoRepository.save(candidato);
        redirectAttributes.addFlashAttribute("mensagemSucesso", "Cadastrado com sucesso!");
        return "redirect:/cadastroCandidato";
    }

    // === Consulta ===
    @GetMapping("/consultaCandidatos")
    public String abrirConsulta(HttpSession session, Model model) {
        Boolean mostrarPagina = (Boolean) session.getAttribute("mostrarPagina");
        if (mostrarPagina == null || !mostrarPagina) {
            return "redirect:/acessoRestrito?destino=consultaCandidatos";
        }
        return "consultaCandidatos";
    }

    @GetMapping("/consulta")
    public String consultarCandidatos(@RequestParam(required = false) String curso,
                                      @RequestParam(required = false) String bairro,
                                      @RequestParam String botao,
                                      Model model) {
        List<Candidato> candidatos = new ArrayList<>();

        switch (botao) {
            case "Buscar por Curso":
                if (curso != null && !curso.isEmpty()) {
                    candidatos = candidatoRepository.findByCurso(curso);
                }
                break;
            case "Buscar por Bairro":
                if (bairro != null && !bairro.isEmpty()) {
                    candidatos = candidatoRepository.findByBairro(bairro);
                }
                break;
            case "Listar candidatos por Curso":
                candidatos = candidatoRepository.buscarTodosOrdenadosPorCurso();
                break;
            case "Listar candidatos por Bairro":
                candidatos = candidatoRepository.buscarTodosOrdenadosPorBairro();
                break;
            case "Listar 10 primeiros candidatos cadastrados":
                candidatos = candidatoRepository.buscar10PrimeirosCadastrados();
                break;
            case "Listar 10 últimos candidatos cadastrados":
                candidatos = candidatoRepository.buscar10UltimosCadastrados();
                break;
        }

        // 
        model.addAttribute("candidatos", candidatos);

        return "consultaCandidatos"; // volta para a JSP
    }
    
    
}
