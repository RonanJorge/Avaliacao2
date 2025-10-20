package br.edu.fateczl.Avaliacao2.controller;

import java.util.List;
import java.util.Optional;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import br.edu.fateczl.Avaliacao2.model.Mensagem;
import br.edu.fateczl.Avaliacao2.repository.IMensagemRepository;
import jakarta.servlet.http.HttpSession;

@Controller
public class MensagemController {

    @Autowired
    private IMensagemRepository repo;

    // Abrir página de cadastro
    @GetMapping("/cadastroTipo")
    public String abrirCadastro(HttpSession session, Model model, @ModelAttribute("mensagem") Mensagem mensagem) {
        Boolean mostrarPagina = (Boolean) session.getAttribute("mostrarPagina");
        if (mostrarPagina == null || !mostrarPagina) {
            return "redirect:/acessoRestrito?destino=cadastroTipo";
        }
        return "cadastroTipo";
    }

    // Processar ações do formulário
    @PostMapping("/mensagem")
    public String processarMensagem(@ModelAttribute("mensagem") Mensagem mensagem,
                                    @RequestParam String botao,
                                    HttpSession session,
                                    Model model) {
        Boolean mostrarPagina = (Boolean) session.getAttribute("mostrarPagina");
        if (mostrarPagina == null || !mostrarPagina) {
            return "redirect:/acessoRestrito?destino=cadastroTipo";
        }

        try {
            switch (botao) {
                case "Inserir":
                    mensagem.setId(0); // garante que o ID seja gerado automaticamente
                    repo.save(mensagem);
                    model.addAttribute("saida", "Mensagem inserida com sucesso!");
                    break;

                case "Atualizar":
                    Optional<Mensagem> msgExistente = repo.findById(mensagem.getId());
                    if (msgExistente.isPresent()) {
                        Mensagem m = msgExistente.get();
                        m.setTipo(mensagem.getTipo());
                        m.setTexto(mensagem.getTexto());
                        repo.save(m);
                        model.addAttribute("saida", "Mensagem atualizada com sucesso!");
                    } else {
                        model.addAttribute("erro", "Mensagem não encontrada para atualização.");
                    }
                    break;

                case "Listar":
                    List<Mensagem> mensagens = repo.findAll();
                    model.addAttribute("mensagens", mensagens);
                    break;

                case "Buscar":
                    Optional<Mensagem> msgBuscada = repo.findById(mensagem.getId());
                    if (msgBuscada.isPresent()) {
                        model.addAttribute("mensagem", msgBuscada.get());
                    } else {
                        model.addAttribute("erro", "Mensagem não encontrada.");
                    }
                    break;
            }
        } catch (Exception e) {
            model.addAttribute("erro", "Erro ao processar a mensagem: " + e.getMessage());
        }

        return "cadastroTipo";
    }

    // Abrir edição de mensagem
    @GetMapping("/mensagem")
    public String editarMensagem(@RequestParam int id, HttpSession session, Model model) {
        Boolean mostrarPagina = (Boolean) session.getAttribute("mostrarPagina");
        if (mostrarPagina == null || !mostrarPagina) {
            return "redirect:/acessoRestrito?destino=cadastroTipo";
        }

        Optional<Mensagem> msg = repo.findById(id);
        if (msg.isPresent()) {
            model.addAttribute("mensagem", msg.get());
        } else {
            model.addAttribute("erro", "Mensagem não encontrada.");
        }
        return "cadastroTipo";
    }
}
