<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="model.Vehicule,model.TypeVehicule,java.util.ArrayList"%>
<jsp:include page="/vues/commun.jsp" />
<%
    Vehicule v = (Vehicule) request.getAttribute("vVehicule");
    ArrayList<TypeVehicule> lesTypeVehicules = (ArrayList<TypeVehicule>) request.getAttribute("vLesTypeVehicules");
%>
<main>
    <div class="page-header">
        <div class="page-header-inner">
            <div class="page-title-group">
                <h1><i class="las la-edit"></i> Modifier le véhicule</h1>
                <p><%= v.getImmat() %></p>
            </div>
            <a href="${pageContext.request.contextPath}/ServletVehicule/consulter?idVehicule=<%= v.getId() %>" class="btn btn-secondary"><i class="las la-arrow-left"></i> Retour</a>
        </div>
    </div>
    <div class="page-content">
        <div class="form-card" style="max-width:600px;">
            <form method="POST" action="${pageContext.request.contextPath}/ServletVehicule/modifier">
                <input type="hidden" name="idVehicule" value="<%= v.getId() %>">
                <div class="form-grid">
                    <div class="form-group full">
                        <label><i class="las la-id-card"></i> Immatriculation *</label>
                        <input type="text" name="immat" required value="<%= v.getImmat() %>" maxlength="10">
                    </div>
                    <div class="form-group full">
                        <label><i class="las la-tags"></i> Type de véhicule *</label>
                        <select name="idVehiculeType" required>
                            <% if (lesTypeVehicules != null) for (TypeVehicule t : lesTypeVehicules) { %>
                            <option value="<%= t.getId() %>" <%= (v.getTypeVehicule() != null && v.getTypeVehicule().getId() == t.getId()) ? "selected" : "" %>><%= t.getNom() %></option>
                            <% } %>
                        </select>
                    </div>
                    <div class="form-group">
                        <label><i class="las la-calendar-check"></i> Date d'origine *</label>
                        <input type="date" name="dateOrigine" required value="<%= v.getDateOrigine() %>">
                    </div>
                    <div class="form-group">
                        <label><i class="las la-calendar-alt"></i> Date de révision</label>
                        <input type="date" name="dateRevision" value="<%= v.getDateRevision() != null ? v.getDateRevision() : "" %>">
                    </div>
                </div>
                <div class="form-actions">
                    <a href="${pageContext.request.contextPath}/ServletVehicule/consulter?idVehicule=<%= v.getId() %>" class="btn btn-secondary">Annuler</a>
                    <button type="submit" class="btn btn-primary"><i class="las la-save"></i> Enregistrer</button>
                </div>
            </form>
        </div>
    </div>
</main>
</body></html>
