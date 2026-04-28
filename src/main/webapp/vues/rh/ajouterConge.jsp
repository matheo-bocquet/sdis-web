<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="model.Pompier,java.util.ArrayList"%>
<jsp:include page="/vues/commun.jsp" />
<% ArrayList<Pompier> lesPompiers = (ArrayList<Pompier>) request.getAttribute("lesPompiers"); %>
<main>
    <div class="page-header">
        <div class="page-header-inner">
            <div class="page-title-group"><h1><i class="las la-calendar-minus"></i> Nouvelle demande de congé</h1></div>
            <a href="${pageContext.request.contextPath}/ServletConge/lister" class="btn btn-secondary"><i class="las la-arrow-left"></i> Retour</a>
        </div>
    </div>
    <div class="page-content">
        <div class="form-card" style="max-width:700px;">
            <form method="post" action="${pageContext.request.contextPath}/ServletConge/ajouter">
                <div class="form-grid">
                    <div class="form-group full">
                        <label><i class="las la-user"></i> Pompier *</label>
                        <select name="pompier_id" required>
                            <option value="">-- Sélectionner --</option>
                            <% if (lesPompiers != null) for (Pompier p : lesPompiers) { %>
                            <option value="<%= p.getId() %>"><%= p.getNom() %> <%= p.getPrenom() %> — <%= p.getUnGrade() != null ? p.getUnGrade().getLibelle() : "" %></option>
                            <% } %>
                        </select>
                    </div>
                    <div class="form-group">
                        <label><i class="las la-tag"></i> Type de congé *</label>
                        <select name="type_conge" required>
                            <option value="">-- Sélectionner --</option>
                            <option>Congé annuel</option>
                            <option>Maladie</option>
                            <option>Formation</option>
                            <option>Repos compensateur</option>
                            <option>Congé maternité/paternité</option>
                            <option>Absence autorisée</option>
                            <option>Autre</option>
                        </select>
                    </div>
                    <div class="form-group">
                        <label><i class="las la-calendar-check"></i> Date de début *</label>
                        <input type="date" name="date_debut" required>
                    </div>
                    <div class="form-group">
                        <label><i class="las la-calendar-times"></i> Date de fin *</label>
                        <input type="date" name="date_fin" required>
                    </div>
                    <div class="form-group full">
                        <label><i class="las la-comment"></i> Motif <small>(optionnel)</small></label>
                        <textarea name="motif" rows="3" placeholder="Précisez le motif si nécessaire..." style="width:100%;padding:10px;border:1px solid var(--border);border-radius:var(--radius-sm);font-family:inherit;font-size:14px;resize:vertical;"></textarea>
                    </div>
                </div>
                <div class="form-actions">
                    <a href="${pageContext.request.contextPath}/ServletConge/lister" class="btn btn-secondary">Annuler</a>
                    <button type="submit" class="btn btn-primary"><i class="las la-save"></i> Enregistrer</button>
                </div>
            </form>
        </div>
    </div>
</main>
</body></html>
