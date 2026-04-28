<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="model.Vehicule,java.util.ArrayList"%>
<jsp:include page="/vues/commun.jsp" />
<% ArrayList<Vehicule> lesVehicules = (ArrayList<Vehicule>) request.getAttribute("lesVehicules"); %>
<main>
    <div class="page-header">
        <div class="page-header-inner">
            <div class="page-title-group"><h1><i class="las la-tools"></i> Enregistrer une maintenance</h1></div>
            <a href="${pageContext.request.contextPath}/ServletMaintenance/lister" class="btn btn-secondary"><i class="las la-arrow-left"></i> Retour</a>
        </div>
    </div>
    <div class="page-content">
        <div class="form-card" style="max-width:700px;">
            <form method="post" action="${pageContext.request.contextPath}/ServletMaintenance/ajouter">
                <div class="form-grid">
                    <div class="form-group full">
                        <label><i class="las la-truck"></i> Véhicule *</label>
                        <select name="vehicule_id" required>
                            <option value="">-- Sélectionner --</option>
                            <% if (lesVehicules != null) for (Vehicule v : lesVehicules) { %>
                            <option value="<%= v.getId() %>"><%= v.getImmat() %> — <%= v.getTypeVehicule() != null ? v.getTypeVehicule().getNom() : "" %></option>
                            <% } %>
                        </select>
                    </div>
                    <div class="form-group">
                        <label><i class="las la-tag"></i> Type de maintenance *</label>
                        <select name="type_maintenance" required>
                            <option value="">-- Sélectionner --</option>
                            <option>Révision</option>
                            <option>Contrôle technique</option>
                            <option>Réparation</option>
                            <option>Vidange</option>
                            <option>Changement pneus</option>
                            <option>Vérification équipements</option>
                            <option>Autre</option>
                        </select>
                    </div>
                    <div class="form-group">
                        <label><i class="las la-calendar-check"></i> Date de maintenance *</label>
                        <input type="date" name="date_maintenance" required>
                    </div>
                    <div class="form-group">
                        <label><i class="las la-tachometer-alt"></i> Kilométrage</label>
                        <input type="number" name="kilometrage" placeholder="ex: 45000" min="0">
                    </div>
                    <div class="form-group">
                        <label><i class="las la-euro-sign"></i> Coût (€)</label>
                        <input type="number" name="cout" step="0.01" placeholder="ex: 350.00" min="0">
                    </div>
                    <div class="form-group full">
                        <label><i class="las la-building"></i> Garage / Prestataire</label>
                        <input type="text" name="garage" placeholder="ex: Garage Dupont, SDIS atelier...">
                    </div>
                    <div class="form-group full">
                        <label><i class="las la-comment-alt"></i> Description</label>
                        <textarea name="description" rows="3" placeholder="Travaux effectués, pièces remplacées..." style="width:100%;padding:10px;border:1px solid var(--border);border-radius:var(--radius-sm);font-family:inherit;font-size:14px;resize:vertical;"></textarea>
                    </div>
                    <div class="form-group full">
                        <label><i class="las la-calendar-plus"></i> Prochain entretien <small>(laisser vide si non planifié)</small></label>
                        <input type="date" name="prochain_entretien">
                    </div>
                </div>
                <div class="form-actions">
                    <a href="${pageContext.request.contextPath}/ServletMaintenance/lister" class="btn btn-secondary">Annuler</a>
                    <button type="submit" class="btn btn-primary"><i class="las la-save"></i> Enregistrer</button>
                </div>
            </form>
        </div>
    </div>
</main>
</body></html>
