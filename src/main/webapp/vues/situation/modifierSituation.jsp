<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="model.Situation"%>
<jsp:include page="/vues/commun.jsp" />
<% Situation s = (Situation) request.getAttribute("sSituation"); %>
<main>
    <div class="page-header">
        <div class="page-header-inner">
            <div class="page-title-group"><h1><i class="las la-edit"></i> Modifier la situation</h1></div>
            <a href="${pageContext.request.contextPath}/ServletSituation/lister" class="btn btn-secondary"><i class="las la-arrow-left"></i> Retour</a>
        </div>
    </div>
    <div class="page-content">
        <div class="form-card" style="max-width:600px;">
            <form method="POST" action="${pageContext.request.contextPath}/ServletSituation/modifier">
                <input type="hidden" name="idSituation" value="<%= s.getId() %>">
                <div class="form-grid">
                    <div class="form-group full">
                        <label><i class="las la-tag"></i> Libellé *</label>
                        <input type="text" name="libelle" required value="<%= s.getLibelle() %>">
                    </div>
                    <div class="form-group full">
                        <label><i class="las la-comment-alt"></i> Description</label>
                        <textarea name="description" rows="3" style="width:100%;padding:10px;border:1px solid var(--border);border-radius:var(--radius-sm);font-family:inherit;font-size:14px;resize:vertical;"><%= s.getDescription() != null ? s.getDescription() : "" %></textarea>
                    </div>
                </div>
                <div class="form-actions">
                    <a href="${pageContext.request.contextPath}/ServletSituation/lister" class="btn btn-secondary">Annuler</a>
                    <button type="submit" class="btn btn-primary"><i class="las la-save"></i> Enregistrer</button>
                </div>
            </form>
        </div>
    </div>
</main>
</body></html>
