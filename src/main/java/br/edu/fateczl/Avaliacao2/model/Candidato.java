package br.edu.fateczl.Avaliacao2.model;


import java.time.LocalDateTime;

import org.hibernate.annotations.Formula;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.Table;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@NoArgsConstructor
@AllArgsConstructor
@Entity
@Table(name = "candidato")
public class Candidato {
	
	@Id
	@GeneratedValue(strategy = GenerationType.IDENTITY)
	@Column(name = "id", nullable = false)
	private Integer id;
	@Column(name = "nome_candidato", length = 70, nullable = false)
	private String nomeCandidato;
	@Column(name = "email", length = 70, nullable = false)
	private String email;
	@Column(name = "celular", nullable = false)
	private String celular;
	@Column(name = "bairro", length = 30, nullable = false)
	private String bairro;
//	O curso deve vir de uma lista ou String??
	@Column(name = "curso", length = 30, nullable = false)
	private String curso;
	@Column(name = "data_cadastro", nullable = false)
	private LocalDateTime dataCadastro;
	@Formula("CONVERT(CHAR(10), data_cadastro, 103)")
	private String dtCadastro;
	
}
