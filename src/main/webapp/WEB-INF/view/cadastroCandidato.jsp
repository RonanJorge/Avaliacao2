<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/css/bootstrap.min.css" rel="stylesheet">
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/js/bootstrap.bundle.min.js"></script>
<script src="https://ajax.googleapis.com/ajax/libs/jquery/3.7.1/jquery.min.js"></script>
<title>Cadastro Candidato</title>
</head>
<body style="background-color: lightblue;">
    <br />
    <div class="container" align="center">
        <h1>Cadastrar Candidato</h1>
        <br />

        <!-- Mensagens de sucesso ou erro -->
        <c:if test="${not empty mensagemSucesso}">
            <div class="alert alert-success text-center" role="alert">
                ${mensagemSucesso}
            </div>
        </c:if>
        <c:if test="${not empty mensagemErro}">
            <div class="alert alert-danger text-center" role="alert">
                ${mensagemErro}
            </div>
        </c:if>

        <form action="candidato" method="post">
            <table>
                <tr>
                    <td>
                        <label for="nome">Nome Completo</label>
                    </td>
                    <td colspan="4">
                        <input type="text" 
                               id="nomeCandidato" name="nomeCandidato" placeholder="Nome completo"
                               value='<c:out value="${candidato != null ? candidato.nomeCandidato : ''}"/>'
                               class="input-group input-group-lg" required>
                    </td>
                </tr>
                <tr>
                    <td>
                        <label for="email">Email</label>
                    </td>
                    <td colspan="4">
                        <input type="text" 
                               id="email" name="email" placeholder="Email"
                               value='<c:out value="${candidato != null ? candidato.email : ''}"/>'
                               class="input-group input-group-lg" required>
                    </td>
                </tr>
                <tr>
                    <td>
                        <label for="celular">Celular</label>
                    </td>
                    <td colspan="4">
                        <input type="text" 
                               id="celular" name="celular" placeholder="Celular"
                               value='<c:out value="${candidato != null ? candidato.celular : ''}"/>'
                               class="input-group input-group-lg" required>
                    </td>
                </tr>
                <tr>
                    <td>
                        <label for="bairro">Bairro</label>
                    </td>
                    <td colspan="4">
                        <input type="text" 
                               id="bairro" name="bairro" placeholder="Bairro"
                               value='<c:out value="${candidato != null ? candidato.bairro : ''}"/>'
                               class="input-group input-group-lg" required>
                    </td>
                </tr>
                <tr>
                    <td>
                        <label for="curso">Curso</label>
                    </td>
                    <td colspan="4">
                        <select id="curso" name="curso" class="form-select form-select-lg" required>
                            <option value="">Selecione um curso</option>
                            <option value="AMS" <c:if test="${candidato.curso == 'AMS'}">selected</c:if>>AMS – Análise e Desenvolvimento de Sistemas</option>
                            <option value="ADS" <c:if test="${candidato.curso == 'ADS'}">selected</c:if>>Análise e Desenvolvimento de Sistemas</option>
                            <option value="COMEX" <c:if test="${candidato.curso == 'COMEX'}">selected</c:if>>Comércio Exterior</option>
                            <option value="DPP" <c:if test="${candidato.curso == 'DPP'}">selected</c:if>>Desenvolvimento de Produtos Plásticos</option>
                            <option value="DSM" <c:if test="${candidato.curso == 'DSM'}">selected</c:if>>Desenvolvimento de Software Multiplataforma</option>
                            <option value="GRH" <c:if test="${candidato.curso == 'GRH'}">selected</c:if>>Gestão de Recursos Humanos</option>
                            <option value="GE" <c:if test="${candidato.curso == 'GE'}">selected</c:if>>Gestão Empresarial</option>
                            <option value="LOG" <c:if test="${candidato.curso == 'LOG'}">selected</c:if>>Logística</option>
                            <option value="POL" <c:if test="${candidato.curso == 'POL'}">selected</c:if>>Polímeros</option>
                        </select>
                    </td>
                </tr>
            </table>

            <br />
            <table>
                <tr>
                    <td>
                        <div class="form-check">
                            <input class="form-check-input" type="checkbox" id="concordoMensagens">
                            <label class="form-check-label" for="concordoMensagens">
                                Concordo em receber mensagens da Fatec ZL
                            </label>
                        </div>
                    </td>
                </tr>
                <tr>
                    <td align="center">
                        <input type="submit"
                               id="botao" name="botao" value="Cadastrar"
                               class="btn btn-success">
                    </td>
                </tr>
            </table>
        </form>
    </div>
</body>
</html>
