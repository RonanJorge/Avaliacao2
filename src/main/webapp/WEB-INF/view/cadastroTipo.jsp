<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%-- <%
    Boolean mostrarPagina = (Boolean) session.getAttribute("mostrarPagina");

    if (mostrarPagina == null || !mostrarPagina) {
        response.sendRedirect("acessoRestrito?destino=cadastroTipo");
        return;
    }

    session.removeAttribute("mostrarPagina");
%>  --%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-LN+7fdVzj6u52u30Kp6M/trliBMCMKTyK833zpbD+pXdCLuTusPj697FH4R/5mcr" crossorigin="anonymous">
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/js/bootstrap.bundle.min.js" integrity="sha384-ndDqU0Gzau9qJ1lfW4pNLlhNTkCfHzAVBReH9diLvGRem5+R9g2FzA8ZGN954O5Q" crossorigin="anonymous"></script>
<script src="https://ajax.googleapis.com/ajax/libs/jquery/3.7.1/jquery.min.js"></script>
<title>Cadastro Mensagens</title>
</head>
<body style="background-color: lightblue;">
	<br />
	<div class="container" align="center">
		<h1>Cadastrar de Mensagens</h1>
		<br />
		<form action="mensagem" method="post">
			<input type="hidden" id="id" name="id" value="<c:out value='${mensagem.id}'/>">
			<table>
				<%-- <tr>
					<td >
						<label for="id">ID da Mensagem</label>
					</td>
					<td colspan="3">
						<input type="number" min="1" step="1"
						id="id" name="id" placeholder="ID da Mensagem"
						value='<c:out value="${mensagem.id }"/>'
						class="input-group input-group-lg" >
					</td>
					<td colspan="1">
						<input type="submit"
						id="botao" name="botao" value="Buscar"
						class="btn btn-dark">
					</td>				
				</tr> --%>
				<tr>
					<td >
						<label for="tipo">Tipo da Mensagem </label>
					</td>
					<td colspan="6">
						<input type="text" 
						id="tipo" name="tipo" placeholder="Tipo da Mensagem"
						value='<c:out value="${mensagem.tipo }"/>'
						class="input-group input-group-lg">
					</td>
				</tr>
				<tr>
					<td >
						<label for="texto">Texto da Mensagem </label>
					</td>
					<td colspan="6">
						<textarea id="texto" name="texto" rows="2" class="input-group input-group-lg" placeholder="Texto da Mensagem">
						    <c:out value="${mensagem.texto}" />
						</textarea>
					</td>
				</tr>
				<tr>
					<td >
						<label > </label>
					</td>
					<td>
						<input type="submit"
						id="botao" name="botao" value="Inserir"
						class="btn btn-success">
					</td>								
					<td>
						<input type="submit"
						id="botao" name="botao" value="Atualizar"
						class="btn btn-warning">
					</td>																
					<td>
						<input type="submit"
						id="botao" name="botao" value="Listar"
						class="btn btn-info">
					</td>								
				</tr>
			</table>
		</form>
	</div>
	<br />
	<div class="container" align="center">
		<c:if test="${not empty saida }">
			<h2 style="color: blue;"><c:out value="${saida }" /></h2>
		</c:if>
	</div>
	<div class="container" align="center">
		<c:if test="${not empty erro }">
			<h2 style="color: red;"><c:out value="${erro }" /></h2>
		</c:if>
	</div>
	<div class="container" align="center">
		<c:if test="${not empty mensagens }">
			<table class="table table-dark table-striped">
				<thead>
					<tr>
						<th>Id</th>
						<th>Tipo </th>
						<th>Texto</th>
						<th></th>
					</tr>
				</thead>
				<tbody>
					<c:forEach var="mensagem" items="${mensagens }">
						<tr>
							<td>${mensagem.id }</td>
							<td>${mensagem.tipo }</td>
							<td>${mensagem.texto }</td>
							<td><a href="mensagem?id=${mensagem.id}">EDITAR</a></td>
							
						</tr>
					</c:forEach>
				</tbody>
			</table>
		</c:if>
	</div>
</body>
</html>