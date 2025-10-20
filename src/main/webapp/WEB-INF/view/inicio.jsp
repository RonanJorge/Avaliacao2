<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%-- ➡️ 1. IMPORTAÇÃO OBRIGATÓRIA DO JSTL PARA LER A MENSAGEM --%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %> 
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Início - Avaliação 2</title>
    
    <style>
        html, body {
            margin: 0;
            padding: 0;
            width: 100%;
            height: 100%;
            overflow: hidden; 
        }

        body {
            background-image: url('${pageContext.request.contextPath}/resources/img/meu_gif.gif'); 
            background-repeat: no-repeat; 
            background-position: center center; 
            background-size: cover; 
            background-attachment: fixed;
        }
        
        #conteudo {
            color: white;
            padding: 20px;
            font-family: Arial, sans-serif;
            text-align: center;
        }
    </style>
</head>
<body>

    <div id="conteudo">
        <h1>BEM-VINDO(A)!!</h1>
        
        <%-- O link já está apontando para o Controller correto --%>
        <p><a href="${pageContext.request.contextPath}/executarInsert">CLIQUE AQUI PARA ESCOLHER SEU VIDEO GAME!!</a></p>
    </div>

    <%-- ➡️ 2. BLOCO JAVASCRIPT PARA EXIBIR O POP-UP --%>
    <script>
        // A tag JSTL verifica se a variável 'alertaMensagem' (enviada pelo Controller) existe.
        <c:if test="${not empty alertaMensagem}">
            // Converte a mensagem do Java/JSP para uma string JavaScript.
            // O escapeXml="true" evita problemas de segurança e quebra de código.
            var msg = '<c:out value="${alertaMensagem}" escapeXml="true"/>';
            alert(msg);
        </c:if>
    </script>

</body>
</html>