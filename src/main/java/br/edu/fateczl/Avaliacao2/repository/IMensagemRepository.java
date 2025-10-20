package br.edu.fateczl.Avaliacao2.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import br.edu.fateczl.Avaliacao2.model.Mensagem;

public interface IMensagemRepository extends JpaRepository<Mensagem, Integer> {
    // save(), findById(), findAll(), deleteById(), etc.
}

