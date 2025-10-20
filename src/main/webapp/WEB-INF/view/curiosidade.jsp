<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Curiosidade sobre ${consoleNome}</title>
    
    <meta http-equiv="refresh" 
          content="15; URL=${pageContext.request.contextPath}/cadastroCandidato">
          
    <style>
        body { font-family: Arial, sans-serif; text-align: center; background-color: black; color: white; }
        .curiosidade-box {
            margin: 50px auto;
            padding: 30px;
            width: 80%;
            border: 3px solid orange;
            border-radius: 12px;
            background-color: #222;
        }
        h1 { color: orange; }
        .curiosidade-texto {
            font-size: 1.5em;
            line-height: 1.6;
        }
        .countdown {
            margin-top: 20px;
            font-size: 0.9em;
            color: #ccc;
        }
    </style>
</head>
<body>

    <div class="curiosidade-box">
        
        <h1>Curiosidade Aleatória: ${consoleNome}</h1>
        
        <p class="curiosidade-texto">
            <c:out value="${curiosidadeTexto}" escapeXml="false"/>
        </p>

        <p class="countdown">Redirecionando para a página de Cadastro em <span id="timer">15</span> segundos...</p>
        
    </div>

    <p>
        <a href="${pageContext.request.contextPath}/videogame" style="color: lightblue;">
            Voltar para a escolha de consoles
        </a>
    </p>

    <script>
        var timeLeft = 15;
        var timerElement = document.getElementById('timer');

        var countdownTimer = setInterval(function(){
            timeLeft--;
            if (timerElement) {
                timerElement.innerHTML = timeLeft;
            }
            if (timeLeft <= 0) {
                clearInterval(countdownTimer);
                // O meta tag fará o redirecionamento, mas este script 
                // garante que a contagem pare em 0.
            }
        }, 1000);
    </script>

</body>
</html>