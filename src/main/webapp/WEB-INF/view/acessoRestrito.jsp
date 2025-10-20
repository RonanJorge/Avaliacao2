<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/css/bootstrap.min.css" rel="stylesheet">
<title>Acesso Restrito</title>
</head>
<body style="background-color: lightblue;">
<div class="container" align="center">
    <h1>Acesso Restrito</h1>
    <br/>

    <c:if test="${param.erro != null}">
        <p style="color:red;">Login ou senha incorretos!</p>
    </c:if>

    <form action="login" method="post">
        <!-- Destino da página que o usuário quer acessar -->
        <input type="hidden" name="destino" value="${param.destino != null ? param.destino : 'consultaCandidatos'}">

        <input type="text" name="login" placeholder="Login" class="form-control mb-2">
        <input type="password" name="senha" placeholder="Senha" class="form-control mb-2">
        <input type="submit" value="Enviar" class="btn btn-success">
    </form>
</div>
</body>
</html>
