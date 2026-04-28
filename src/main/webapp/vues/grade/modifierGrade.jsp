<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="model.Grade"%>
<jsp:include page="/vues/commun.jsp" />
<% Grade g = (Grade) request.getAttribute("pGrade"); %>
<main>
    <div class="page-header">
        <div class="page-header-inner">
            <div class="page-title-group"><h1><i class="las la-edit"></i> Modifier le grade</h1></div>
            <a href="${pageContext.request.contextPath}/ServletGrade/lister" class="btn btn-secondary"><i class="las la-arrow-left"></i> Retour</a>
        </div>
    </div>
    <div class="page-content">
        <div class="form-card" style="max-width:600px;">
            <form method="POST" action="${pageContext.request.contextPath}/ServletGrade/modifier">
                <input type="hidden" name="idGrade" value="<%= g.getId() %>">
                <div class="form-grid">
                    <div class="form-group full">
                        <label>Libellé *</label>
                        <input type="text" name="libelle" required value="<%= g.getLibelle() %>">
                    </div>
                    <div class="form-group full">
                        <label>Niveau *</label>
                        <select name="surgrade_id" required>
                            <option value="3" <%= g.getSurgrade() != null && g.getSurgrade().getId() == 3 ? "selected" : "" %>>Sapeur</option>
                            <option value="2" <%= g.getSurgrade() != null && g.getSurgrade().getId() == 2 ? "selected" : "" %>>Sous-officier</option>
                            <option value="1" <%= g.getSurgrade() != null && g.getSurgrade().getId() == 1 ? "selected" : "" %>>Officier</option>
                        </select>
                    </div>
                    <div class="form-group full">
                        <label>Description</label>
                        <textarea name="description" rows="3" style="width:100%;padding:10px;border:1px solid var(--border);border-radius:var(--radius-sm);font-family:inherit;font-size:14px;resize:vertical;"><%= g.getDescription() != null ? g.getDescription() : "" %></textarea>
                    </div>
                </div>
                <div class="form-actions">
                    <a href="${pageContext.request.contextPath}/ServletGrade/lister" class="btn btn-secondary">Annuler</a>
                    <button type="submit" class="btn btn-primary"><i class="las la-save"></i> Enregistrer</button>
                </div>
            </form>
        </div>
    </div>
</main>
</body></html>
