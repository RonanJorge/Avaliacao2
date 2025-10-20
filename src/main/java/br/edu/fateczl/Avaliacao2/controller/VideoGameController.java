package br.edu.fateczl.Avaliacao2.controller;

import java.io.File;
import java.nio.file.Files;
import java.util.ArrayList; // Novo
import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.jdbc.core.BeanPropertyRowMapper;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Controller;
import org.springframework.util.ResourceUtils;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.servlet.ModelAndView;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

@Controller
public class VideoGameController {

    @Autowired
    private JdbcTemplate jdbcTemplate;

    // Classe Model adaptada para os resultados de SELECT (id, nome)
    // Nota: Como suas tabelas terão nomes diferentes, 'nome' representa a curiosidade.
    public static class Videogame {
        private String id; 
        private String nome;
        
        public String getId() { return id; }
        public void setId(String id) { this.id = id; }
        public String getNome() { return nome; }
        public void setNome(String nome) { this.nome = nome; }
    }

    // =========================================================================================
    // MÉTODO 1: EXECUTAR TODOS OS INSERTS
    // =========================================================================================
    @GetMapping("/executarInsert")
    public String executarInsert(RedirectAttributes redirectAttributes) {
        
        // Lista de tabelas e arquivos a serem processados
        String[] tabelas = {"sony", "nintendo", "sega", "microsoft"}; 
        StringBuilder log = new StringBuilder();

        for (String tabela : tabelas) {
            String caminhoArquivo = "classpath:txts/" + tabela + ".txt"; 
            
            try {
                executarScriptSQL(caminhoArquivo);
                log.append("Tabela '").append(tabela).append("' populada com sucesso. ");
                
            } catch (Exception e) {
                log.append("ERRO ao popular a tabela '").append(tabela).append("'. Detalhes: ").append(e.getMessage());
                e.printStackTrace();
                // Opcional: para parar a execução ao primeiro erro, adicione um 'break;' aqui.
            }
        }

        if (log.toString().contains("ERRO")) {
             redirectAttributes.addFlashAttribute("alertaMensagem", "ERRO na inserção. Veja o log para detalhes. Log: " + log.toString());
        } else {
             redirectAttributes.addFlashAttribute("alertaMensagem", "Todas as tabelas foram populadas com sucesso! Log: " + log.toString());
        }
        
        return "redirect:/videogame"; 
    }

    /**
     * Função auxiliar para ler e executar um script SQL de um arquivo.
     */
    private void executarScriptSQL(String caminhoArquivo) throws Exception {
        // 1. LER O SCRIPT SQL DO ARQUIVO
        File arquivo = ResourceUtils.getFile(caminhoArquivo);
        // Usamos readAllBytes e new String para ler o arquivo inteiro como um script.
        String sqlScript = new String(Files.readAllBytes(arquivo.toPath())); 
        
        // 2. EXECUTAR O COMANDO INSERT NO BANCO DE DADOS
        // O método execute pode lidar com múltiplos comandos separados por ';'
        jdbcTemplate.execute(sqlScript);
    }

    // =========================================================================================
    // MÉTODO 2: CARREGAR AS TABELAS PARA EXIBIÇÃO
    // =========================================================================================
    @GetMapping("/videogame")
    public ModelAndView carregarVideogameLista() { 
        
        ModelAndView modelAndView = new ModelAndView("videogame");
        String[] tabelas = {"sony", "nintendo", "sega", "microsoft"}; 
        
        // A lista principal para exibir todos os dados (pode ser necessário no front-end)
        List<Videogame> listaConsolidada = new ArrayList<>();
        
        // Mapeia cada tabela para uma lista separada no Model
        for (String tabela : tabelas) {
            String sqlQuery = "SELECT id, curiosidade AS nome FROM " + tabela; 
            try {
                List<Videogame> listaTabela = jdbcTemplate.query(
                    sqlQuery, 
                    new BeanPropertyRowMapper<>(Videogame.class)
                );
                
                // Adiciona a lista específica ao Model (ex: listaSony, listaNintendo...)
                modelAndView.addObject("lista" + capitalize(tabela), listaTabela);
                listaConsolidada.addAll(listaTabela);
                
            } catch (Exception e) {
                modelAndView.addObject("erroLeitura", "Erro ao carregar dados da tabela " + tabela + ": " + e.getMessage());
                e.printStackTrace();
            }
        }
        
        // Adiciona a lista consolidada (opcional, para uma única exibição)
        modelAndView.addObject("listaVideogame", listaConsolidada);

        return modelAndView;
    }

    // Função auxiliar para capitalizar o nome da tabela (ex: sony -> Sony)
    private String capitalize(String str) {
        if (str == null || str.isEmpty()) {
            return str;
        }
        return str.substring(0, 1).toUpperCase() + str.substring(1);
    }
    
 // Dentro da sua classe VideoGameController

 // =========================================================================================
 // MÉTODO: BUSCAR CURIOSIDADE E RETORNAR NOVA PÁGINA (SUBSTITUI A VERSÃO AJAX)
 // =========================================================================================
 // O nome da rota permanece, mas agora retornamos um ModelAndView
 @GetMapping("/curiosidadeAleatoria/{tabela}")
 public ModelAndView getCuriosidadeAleatoria(@org.springframework.web.bind.annotation.PathVariable String tabela) {
     
     // O nome do SP (Stored Procedure) que funciona sem parâmetros
     String spName = "sp_curiosidade_" + tabela.toLowerCase();
     String sqlCall = "{CALL " + spName + "}"; 
     
     // Define a View que será carregada (vamos chamar de 'curiosidade')
     ModelAndView modelAndView = new ModelAndView("curiosidade"); 
     
     try {
         // Executar o SP SEM passar parâmetros
         String curiosidade = jdbcTemplate.queryForObject(
             sqlCall, 
             String.class
         );

         // Adiciona a curiosidade e o nome do console ao modelo
         modelAndView.addObject("curiosidadeTexto", curiosidade);
         modelAndView.addObject("consoleNome", tabela.toUpperCase());
         
     } catch (Exception e) {
         // Em caso de erro, adicione uma mensagem de erro em vez da curiosidade
         String erro = "Erro ao buscar curiosidade em " + tabela + ". Verifique se o SP '" + spName + "' existe e se retorna apenas uma coluna String. Detalhes: " + e.getMessage();
         modelAndView.addObject("curiosidadeTexto", "ERRO: " + erro);
         modelAndView.addObject("consoleNome", tabela.toUpperCase());
         e.printStackTrace();
     }

     return modelAndView;
 }


}