<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="model.TypeVehicule"%>
<jsp:include page="/vues/commun.jsp" />
<%
    TypeVehicule t = (TypeVehicule) request.getAttribute("tTypeVehicule");
%>
<main>
    <div class="page-header">
        <div class="page-header-inner">
            <div class="page-title-group">
                <h1><i class="las la-edit"></i> Modifier le type de véhicule</h1>
                <% if (t != null) { %><p><%= t.getNom() %></p><% } %>
            </div>
            <a href="${pageContext.request.contextPath}/ServletTypeVehicule/lister" class="btn btn-secondary"><i class="las la-arrow-left"></i> Retour</a>
        </div>
    </div>
    <div class="page-content">
        <% if (t != null) { %>
        <div class="form-card">
            <form method="POST" action="${pageContext.request.contextPath}/ServletTypeVehicule/modifier">
                <input type="hidden" name="idTypeVehicule" value="<%= t.getId() %>">
                <div class="form-grid">
                    <div class="form-group full">
                        <label>Nom</label>
                        <input type="text" name="nom" value="<%= t.getNom() != null ? t.getNom() : "" %>" required>
                    </div>
                    <div class="form-group full">
                        <label>Caractéristique</label>
                        <textarea name="caracteristique" rows="3"><%= t.getCaracteristique() != null ? t.getCaracteristique() : "" %></textarea>
                    </div>
                </div>
                <div class="form-actions">
                    <a href="${pageContext.request.contextPath}/ServletTypeVehicule/lister" class="btn btn-secondary">Annuler</a>
                    <button type="submit" class="btn btn-primary"><i class="las la-save"></i> Enregistrer</button>
                </div>
            </form>
        </div>
        <% } %>
    </div>
</main>
</body></html>
