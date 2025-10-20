<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Escolha seu video game</title>
    <style>
        body { font-family: Arial, sans-serif; text-align: center; color: white; }
        h1 { color: white; }
        .fabricante-container {
            display: flex;
            justify-content: center;
            gap: 40px;
            margin-top: 50px;
        }
        .fabricante-item {
            text-align: center;
            border: 1px solid #ccc;
            padding: 15px;
            border-radius: 8px;
            background-color: #222;
            /* Adicionado: Cursor pointer para indicar clicável */
            cursor: pointer; 
            transition: transform 0.2s;
        }
        .fabricante-item:hover {
            transform: scale(1.05); /* Efeito de hover */
        }
        img { 
            width: 100px;
            height: 100px;
            margin-top: 10px;
        }
        .fabricante-nome {
            font-size: 1.2em;
            margin-bottom: 5px;
            color: orange;
        }
        /* Estilo para a área de exibição */
        #curiosidade-area {
            margin: 50px auto 20px;
            padding: 20px;
            width: 70%;
            min-height: 80px;
            border: 2px solid orange;
            border-radius: 10px;
            background-color: #333;
            color: white;
            font-size: 1.1em;
            text-align: left;
        }
    </style>
</head>
<body style="background-color: black;">

    <h1>Escolha o seu video game! Clique no logo para uma curiosidade!</h1>
    
    <div class="fabricante-container">
    
        <a href="${pageContext.request.contextPath}/curiosidadeAleatoria/sony" class="fabricante-item">
            <p class="fabricante-nome"><strong>Sony</strong></p>
            <img src="${pageContext.request.contextPath}/resources/img/Sony.gif" alt="Logo Sony">
        </a>

        <a href="${pageContext.request.contextPath}/curiosidadeAleatoria/microsoft" class="fabricante-item">
            <p class="fabricante-nome"><strong>Microsoft</strong></p>
            <img src="${pageContext.request.contextPath}/resources/img/Microsoft.gif" alt="Logo Microsoft">
        </a>

        <a href="${pageContext.request.contextPath}/curiosidadeAleatoria/nintendo" class="fabricante-item">
            <p class="fabricante-nome"><strong>Nintendo</strong></p>
            <img src="${pageContext.request.contextPath}/resources/img/Nintendo.gif" alt="Logo Nintendo">
        </a>

        <a href="${pageContext.request.contextPath}/curiosidadeAleatoria/sega" class="fabricante-item">
            <p class="fabricante-nome"><strong>SEGA</strong></p>
            <img src="${pageContext.request.contextPath}/resources/img/Sega.gif" alt="Logo SEGA">
        </a>

    </div>

    <p style="margin-top: 50px;"><a href="${pageContext.request.contextPath}/inicio" style="color: lightblue;">Voltar para o início</a></p>

    <script>
        <c:if test="${not empty alertaMensagem}">
            var msg = '<c:out value="${alertaMensagem}" escapeXml="true"/>';
            alert(msg);
        </c:if>
    </script>
    

</body>
</html>