<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="model.Pompier,java.util.ArrayList"%>
<jsp:include page="/vues/commun.jsp" />
<% ArrayList<Pompier> lesPompiers = (ArrayList<Pompier>) request.getAttribute("lesPompiers"); %>
<main>
    <div class="page-header">
        <div class="page-header-inner">
            <div class="page-title-group"><h1><i class="las la-calendar-alt"></i> Planifier une garde</h1></div>
            <a href="${pageContext.request.contextPath}/ServletPlanning/lister" class="btn btn-secondary"><i class="las la-arrow-left"></i> Retour</a>
        </div>
    </div>
    <div class="page-content">
        <div class="form-card" style="max-width:700px;">
            <form method="post" action="${pageContext.request.contextPath}/ServletPlanning/ajouter">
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
                    <div class="form-group full">
                        <label><i class="las la-tag"></i> Type de garde *</label>
                        <select name="type_garde" required>
                            <option value="">-- Sélectionner --</option>
                            <option>Garde de jour</option>
                            <option>Garde de nuit</option>
                            <option>Garde 24h</option>
                            <option>Astreinte</option>
                            <option>Formation</option>
                            <option>Manœuvre</option>
                        </select>
                    </div>
                    <div class="form-group">
                        <label><i class="las la-calendar-check"></i> Date/heure début *</label>
                        <input type="datetime-local" name="date_debut" required>
                    </div>
                    <div class="form-group">
                        <label><i class="las la-calendar-times"></i> Date/heure fin *</label>
                        <input type="datetime-local" name="date_fin" required>
                    </div>
                    <div class="form-group full">
                        <label><i class="las la-comment"></i> Note <small>(optionnel)</small></label>
                        <input type="text" name="note" placeholder="Note ou information complémentaire...">
                    </div>
                </div>
                <div class="form-actions">
                    <a href="${pageContext.request.contextPath}/ServletPlanning/lister" class="btn btn-secondary">Annuler</a>
                    <button type="submit" class="btn btn-primary"><i class="las la-save"></i> Enregistrer</button>
                </div>
            </form>
        </div>
    </div>
</main>
</body></html>
