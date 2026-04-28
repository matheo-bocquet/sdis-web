<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="model.Conge,model.Pompier,java.util.ArrayList"%>
<jsp:include page="/vues/commun.jsp" />
<%
    Conge cg = (Conge) request.getAttribute("leConge");
    ArrayList<Pompier> lesPompiers = (ArrayList<Pompier>) request.getAttribute("lesPompiers");
%>
<main>
    <div class="page-header">
        <div class="page-header-inner">
            <div class="page-title-group">
                <h1><i class="las la-edit"></i> Modifier le congé</h1>
            </div>
            <a href="${pageContext.request.contextPath}/ServletConge/lister" class="btn btn-secondary"><i class="las la-arrow-left"></i> Retour</a>
        </div>
    </div>
    <div class="page-content">
        <% if (cg != null) { %>
        <div class="form-card">
            <form method="POST" action="${pageContext.request.contextPath}/ServletConge/modifier">
                <input type="hidden" name="idConge" value="<%= cg.getId() %>">
                <div class="form-grid">
                    <div class="form-group full">
                        <label>Pompier</label>
                        <select name="pompier_id" required>
                            <% if (lesPompiers != null) { for (Pompier p : lesPompiers) { %>
                            <option value="<%= p.getId() %>" <%= cg.getUnPompier() != null && cg.getUnPompier().getId() == p.getId() ? "selected" : "" %>><%= p.getNom() %> <%= p.getPrenom() %></option>
                            <% } } %>
                        </select>
                    </div>
                    <div class="form-group">
                        <label>Type de congé</label>
                        <select name="type_conge" required>
                            <option value="Congé annuel" <%= "Congé annuel".equals(cg.getTypeConge()) ? "selected" : "" %>>Congé annuel</option>
                            <option value="Congé maladie" <%= "Congé maladie".equals(cg.getTypeConge()) ? "selected" : "" %>>Congé maladie</option>
                            <option value="Congé maternité" <%= "Congé maternité".equals(cg.getTypeConge()) ? "selected" : "" %>>Congé maternité</option>
                            <option value="Congé paternité" <%= "Congé paternité".equals(cg.getTypeConge()) ? "selected" : "" %>>Congé paternité</option>
                            <option value="Formation" <%= "Formation".equals(cg.getTypeConge()) ? "selected" : "" %>>Formation</option>
                            <option value="Autre" <%= "Autre".equals(cg.getTypeConge()) ? "selected" : "" %>>Autre</option>
                        </select>
                    </div>
                    <div class="form-group">
                        <label>Statut</label>
                        <select name="statut" required>
                            <option value="En attente" <%= "En attente".equals(cg.getStatut()) ? "selected" : "" %>>En attente</option>
                            <option value="Approuvé" <%= "Approuvé".equals(cg.getStatut()) ? "selected" : "" %>>Approuvé</option>
                            <option value="Refusé" <%= "Refusé".equals(cg.getStatut()) ? "selected" : "" %>>Refusé</option>
                        </select>
                    </div>
                    <div class="form-group">
                        <label>Date de début</label>
                        <input type="date" name="date_debut" value="<%= cg.getDateDebut() != null ? cg.getDateDebut().toString() : "" %>" required>
                    </div>
                    <div class="form-group">
                        <label>Date de fin</label>
                        <input type="date" name="date_fin" value="<%= cg.getDateFin() != null ? cg.getDateFin().toString() : "" %>" required>
                    </div>
                    <div class="form-group full">
                        <label>Motif</label>
                        <textarea name="motif" rows="3"><%= cg.getMotif() != null ? cg.getMotif() : "" %></textarea>
                    </div>
                </div>
                <div class="form-actions">
                    <a href="${pageContext.request.contextPath}/ServletConge/lister" class="btn btn-secondary">Annuler</a>
                    <button type="submit" class="btn btn-primary"><i class="las la-save"></i> Enregistrer</button>
                </div>
            </form>
        </div>
        <% } %>
    </div>
</main>
</body></html>
