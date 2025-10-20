package br.edu.fateczl.Avaliacao2.repository;

import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;

import br.edu.fateczl.Avaliacao2.model.Candidato;

public interface ICandidatoRepository extends JpaRepository<Candidato, Integer> {

    // Buscar candidatos por curso (findBy)
    List<Candidato> findByCurso(String curso);

    // Buscar candidatos por bairro (findBy)
    List<Candidato> findByBairro(String bairro);

    // Listar candidatos ordenados por curso (JPQL)
    @Query("SELECT c FROM Candidato c ORDER BY c.curso")
    List<Candidato> buscarTodosOrdenadosPorCurso();

    // Listar candidatos ordenados por bairro (JPQL)
    @Query("SELECT c FROM Candidato c ORDER BY c.bairro")
    List<Candidato> buscarTodosOrdenadosPorBairro();

    // Native Query - 10 primeiros cadastrados 
    @Query(value = "SELECT TOP 10 id, nome_candidato, email, celular, bairro, curso, data_cadastro, " +
                   "CONVERT(CHAR(10), data_cadastro, 103) as dtCadastro " +
                   "FROM candidato " +
                   "ORDER BY data_cadastro ASC", nativeQuery = true)
    List<Candidato> buscar10PrimeirosCadastrados();

    // Native Query - 10 últimos cadastrados 
    @Query(value = "SELECT TOP 10 id, nome_candidato, email, celular, bairro, curso, data_cadastro, " +
                   "CONVERT(CHAR(10), data_cadastro, 103) as dtCadastro " +
                   "FROM candidato " +
                   "ORDER BY data_cadastro DESC", nativeQuery = true)
    List<Candidato> buscar10UltimosCadastrados();
}

