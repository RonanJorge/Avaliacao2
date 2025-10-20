<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-LN+7fdVzj6u52u30Kp6M/trliBMCMKTyK833zpbD+pXdCLuTusPj697FH4R/5mcr" crossorigin="anonymous">
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/js/bootstrap.bundle.min.js" integrity="sha384-ndDqU0Gzau9qJ1lfW4pNLlhNTkCfHzAVBReH9diLvGRem5+R9g2FzA8ZGN954O5Q" crossorigin="anonymous"></script>
<script src="https://ajax.googleapis.com/ajax/libs/jquery/3.7.1/jquery.min.js"></script>
<title>Acesso Restrito</title>
</head>
<body style="background-color: lightblue;">
	<br />
	<div class="container" align="center">
		<h1>Acesso Restrito </h1>
		<br />
		<form action="login" method="post">
			<table>
				<tr>
					<td >
						<label for="login">Login</label>
					</td>
					<td colspan="4">
						<input type="text" 
						id="login" name="login" placeholder="Login"
						value='<c:out value="${usuario.login }"/>'
						class="input-group input-group-lg">
					</td>
				</tr>
				<tr>
					<td >
						<label for="senha">Senha</label>
					</td>
					<td colspan="4">
						<input type="text" 
						id="senha" name="senha" placeholder="Senha"
						value='<c:out value="${usuario.senha}"/>'
						class="input-group input-group-lg">
					</td>
				</tr>
				<tr>
					<td>
						<input type="submit"
						id="botao" name="botao" value="Enviar"
						class="btn btn-success">
					</td>
				</tr>
			</table>
		</form>
	</div>
</body>
</html>