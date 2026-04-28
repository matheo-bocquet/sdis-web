<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="model.Formation,model.Pompier,java.util.ArrayList"%>
<jsp:include page="/vues/commun.jsp" />
<%
    Formation f = (Formation) request.getAttribute("laFormation");
    ArrayList<Pompier> lesPompiers = (ArrayList<Pompier>) request.getAttribute("lesPompiers");
%>
<main>
    <div class="page-header">
        <div class="page-header-inner">
            <div class="page-title-group">
                <h1><i class="las la-edit"></i> Modifier la formation</h1>
                <% if (f != null) { %><p><%= f.getLibelle() %></p><% } %>
            </div>
            <a href="${pageContext.request.contextPath}/ServletFormation/lister" class="btn btn-secondary"><i class="las la-arrow-left"></i> Retour</a>
        </div>
    </div>
    <div class="page-content">
        <% if (f != null) { %>
        <div class="form-card">
            <form method="POST" action="${pageContext.request.contextPath}/ServletFormation/modifier">
                <input type="hidden" name="idFormation" value="<%= f.getId() %>">
                <div class="form-grid">
                    <div class="form-group full">
                        <label>Pompier</label>
                        <select name="pompier_id" required>
                            <% if (lesPompiers != null) { for (Pompier p : lesPompiers) { %>
                            <option value="<%= p.getId() %>" <%= f.getUnPompier() != null && f.getUnPompier().getId() == p.getId() ? "selected" : "" %>><%= p.getNom() %> <%= p.getPrenom() %></option>
                            <% } } %>
                        </select>
                    </div>
                    <div class="form-group full">
                        <label>Formation / Habilitation</label>
                        <input type="text" name="libelle" value="<%= f.getLibelle() != null ? f.getLibelle() : "" %>" required>
                    </div>
                    <div class="form-group">
                        <label>Date d'obtention</label>
                        <input type="date" name="date_obtention" value="<%= f.getDateObtention() != null ? f.getDateObtention().toString() : "" %>" required>
                    </div>
                    <div class="form-group">
                        <label>Date d'expiration</label>
                        <input type="date" name="date_expiration" value="<%= f.getDateExpiration() != null ? f.getDateExpiration().toString() : "" %>">
                    </div>
                    <div class="form-group full">
                        <label>Organisme</label>
                        <input type="text" name="organisme" value="<%= f.getOrganisme() != null ? f.getOrganisme() : "" %>">
                    </div>
                </div>
                <div class="form-actions">
                    <a href="${pageContext.request.contextPath}/ServletFormation/lister" class="btn btn-secondary">Annuler</a>
                    <button type="submit" class="btn btn-primary"><i class="las la-save"></i> Enregistrer</button>
                </div>
            </form>
        </div>
        <% } %>
    </div>
</main>
</body></html>
