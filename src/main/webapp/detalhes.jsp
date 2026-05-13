<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="pt-br">
<head>
    <meta charset="UTF-8">
    <title>Detalhes do Item | Achados E Perdidos</title>
    <style>
        :root { --primary: #2563eb; --bg: #f8fafc; --text: #1e293b; }
        body { font-family: 'Segoe UI', sans-serif; background: var(--bg); color: var(--text); padding: 40px; }
        .card { max-width: 700px; margin: auto; background: white; padding: 30px; border-radius: 15px; box-shadow: 0 10px 15px rgba(0,0,0,0.05); }
        h1 { color: var(--primary); border-bottom: 2px solid #e2e8f0; padding-bottom: 15px; }
        .info-grid { display: grid; grid-template-columns: 1fr 1fr; gap: 20px; margin-top: 20px; }
        .label { font-weight: bold; color: #64748b; font-size: 0.9rem; text-transform: uppercase; }
        .value { font-size: 1.1rem; margin-top: 5px; }
        .full-width { grid-column: span 2; }
        .obs-box { background: #f1f5f9; padding: 15px; border-radius: 8px; margin-top: 10px; min-height: 60px; }
        .actions { margin-top: 30px; display: flex; gap: 15px; border-top: 1px solid #eee; padding-top: 20px; }
        .btn { padding: 10px 20px; border-radius: 8px; text-decoration: none; font-weight: 600; cursor: pointer; }
        .btn-back { background: #e2e8f0; color: #475569; }
        .btn-done { background: #16a34a; color: white; border: none; }
    </style>
</head>
<body>

<div class="card">
    <h1>📄 Detalhes do Item #${item.id}</h1>
    
    <div class="info-grid">
        <div>
            <div class="label">Descrição</div>
            <div class="value">${item.descricao}</div>
        </div>
        <div>
            <div class="label">Status</div>
            <div class="value"><strong>${item.status}</strong></div>
        </div>
        <div>
            <div class="label">Categoria</div>
            <div class="value">${item.categoria}</div>
        </div>
        <div>
            <div class="label">Data do Encontro</div>
            <div class="value">${item.dataEncontro}</div>
        </div>
        <div class="full-width">
            <div class="label">Local</div>
            <div class="value">${item.local}</div>
        </div>
        <div class="full-width">
            <div class="label">Observações</div>
            <div class="obs-box">${item.observacao != null ? item.observacao : 'Nenhuma observação cadastrada.'}</div>
        </div>
    </div>

    <div class="actions">
        <a href="index.jsp" class="btn btn-back">⬅ Voltar</a>
        <c:if test="${item.status == 'ACHADO'}">
            <button onclick="confirmarDevolucao(${item.id})" class="btn btn-done">✅ Marcar como Devolvido</button>
        </c:if>
    </div>
</div>

<script>
    function confirmarDevolucao(id) {
        if(confirm("Confirmar entrega deste item ao proprietário?")) {
            window.location.href = "AchadosPerdidosServlet?acao=devolver&id=" + id;
        }
    }
</script>

</body>
</html>