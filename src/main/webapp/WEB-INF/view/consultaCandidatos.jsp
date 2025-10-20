<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%-- <%
    Boolean mostrarPagina = (Boolean) session.getAttribute("mostrarPagina");

    if (mostrarPagina == null || !mostrarPagina) {
        response.sendRedirect("acessoRestrito?destino=consultaCandidatos");
        return;
    }

    // Remove o atributo para que o login seja solicitado novamente na próxima visita
    session.removeAttribute("mostrarPagina");
%> --%>
<!DOCTYPE html>
<html>
<head>
<style> body {background-color: lightblue;}</style>
<meta charset="UTF-8">
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-LN+7fdVzj6u52u30Kp6M/trliBMCMKTyK833zpbD+pXdCLuTusPj697FH4R/5mcr" crossorigin="anonymous">
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/js/bootstrap.bundle.min.js" integrity="sha384-ndDqU0Gzau9qJ1lfW4pNLlhNTkCfHzAVBReH9diLvGRem5+R9g2FzA8ZGN954O5Q" crossorigin="anonymous"></script>
<script src="https://ajax.googleapis.com/ajax/libs/jquery/3.7.1/jquery.min.js"></script>
<title>Consulta Candidatos</title>
</head>
<body style="background-color: lightblue;">
	<div class="container" align="center">
		<h1>Consultar Candidatos</h1>
		<br />
		<form action="consulta" method="get">
			<table>
				<tr>
					<td colspan="1">
						<select id="curso" name="curso" class="form-select form-select-lg">
						    <option value="">Selecione um curso</option>
						    <option value="AMS" ${candidato.curso == 'AMS' ? 'selected' : ''}>
						        AMS – Análise e Desenvolvimento de Sistemas
						    </option>
						    <option value="ADS" ${candidato.curso == 'ADS' ? 'selected' : ''}>
						        Análise e Desenvolvimento de Sistemas
						    </option>
						    <option value="COMEX" ${candidato.curso == 'COMEX' ? 'selected' : ''}>
						        Comércio Exterior
						    </option>
						    <option value="DPP" ${candidato.curso == 'DPP' ? 'selected' : ''}>
						        Desenvolvimento de Produtos Plásticos
						    </option>
						    <option value="DSM" ${candidato.curso == 'DSM' ? 'selected' : ''}>
						        Desenvolvimento de Software Multiplataforma
						    </option>
						    <option value="GRH" ${candidato.curso == 'GRH' ? 'selected' : ''}>
						        Gestão de Recursos Humanos
						    </option>
						    <option value="GE" ${candidato.curso == 'GE' ? 'selected' : ''}>
						        Gestão Empresarial
						    </option>
						    <option value="LOG" ${candidato.curso == 'LOG' ? 'selected' : ''}>
						        Logística
						    </option>
						    <option value="POL" ${candidato.curso == 'POL' ? 'selected' : ''}>
						        Polímeros
						    </option>
						</select>
					</td>
					<td colspan="1">
						<input type="submit"
						id="botao" name="botao" value="Buscar por Curso"
						class="btn btn-dark">
					</td>
				</tr>
				<tr>
					<td colspan="1">
						<input type="text" 
						id="bairro" name="bairro" placeholder="Inserir Bairro"
						value='<c:out value="${candidato.bairro }"/>'
						class="input-group input-group-lg">
					</td>
					<td colspan="1">
						<input type="submit"
						id="botao" name="botao" value="Buscar por Bairro"
						class="btn btn-danger">
					</td>
				</tr>
				<tr>
					<td colspan="2">
						<input type="submit"
						id="botao" name="botao" value="Listar candidatos ordenados por Curso"
						class="btn btn-success">
					</td>
				</tr>
				<tr>
					<td colspan="2">
						<input type="submit"
						id="botao" name="botao" value="Listar candidatos ordenados por Bairro"
						class="btn btn-warning">
					</td>
				</tr>
				<tr>
					<td colspan="2">
						<input type="submit"
						id="botao" name="botao" value="Listar 10 primeiros candidatos cadastrados"
						class="btn btn-info">
					</td>
				</tr>
				<tr>
					<td colspan="2">
						<input type="submit"
						id="botao" name="botao" value="Listar 10 últimos candidatos cadastrados"
						class="btn btn-primary">
					</td>
				</tr>
			</table>
		</form>
		<c:if test="${not empty candidatos}">
		    <br/>
		    <div class="container" align="center">
		        <h3>Resultados</h3>
		        <table class="table table-bordered table-striped">
		            <thead>
		                <tr>
		                    <th>Nome</th>
		                    <th>Email</th>
		                    <th>Celular</th>
		                    <th>Bairro</th>
		                    <th>Curso</th>
		                    <th>Data Cadastro</th>
		                </tr>
		            </thead>
		            <tbody>
		                <c:forEach var="c" items="${candidatos}">
		                    <tr>
		                        <td><c:out value="${c.nomeCandidato}"/></td>
		                        <td><c:out value="${c.email}"/></td>
		                        <td><c:out value="${c.celular}"/></td>
		                        <td><c:out value="${c.bairro}"/></td>
		                        <td><c:out value="${c.curso}"/></td>
		                        <td><c:out value="${c.dataCadastro}"/></td>
		                    </tr>
		                </c:forEach>
		            </tbody>
		        </table>
		    </div>
		</c:if>
		
	</div>
</body>
</html>