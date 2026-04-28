<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="model.Intervention,model.Situation,java.util.ArrayList"%>
<jsp:include page="/vues/commun.jsp" />
<%
    Intervention i = (Intervention) request.getAttribute("iIntervention");
    ArrayList<Situation> lesSituations = (ArrayList<Situation>) request.getAttribute("lesSituations");
%>
<main>
    <div class="page-header">
        <div class="page-header-inner">
            <div class="page-title-group">
                <h1><i class="las la-edit"></i> Modifier l'intervention</h1>
                <% if (i != null) { %><p><%= i.getLieu() %></p><% } %>
            </div>
            <a href="${pageContext.request.contextPath}/ServletIntervention/lister" class="btn btn-secondary"><i class="las la-arrow-left"></i> Retour</a>
        </div>
    </div>
    <div class="page-content">
        <div class="form-card" style="max-width:700px;">
            <form method="POST" action="${pageContext.request.contextPath}/ServletIntervention/modifier">
                <input type="hidden" name="idIntervention" value="<%= i.getId() %>">
                <div class="form-grid">
                    <div class="form-group full">
                        <label><i class="las la-map-marker"></i> Lieu *</label>
                        <input type="text" name="lieu" required value="<%= i.getLieu() %>">
                    </div>
                    <div class="form-group">
                        <label><i class="las la-calendar"></i> Date *</label>
                        <input type="date" name="date" required value="<%= i.getDate() %>">
                    </div>
                    <div class="form-group">
                        <label><i class="las la-fire"></i> Situation</label>
                        <select name="situation_id">
                            <option value="">-- Aucune --</option>
                            <% if (lesSituations != null) for (Situation sit : lesSituations) { %>
                            <option value="<%= sit.getId() %>"><%= sit.getLibelle() %></option>
                            <% } %>
                        </select>
                    </div>
                    <div class="form-group">
                        <label><i class="las la-clock"></i> Heure d'appel</label>
                        <input type="time" name="heureAppel" value="<%= i.getHeureAppel() != null ? i.getHeureAppel() : "" %>">
                    </div>
                    <div class="form-group">
                        <label><i class="las la-clock"></i> Heure d'arrivée</label>
                        <input type="time" name="heureArrivee" value="<%= i.getHeureArrivee() != null ? i.getHeureArrivee() : "" %>">
                    </div>
                    <div class="form-group">
                        <label><i class="las la-hourglass"></i> Durée</label>
                        <input type="text" name="duree" placeholder="ex: 01:30:00" value="<%= i.getDuree() != null ? i.getDuree() : "" %>">
                    </div>
                </div>
                <div class="form-actions">
                    <a href="${pageContext.request.contextPath}/ServletIntervention/lister" class="btn btn-secondary">Annuler</a>
                    <button type="submit" class="btn btn-primary"><i class="las la-save"></i> Enregistrer</button>
                </div>
            </form>
        </div>
    </div>
</main>
</body></html>
