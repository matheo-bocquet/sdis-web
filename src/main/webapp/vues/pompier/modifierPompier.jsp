<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="model.Pompier,model.Caserne,model.Grade,java.util.ArrayList"%>
<jsp:include page="/vues/commun.jsp" />
<%
    Pompier p = (Pompier) request.getAttribute("pPompier");
    ArrayList<Caserne> lesCasernes = (ArrayList<Caserne>) request.getAttribute("pLesCasernes");
    ArrayList<Grade> lesGrades = (ArrayList<Grade>) request.getAttribute("pLesGrades");
%>
<main>
    <div class="page-header">
        <div class="page-header-inner">
            <div class="page-title-group">
                <h1><i class="las la-edit"></i> Modifier le pompier</h1>
                <p><%= p.getNom() %> <%= p.getPrenom() %></p>
            </div>
            <a href="${pageContext.request.contextPath}/ServletPompier/consulter?idPompier=<%= p.getId() %>" class="btn btn-secondary"><i class="las la-arrow-left"></i> Retour</a>
        </div>
    </div>
    <div class="page-content">
        <div class="form-card" style="max-width:700px;">
            <form method="POST" action="${pageContext.request.contextPath}/ServletPompier/modifier">
                <input type="hidden" name="idPompier" value="<%= p.getId() %>">
                <div class="form-grid">
                    <div class="form-group">
                        <label>Nom *</label>
                        <input type="text" name="nom" required value="<%= p.getNom() %>">
                    </div>
                    <div class="form-group">
                        <label>Prénom *</label>
                        <input type="text" name="prenom" required value="<%= p.getPrenom() %>">
                    </div>
                    <div class="form-group">
                        <label>Sexe *</label>
                        <select name="sexe" required>
                            <option value="H" <%= "H".equals(p.getSexe()) ? "selected" : "" %>>Homme</option>
                            <option value="F" <%= "F".equals(p.getSexe()) ? "selected" : "" %>>Femme</option>
                        </select>
                    </div>
                    <div class="form-group">
                        <label>Date de naissance *</label>
                        <input type="date" name="dateNaissance" required value="<%= p.getDateNaissance() %>">
                    </div>
                    <div class="form-group">
                        <label>Téléphone</label>
                        <input type="text" name="telephone" value="<%= p.getTelephone() != null ? p.getTelephone() : "" %>">
                    </div>
                    <div class="form-group">
                        <label>Numéro de bip</label>
                        <input type="text" name="numeroBip" value="<%= p.getBip() != null ? p.getBip() : "" %>">
                    </div>
                    <div class="form-group">
                        <label>Caserne *</label>
                        <select name="caserne_id" required>
                            <% if (lesCasernes != null) for (Caserne c : lesCasernes) { %>
                            <option value="<%= c.getId() %>" <%= (p.getUneCaserne() != null && p.getUneCaserne().getId() == c.getId()) ? "selected" : "" %>><%= c.getNom() %></option>
                            <% } %>
                        </select>
                    </div>
                    <div class="form-group">
                        <label>Grade *</label>
                        <select name="grade_id" required>
                            <% if (lesGrades != null) for (Grade g : lesGrades) { %>
                            <option value="<%= g.getId() %>" <%= (p.getUnGrade() != null && p.getUnGrade().getId() == g.getId()) ? "selected" : "" %>><%= g.getLibelle() %></option>
                            <% } %>
                        </select>
                    </div>
                </div>
                <div class="form-actions">
                    <a href="${pageContext.request.contextPath}/ServletPompier/consulter?idPompier=<%= p.getId() %>" class="btn btn-secondary">Annuler</a>
                    <button type="submit" class="btn btn-primary"><i class="las la-save"></i> Enregistrer</button>
                </div>
            </form>
        </div>
    </div>
</main>
</body></html>
