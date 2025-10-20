package br.edu.fateczl.Avaliacao2.repository;

import br.edu.fateczl.Avaliacao2.model.Usuario;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

@Repository
public interface IUsuarioRepository extends JpaRepository<Usuario, Long> {

    @Query(value = "EXEC validarLogin :login, :senha", nativeQuery = true)
    Integer validarLogin(@Param("login") String login, @Param("senha") String senha);
}

