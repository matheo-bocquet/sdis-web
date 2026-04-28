<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="model.Caserne"%>
<%@page import="model.Grade"%>
<%@page import="form.FormPompier"%>
<%@page import="java.util.ArrayList"%>
<jsp:include page="/vues/commun.jsp" />

<%
    FormPompier form = (FormPompier)request.getAttribute("form");
    ArrayList<Caserne> lesCasernes = (ArrayList)request.getAttribute("pLesCasernes");
    ArrayList<Grade> lesGrades = (ArrayList)request.getAttribute("pLesGrades");
%>

<main>
    <div class="page-header">
        <div class="page-header-inner">
            <div class="page-title-group">
                <h1><i class="las la-user-plus"></i> Ajouter un pompier</h1>
                <p>Enregistrer un nouveau membre dans le SDIS Calvados</p>
            </div>
            <a href="${pageContext.request.contextPath}/ServletPompier/lister" class="btn btn-secondary">
                <i class="las la-arrow-left"></i> Retour à la liste
            </a>
        </div>
    </div>

    <div class="page-content">

        <% if (form != null && !form.getErreurs().isEmpty()) { %>
        <div class="alert alert-danger">
            <i class="las la-exclamation-circle"></i>
            <div>Veuillez corriger les erreurs dans le formulaire avant de soumettre.</div>
        </div>
        <% } %>

        <div class="form-card">
            <form action="ajouter" method="POST" id="formPompier">
                <div class="form-grid">

                    <div class="form-group">
                        <label for="nom"><i class="las la-user-tag"></i> Nom</label>
                        <input type="text" id="nom" name="nom" placeholder="Nom du pompier" required>
                    </div>

                    <div class="form-group">
                        <label for="prenom"><i class="las la-user-tag"></i> Prénom</label>
                        <input type="text" id="prenom" name="prenom" placeholder="Prénom du pompier" required>
                    </div>

                    <div class="form-group">
                        <label for="sexe"><i class="las la-venus-mars"></i> Sexe</label>
                        <select id="sexe" name="sexe" required>
                            <option value="" disabled selected>Sélectionner</option>
                            <option value="H">Homme</option>
                            <option value="F">Femme</option>
                        </select>
                    </div>

                    <div class="form-group">
                        <label for="dateNaissance"><i class="las la-calendar"></i> Date de naissance</label>
                        <input type="date" id="dateNaissance" name="dateNaissance" required>
                    </div>

                    <div class="form-group">
                        <label for="telephone"><i class="las la-phone"></i> Téléphone</label>
                        <input type="tel" id="telephone" name="telephone" placeholder="Ex: 06 XX XX XX XX" required>
                    </div>

                    <div class="form-group">
                        <label for="numBip"><i class="las la-broadcast-tower"></i> Numéro de bip</label>
                        <input type="text" id="numBip" name="numBip" placeholder="Numéro de bip" required>
                    </div>

                    <div class="form-group">
                        <label for="idGrade"><i class="las la-medal"></i> Grade</label>
                        <select id="idGrade" name="idGrade" required>
                            <option value="" disabled selected>Sélectionner un grade</option>
                            <% for (Grade g : lesGrades) { %>
                                <option value="<%= g.getId() %>"><%= g.getLibelle() %></option>
                            <% } %>
                        </select>
                    </div>

                    <div class="form-group">
                        <label for="idCaserne"><i class="las la-building"></i> Caserne</label>
                        <select id="idCaserne" name="idCaserne" required>
                            <option value="" disabled selected>Sélectionner une caserne</option>
                            <% for (Caserne c : lesCasernes) { %>
                                <option value="<%= c.getId() %>"><%= c.getNom() %></option>
                            <% } %>
                        </select>
                    </div>

                </div>

                <div class="form-actions">
                    <a href="${pageContext.request.contextPath}/ServletPompier/lister" class="btn btn-secondary">Annuler</a>
                    <button type="submit" name="valider" class="btn btn-primary">
                        <i class="las la-save"></i> Enregistrer
                    </button>
                </div>
            </form>
        </div>

    </div>
</main>

<script>
    document.getElementById('telephone').addEventListener('input', function(e) {
        let value = e.target.value.replace(/\D/g, '');
        if (value.length > 0) {
            value = value.match(new RegExp('.{1,2}', 'g')).join(' ');
        }
        e.target.value = value;
    });
</script>
</body>
</html>
