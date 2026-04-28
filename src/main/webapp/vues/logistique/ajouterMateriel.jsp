<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="model.Caserne,java.util.ArrayList"%>
<jsp:include page="/vues/commun.jsp" />
<% ArrayList<Caserne> lesCasernes = (ArrayList<Caserne>) request.getAttribute("lesCasernes"); %>
<main>
    <div class="page-header">
        <div class="page-header-inner">
            <div class="page-title-group"><h1><i class="las la-boxes"></i> Ajouter du matériel</h1></div>
            <a href="${pageContext.request.contextPath}/ServletMateriel/lister" class="btn btn-secondary"><i class="las la-arrow-left"></i> Retour</a>
        </div>
    </div>
    <div class="page-content">
        <div class="form-card" style="max-width:700px;">
            <form method="post" action="${pageContext.request.contextPath}/ServletMateriel/ajouter">
                <div class="form-grid">
                    <div class="form-group full">
                        <label><i class="las la-tag"></i> Libellé *</label>
                        <input type="text" name="libelle" required placeholder="ex: Extincteur CO2, ARI, Casque F1...">
                    </div>
                    <div class="form-group">
                        <label><i class="las la-layer-group"></i> Catégorie</label>
                        <select name="categorie">
                            <option value="">-- Sélectionner --</option>
                            <option>EPI</option>
                            <option>Extincteur</option>
                            <option>Appareil respiratoire</option>
                            <option>Matériel médical</option>
                            <option>Outillage</option>
                            <option>Équipement hydraulique</option>
                            <option>Signalisation</option>
                            <option>Autre</option>
                        </select>
                    </div>
                    <div class="form-group">
                        <label><i class="las la-building"></i> Caserne <small>(optionnel)</small></label>
                        <select name="caserne_id">
                            <option value="">-- Aucune --</option>
                            <% if (lesCasernes != null) for (Caserne c : lesCasernes) { %>
                            <option value="<%= c.getId() %>"><%= c.getNom() %></option>
                            <% } %>
                        </select>
                    </div>
                    <div class="form-group">
                        <label><i class="las la-sort-numeric-up"></i> Quantité *</label>
                        <input type="number" name="quantite" required min="0" value="1">
                    </div>
                    <div class="form-group">
                        <label><i class="las la-sort-numeric-down"></i> Quantité minimum</label>
                        <input type="number" name="quantite_min" min="0" value="0">
                    </div>
                    <div class="form-group">
                        <label><i class="las la-calendar-check"></i> Date de vérification</label>
                        <input type="date" name="date_verification">
                    </div>
                    <div class="form-group">
                        <label><i class="las la-calendar-times"></i> Date de péremption</label>
                        <input type="date" name="date_peremption">
                    </div>
                </div>
                <div class="form-actions">
                    <a href="${pageContext.request.contextPath}/ServletMateriel/lister" class="btn btn-secondary">Annuler</a>
                    <button type="submit" class="btn btn-primary"><i class="las la-save"></i> Enregistrer</button>
                </div>
            </form>
        </div>
    </div>
</main>
</body></html>
