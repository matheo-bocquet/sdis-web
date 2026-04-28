<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="model.Situation,java.util.ArrayList"%>
<jsp:include page="/vues/commun.jsp" />
<% ArrayList<Situation> lesSituations = (ArrayList<Situation>) request.getAttribute("lesSituations"); %>
<main>
    <div class="page-header">
        <div class="page-header-inner">
            <div class="page-title-group"><h1><i class="las la-ambulance"></i> Ajouter une intervention</h1></div>
            <a href="${pageContext.request.contextPath}/ServletIntervention/lister" class="btn btn-secondary"><i class="las la-arrow-left"></i> Retour</a>
        </div>
    </div>
    <div class="page-content">
        <div class="form-card" style="max-width:700px;">
            <form method="post" action="${pageContext.request.contextPath}/ServletIntervention/ajouter">
                <div class="form-grid">
                    <div class="form-group full">
                        <label><i class="las la-map-pin"></i> Lieu *</label>
                        <input type="text" name="lieu" required placeholder="ex: 12 rue de la Paix, Caen">
                    </div>
                    <div class="form-group">
                        <label><i class="las la-calendar"></i> Date *</label>
                        <input type="date" name="date" required>
                    </div>
                    <div class="form-group">
                        <label><i class="las la-fire"></i> Situation</label>
                        <select name="situation_id">
                            <option value="">-- Aucune --</option>
                            <% if (lesSituations != null) for (Situation s : lesSituations) { %>
                            <option value="<%= s.getId() %>"><%= s.getLibelle() %></option>
                            <% } %>
                        </select>
                    </div>
                    <div class="form-group">
                        <label><i class="las la-phone"></i> Heure appel *</label>
                        <input type="time" name="heureAppel" required>
                    </div>
                    <div class="form-group">
                        <label><i class="las la-truck"></i> Heure arrivée *</label>
                        <input type="time" name="heureArrivee" required>
                    </div>
                    <div class="form-group">
                        <label><i class="las la-clock"></i> Durée *</label>
                        <input type="text" name="duree" required placeholder="ex: 01:30" maxlength="5">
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
