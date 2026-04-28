<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="model.Materiel,model.Caserne,java.util.ArrayList"%>
<jsp:include page="/vues/commun.jsp" />
<%
    Materiel mat = (Materiel) request.getAttribute("leMateriel");
    ArrayList<Caserne> lesCasernes = (ArrayList<Caserne>) request.getAttribute("lesCasernes");
%>
<main>
    <div class="page-header">
        <div class="page-header-inner">
            <div class="page-title-group">
                <h1><i class="las la-edit"></i> Modifier le matériel</h1>
                <% if (mat != null) { %><p><%= mat.getLibelle() %></p><% } %>
            </div>
            <a href="${pageContext.request.contextPath}/ServletMateriel/lister" class="btn btn-secondary"><i class="las la-arrow-left"></i> Retour</a>
        </div>
    </div>
    <div class="page-content">
        <% if (mat != null) { %>
        <div class="form-card">
            <form method="POST" action="${pageContext.request.contextPath}/ServletMateriel/modifier">
                <input type="hidden" name="idMateriel" value="<%= mat.getId() %>">
                <div class="form-grid">
                    <div class="form-group full">
                        <label>Libellé</label>
                        <input type="text" name="libelle" value="<%= mat.getLibelle() != null ? mat.getLibelle() : "" %>" required>
                    </div>
                    <div class="form-group">
                        <label>Catégorie</label>
                        <input type="text" name="categorie" value="<%= mat.getCategorie() != null ? mat.getCategorie() : "" %>">
                    </div>
                    <div class="form-group">
                        <label>Caserne</label>
                        <select name="caserne_id">
                            <option value="">— Aucune —</option>
                            <% if (lesCasernes != null) { for (Caserne c : lesCasernes) { %>
                            <option value="<%= c.getId() %>" <%= mat.getUneCaserne() != null && mat.getUneCaserne().getId() == c.getId() ? "selected" : "" %>><%= c.getNom() %></option>
                            <% } } %>
                        </select>
                    </div>
                    <div class="form-group">
                        <label>Quantité</label>
                        <input type="number" name="quantite" value="<%= mat.getQuantite() %>" required min="0">
                    </div>
                    <div class="form-group">
                        <label>Quantité minimum</label>
                        <input type="number" name="quantite_min" value="<%= mat.getQuantiteMin() %>" required min="0">
                    </div>
                    <div class="form-group">
                        <label>Date de vérification</label>
                        <input type="date" name="date_verification" value="<%= mat.getDateVerification() != null ? mat.getDateVerification().toString() : "" %>">
                    </div>
                    <div class="form-group">
                        <label>Date de péremption</label>
                        <input type="date" name="date_peremption" value="<%= mat.getDatePeremption() != null ? mat.getDatePeremption().toString() : "" %>">
                    </div>
                </div>
                <div class="form-actions">
                    <a href="${pageContext.request.contextPath}/ServletMateriel/lister" class="btn btn-secondary">Annuler</a>
                    <button type="submit" class="btn btn-primary"><i class="las la-save"></i> Enregistrer</button>
                </div>
            </form>
        </div>
        <% } %>
    </div>
</main>
</body></html>
