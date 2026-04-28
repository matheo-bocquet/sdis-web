<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="model.Caserne"%>
<jsp:include page="/vues/commun.jsp" />
<% Caserne c = (Caserne) request.getAttribute("cCaserne"); %>
<main>
    <div class="page-header">
        <div class="page-header-inner">
            <div class="page-title-group"><h1><i class="las la-edit"></i> Modifier la caserne</h1></div>
            <a href="${pageContext.request.contextPath}/ServletCaserne/consulter?idCaserne=<%= c.getId() %>" class="btn btn-secondary"><i class="las la-arrow-left"></i> Retour</a>
        </div>
    </div>
    <div class="page-content">
        <div class="form-card" style="max-width:600px;">
            <form method="POST" action="${pageContext.request.contextPath}/ServletCaserne/modifier">
                <input type="hidden" name="idCaserne" value="<%= c.getId() %>">
                <div class="form-grid">
                    <div class="form-group full">
                        <label><i class="las la-building"></i> Nom *</label>
                        <input type="text" name="nom" required value="<%= c.getNom() %>">
                    </div>
                    <div class="form-group full">
                        <label><i class="las la-road"></i> Rue</label>
                        <input type="text" name="rue" value="<%= c.getRue() != null ? c.getRue() : "" %>">
                    </div>
                    <div class="form-group">
                        <label><i class="las la-map-pin"></i> Code postal</label>
                        <input type="text" name="copos" value="<%= c.getCopos() != null ? c.getCopos() : "" %>">
                    </div>
                    <div class="form-group">
                        <label><i class="las la-city"></i> Ville</label>
                        <input type="text" name="ville" value="<%= c.getVille() != null ? c.getVille() : "" %>">
                    </div>
                </div>
                <div class="form-actions">
                    <a href="${pageContext.request.contextPath}/ServletCaserne/consulter?idCaserne=<%= c.getId() %>" class="btn btn-secondary">Annuler</a>
                    <button type="submit" class="btn btn-primary"><i class="las la-save"></i> Enregistrer</button>
                </div>
            </form>
        </div>
    </div>
</main>
</body></html>
