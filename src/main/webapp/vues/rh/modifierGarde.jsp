<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="model.Garde,model.Pompier,java.util.ArrayList"%>
<jsp:include page="/vues/commun.jsp" />
<%
    Garde gd = (Garde) request.getAttribute("laGarde");
    ArrayList<Pompier> lesPompiers = (ArrayList<Pompier>) request.getAttribute("lesPompiers");
    String dateDebutStr = gd != null && gd.getDateDebut() != null ? gd.getDateDebut().toString().substring(0,16) : "";
    String dateFinStr   = gd != null && gd.getDateFin()   != null ? gd.getDateFin().toString().substring(0,16) : "";
%>
<main>
    <div class="page-header">
        <div class="page-header-inner">
            <div class="page-title-group">
                <h1><i class="las la-edit"></i> Modifier la garde</h1>
            </div>
            <a href="${pageContext.request.contextPath}/ServletPlanning/lister" class="btn btn-secondary"><i class="las la-arrow-left"></i> Retour</a>
        </div>
    </div>
    <div class="page-content">
        <% if (gd != null) { %>
        <div class="form-card">
            <form method="POST" action="${pageContext.request.contextPath}/ServletPlanning/modifier">
                <input type="hidden" name="idGarde" value="<%= gd.getId() %>">
                <div class="form-grid">
                    <div class="form-group full">
                        <label>Pompier</label>
                        <select name="pompier_id" required>
                            <% if (lesPompiers != null) { for (Pompier p : lesPompiers) { %>
                            <option value="<%= p.getId() %>" <%= gd.getUnPompier() != null && gd.getUnPompier().getId() == p.getId() ? "selected" : "" %>><%= p.getNom() %> <%= p.getPrenom() %></option>
                            <% } } %>
                        </select>
                    </div>
                    <div class="form-group">
                        <label>Type de garde</label>
                        <select name="type_garde" required>
                            <option value="Garde normale" <%= "Garde normale".equals(gd.getTypeGarde()) ? "selected" : "" %>>Garde normale</option>
                            <option value="Garde de nuit" <%= "Garde de nuit".equals(gd.getTypeGarde()) ? "selected" : "" %>>Garde de nuit</option>
                            <option value="Astreinte" <%= "Astreinte".equals(gd.getTypeGarde()) ? "selected" : "" %>>Astreinte</option>
                            <option value="Renfort" <%= "Renfort".equals(gd.getTypeGarde()) ? "selected" : "" %>>Renfort</option>
                        </select>
                    </div>
                    <div class="form-group">
                        <label>Début</label>
                        <input type="datetime-local" name="date_debut" value="<%= dateDebutStr %>" required>
                    </div>
                    <div class="form-group">
                        <label>Fin</label>
                        <input type="datetime-local" name="date_fin" value="<%= dateFinStr %>" required>
                    </div>
                    <div class="form-group full">
                        <label>Note</label>
                        <textarea name="note" rows="3"><%= gd.getNote() != null ? gd.getNote() : "" %></textarea>
                    </div>
                </div>
                <div class="form-actions">
                    <a href="${pageContext.request.contextPath}/ServletPlanning/lister" class="btn btn-secondary">Annuler</a>
                    <button type="submit" class="btn btn-primary"><i class="las la-save"></i> Enregistrer</button>
                </div>
            </form>
        </div>
        <% } %>
    </div>
</main>
</body></html>
