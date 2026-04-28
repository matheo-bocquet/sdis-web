<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="model.Maintenance,model.Vehicule,java.util.ArrayList"%>
<jsp:include page="/vues/commun.jsp" />
<%
    Maintenance m = (Maintenance) request.getAttribute("laMaintenance");
    ArrayList<Vehicule> lesVehicules = (ArrayList<Vehicule>) request.getAttribute("lesVehicules");
%>
<main>
    <div class="page-header">
        <div class="page-header-inner">
            <div class="page-title-group">
                <h1><i class="las la-edit"></i> Modifier la maintenance</h1>
            </div>
            <a href="${pageContext.request.contextPath}/ServletMaintenance/lister" class="btn btn-secondary"><i class="las la-arrow-left"></i> Retour</a>
        </div>
    </div>
    <div class="page-content">
        <% if (m != null) { %>
        <div class="form-card">
            <form method="POST" action="${pageContext.request.contextPath}/ServletMaintenance/modifier">
                <input type="hidden" name="idMaintenance" value="<%= m.getId() %>">
                <div class="form-grid">
                    <div class="form-group full">
                        <label>Véhicule</label>
                        <select name="vehicule_id" required>
                            <% if (lesVehicules != null) { for (Vehicule v : lesVehicules) { %>
                            <option value="<%= v.getId() %>" <%= m.getUnVehicule() != null && m.getUnVehicule().getId() == v.getId() ? "selected" : "" %>><%= v.getImmat() %></option>
                            <% } } %>
                        </select>
                    </div>
                    <div class="form-group">
                        <label>Date de maintenance</label>
                        <input type="date" name="date_maintenance" value="<%= m.getDateMaintenance() != null ? m.getDateMaintenance().toString() : "" %>" required>
                    </div>
                    <div class="form-group">
                        <label>Type de maintenance</label>
                        <select name="type_maintenance" required>
                            <option value="Révision" <%= "Révision".equals(m.getTypeMaintenance()) ? "selected" : "" %>>Révision</option>
                            <option value="Réparation" <%= "Réparation".equals(m.getTypeMaintenance()) ? "selected" : "" %>>Réparation</option>
                            <option value="Contrôle technique" <%= "Contrôle technique".equals(m.getTypeMaintenance()) ? "selected" : "" %>>Contrôle technique</option>
                            <option value="Entretien courant" <%= "Entretien courant".equals(m.getTypeMaintenance()) ? "selected" : "" %>>Entretien courant</option>
                            <option value="Autre" <%= "Autre".equals(m.getTypeMaintenance()) ? "selected" : "" %>>Autre</option>
                        </select>
                    </div>
                    <div class="form-group">
                        <label>Kilométrage</label>
                        <input type="number" name="kilometrage" value="<%= m.getKilometrage() != null ? m.getKilometrage() : "" %>">
                    </div>
                    <div class="form-group">
                        <label>Coût (€)</label>
                        <input type="number" step="0.01" name="cout" value="<%= m.getCout() != null ? m.getCout() : "" %>">
                    </div>
                    <div class="form-group">
                        <label>Garage</label>
                        <input type="text" name="garage" value="<%= m.getGarage() != null ? m.getGarage() : "" %>">
                    </div>
                    <div class="form-group">
                        <label>Prochain entretien</label>
                        <input type="date" name="prochain_entretien" value="<%= m.getProchainEntretien() != null ? m.getProchainEntretien().toString() : "" %>">
                    </div>
                    <div class="form-group full">
                        <label>Description</label>
                        <textarea name="description" rows="3"><%= m.getDescription() != null ? m.getDescription() : "" %></textarea>
                    </div>
                </div>
                <div class="form-actions">
                    <a href="${pageContext.request.contextPath}/ServletMaintenance/lister" class="btn btn-secondary">Annuler</a>
                    <button type="submit" class="btn btn-primary"><i class="las la-save"></i> Enregistrer</button>
                </div>
            </form>
        </div>
        <% } %>
    </div>
</main>
</body></html>
