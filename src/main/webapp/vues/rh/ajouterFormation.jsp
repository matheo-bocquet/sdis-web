<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="model.Pompier,java.util.ArrayList"%>
<jsp:include page="/vues/commun.jsp" />
<% ArrayList<Pompier> lesPompiers = (ArrayList<Pompier>) request.getAttribute("lesPompiers"); %>
<main>
    <div class="page-header">
        <div class="page-header-inner">
            <div class="page-title-group"><h1><i class="las la-graduation-cap"></i> Ajouter une formation</h1></div>
            <a href="${pageContext.request.contextPath}/ServletFormation/lister" class="btn btn-secondary"><i class="las la-arrow-left"></i> Retour</a>
        </div>
    </div>
    <div class="page-content">
        <div class="form-card" style="max-width:700px;">
            <form method="post" action="${pageContext.request.contextPath}/ServletFormation/ajouter">
                <div class="form-grid">
                    <div class="form-group full">
                        <label><i class="las la-user"></i> Pompier</label>
                        <select name="pompier_id" required>
                            <option value="">-- Sélectionner --</option>
                            <% if (lesPompiers != null) for (Pompier p : lesPompiers) { %>
                            <option value="<%= p.getId() %>"><%= p.getNom() %> <%= p.getPrenom() %> — <%= p.getUnGrade() != null ? p.getUnGrade().getLibelle() : "" %></option>
                            <% } %>
                        </select>
                    </div>
                    <div class="form-group full">
                        <label><i class="las la-book"></i> Libellé de la formation *</label>
                        <input type="text" name="libelle" required placeholder="ex: PSE1, SAP, Permis PL...">
                    </div>
                    <div class="form-group">
                        <label><i class="las la-calendar-check"></i> Date d'obtention *</label>
                        <input type="date" name="date_obtention" required>
                    </div>
                    <div class="form-group">
                        <label><i class="las la-calendar-times"></i> Date d'expiration <small>(laisser vide si permanent)</small></label>
                        <input type="date" name="date_expiration">
                    </div>
                    <div class="form-group full">
                        <label><i class="las la-building"></i> Organisme</label>
                        <input type="text" name="organisme" placeholder="ex: SDIS 14, Croix-Rouge...">
                    </div>
                </div>
                <div class="form-actions">
                    <a href="${pageContext.request.contextPath}/ServletFormation/lister" class="btn btn-secondary">Annuler</a>
                    <button type="submit" class="btn btn-primary"><i class="las la-save"></i> Enregistrer</button>
                </div>
            </form>
        </div>
    </div>
</main>
</body></html>
