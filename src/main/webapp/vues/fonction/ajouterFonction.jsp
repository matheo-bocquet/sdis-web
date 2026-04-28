<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.ArrayList"%>
<%@page import="form.FormFonction"%>
<jsp:include page="/vues/commun.jsp" />
<main>
    <div class="page-header">
        <div class="page-header-inner">
            <div class="page-title-group"><h1><i class="las la-tasks"></i> Ajouter une fonction</h1></div>
            <a href="${pageContext.request.contextPath}/ServletFonction/lister" class="btn btn-secondary"><i class="las la-arrow-left"></i> Retour</a>
        </div>
    </div>
    <div class="page-content">
        <div class="form-card" style="max-width:600px;">
            <%
                FormFonction form = (FormFonction)request.getAttribute("form");
                String errorMessage = "";
                if (form != null && !form.getErreurs().isEmpty()) {
                    errorMessage = form.getErreurs().get("libelle");
                }
            %>
            <% if (errorMessage != null && !errorMessage.isEmpty()) { %>
            <div class="alert alert-danger"><i class="las la-exclamation-circle"></i> <%= errorMessage %></div>
            <% } %>
            <form method="POST" action="${pageContext.request.contextPath}/ServletFonction/ajouter">
                <div class="form-grid">
                    <div class="form-group full">
                        <label><i class="las la-tag"></i> Libellé *</label>
                        <input type="text" name="libelle" required placeholder="ex: Secouriste, Conducteur, Plongeur...">
                    </div>
                    <div class="form-group full">
                        <label><i class="las la-comment-alt"></i> Description</label>
                        <textarea name="description" rows="3" placeholder="Responsabilités et compétences..." style="width:100%;padding:10px;border:1px solid var(--border);border-radius:var(--radius-sm);font-family:inherit;font-size:14px;resize:vertical;"></textarea>
                    </div>
                </div>
                <div class="form-actions">
                    <a href="${pageContext.request.contextPath}/ServletFonction/lister" class="btn btn-secondary">Annuler</a>
                    <button type="submit" class="btn btn-primary"><i class="las la-save"></i> Enregistrer</button>
                </div>
            </form>
        </div>
    </div>
</main>
</body></html>
