<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="model.TypeVehicule,java.util.ArrayList"%>
<jsp:include page="/vues/commun.jsp" />
<% ArrayList<TypeVehicule> lesTypeVehicules = (ArrayList<TypeVehicule>) request.getAttribute("vLesTypeVehicules"); %>
<main>
    <div class="page-header">
        <div class="page-header-inner">
            <div class="page-title-group"><h1><i class="las la-truck"></i> Ajouter un véhicule</h1></div>
            <a href="${pageContext.request.contextPath}/ServletVehicule/lister" class="btn btn-secondary"><i class="las la-arrow-left"></i> Retour</a>
        </div>
    </div>
    <div class="page-content">
        <div class="form-card" style="max-width:600px;">
            <form method="post" action="ajouter">
                <div class="form-grid">
                    <div class="form-group full">
                        <label><i class="las la-id-card"></i> Immatriculation *</label>
                        <input type="text" name="immat" required placeholder="ex: AA-123-BB" maxlength="10">
                    </div>
                    <div class="form-group full">
                        <label><i class="las la-tags"></i> Type de véhicule *</label>
                        <select name="idVehicule" required>
                            <option value="">-- Sélectionner --</option>
                            <% if (lesTypeVehicules != null) for (TypeVehicule t : lesTypeVehicules) { %>
                            <option value="<%= t.getId() %>"><%= t.getNom() %></option>
                            <% } %>
                        </select>
                    </div>
                    <div class="form-group">
                        <label><i class="las la-calendar-check"></i> Date d'origine *</label>
                        <input type="date" name="dateOrigine" required>
                    </div>
                    <div class="form-group">
                        <label><i class="las la-calendar-alt"></i> Date de révision</label>
                        <input type="date" name="dateRevision">
                    </div>
                </div>
                <div class="form-actions">
                    <a href="${pageContext.request.contextPath}/ServletVehicule/lister" class="btn btn-secondary">Annuler</a>
                    <button type="submit" class="btn btn-primary"><i class="las la-save"></i> Enregistrer</button>
                </div>
            </form>
        </div>
    </div>
</main>
</body></html>
