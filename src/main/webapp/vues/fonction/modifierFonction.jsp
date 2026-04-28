<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="model.Fonction"%>
<jsp:include page="/vues/commun.jsp" />
<%
    Fonction f = (Fonction) request.getAttribute("fFonction");
%>
<main>
    <div class="page-header">
        <div class="page-header-inner">
            <div class="page-title-group">
                <h1><i class="las la-edit"></i> Modifier la fonction</h1>
                <% if (f != null) { %><p><%= f.getLibelle() %></p><% } %>
            </div>
            <a href="${pageContext.request.contextPath}/ServletFonction/lister" class="btn btn-secondary"><i class="las la-arrow-left"></i> Retour</a>
        </div>
    </div>
    <div class="page-content">
        <% if (f != null) { %>
        <div class="form-card">
            <form method="POST" action="${pageContext.request.contextPath}/ServletFonction/modifier">
                <input type="hidden" name="idFonction" value="<%= f.getId() %>">
                <div class="form-grid">
                    <div class="form-group full">
                        <label>Libellé</label>
                        <input type="text" name="libelle" value="<%= f.getLibelle() != null ? f.getLibelle() : "" %>" required>
                    </div>
                    <div class="form-group full">
                        <label>Description</label>
                        <textarea name="description" rows="4"><%= f.getDescription() != null ? f.getDescription() : "" %></textarea>
                    </div>
                </div>
                <div class="form-actions">
                    <a href="${pageContext.request.contextPath}/ServletFonction/lister" class="btn btn-secondary">Annuler</a>
                    <button type="submit" class="btn btn-primary"><i class="las la-save"></i> Enregistrer</button>
                </div>
            </form>
        </div>
        <% } %>
    </div>
</main>
</body></html>
