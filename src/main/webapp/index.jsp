<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="pt-br">
<head>
    <meta charset="UTF-8">
    <title>Painel Achados E Perdidos</title>
    <style>
        :root { --primary: #2563eb; --success: #16a34a; --error: #dc2626; --bg: #f8fafc; }
        body { font-family: 'Segoe UI', sans-serif; background: var(--bg); padding: 20px; }
        .container { max-width: 1000px; margin: auto; background: white; padding: 2rem; border-radius: 12px; box-shadow: 0 4px 6px rgba(0,0,0,0.1); }
        
        /* Estilo da Mensagem do Banco (Feedback) */
        .alert { 
            padding: 15px; 
            margin-bottom: 20px; 
            border-radius: 8px; 
            font-weight: 600;
            text-align: center;
            animation: fadeIn 0.5s;
        }
        .alert-success { background: #dcfce7; color: var(--success); border: 1px solid var(--success); }
        .alert-error { background: #fee2e2; color: var(--error); border: 1px solid var(--error); }

        table { width: 100%; border-collapse: collapse; margin-top: 20px; }
        th { text-align: left; padding: 12px; border-bottom: 2px solid #e2e8f0; background: #f8fafc; }
        td { padding: 12px; border-bottom: 1px solid #f1f5f9; }
        tr:hover { background: #f8fafc; }
        
        .btn-novo { background: var(--primary); color: white; padding: 10px 20px; text-decoration: none; border-radius: 6px; float: right; }
        
        @keyframes fadeIn { from { opacity: 0; transform: translateY(-10px); } to { opacity: 1; transform: translateY(0); } }
    </style>
</head>
<body>

<div class="container">
    <c:if test="${not empty mensagem}">
        <div class="alert ${tipoMensagem == 'erro' ? 'alert-error' : 'alert-success'}">
            ${mensagem}
        </div>
    </c:if>

    <div style="overflow: hidden;">
        <h1 style="display: inline-block;">📦 Itens Registrados</h1>
        <a href="cadastro.jsp" class="btn-novo">+ Novo Cadastro</a>
    </div>

    <table>
        <thead>
            <tr>
                <th>Descrição</th>
                <th>Categoria</th>
                <th>Status</th>
                <th>Ações</th>
            </tr>
        </thead>
        <tbody>
            <c:choose>
                <c:when test="${not empty itens}">
                    <c:forEach var="item" items="${itens}">
                        <tr>
                            <td><strong>${item.descricao}</strong></td>
                            <td>${item.categoria}</td>
                            <td>${item.status}</td>
                            <td>
                                <button onclick="confirmarExclusao(${item.id})" style="border:none; background:none; cursor:pointer;">🗑️</button>
                            </td>
                        </tr>
                    </c:forEach>
                </c:when>
                <c:otherwise>
                    <tr>
                        <td colspan="4" style="text-align:center; padding: 30px; color: #64748b;">
                            Nenhum item encontrado.
                        </td>
                    </tr>
                </c:otherwise>
            </c:choose>
        </tbody>
    </table>
</div>

<script>
    function confirmarExclusao(id) {
        if(confirm("Deseja excluir este item?")) {
            window.location.href = "AchadosPerdidosServlet?acao=excluir&id=" + id;
        }
    }
</script>

</body>
</html>