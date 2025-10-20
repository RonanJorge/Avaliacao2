package br.edu.fateczl.Avaliacao2.controller;

import jakarta.servlet.http.HttpSession;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.*;
import br.edu.fateczl.Avaliacao2.repository.IUsuarioRepository;

@Controller
public class LoginController {

    @Autowired
    private IUsuarioRepository usuarioRepository;

    @GetMapping("/acessoRestrito")
    public String mostrarLogin() {
        return "acessoRestrito";
    }

    @PostMapping("/login")
    public String fazerLogin(@RequestParam String login,
                             @RequestParam String senha,
                             @RequestParam(required=false) String destino,
                             HttpSession session) {

        Integer valido = usuarioRepository.validarLogin(login, senha);

        if (valido != null && valido == 1) {
            session.setAttribute("mostrarPagina", true);
            if (destino == null || destino.isEmpty()) {
                destino = "consultaCandidatos";
            }
            return "redirect:/" + destino;
        } else {
            return "redirect:/acessoRestrito?erro=true";
        }
    }
    
    
}
