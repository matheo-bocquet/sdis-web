<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="model.Pompier,model.Grade,java.util.ArrayList"%>
<jsp:include page="/vues/commun.jsp" />
<%
    String email     = (String) session.getAttribute("utilisateurConnecte");
    String nomPrenom = (String) session.getAttribute("nomPrenomPompier");
    String grade     = (String) session.getAttribute("gradePompier");
    if (nomPrenom == null) nomPrenom = "Utilisateur";
    if (grade    == null) grade     = "—";
    if (email    == null) email     = "—";
    String successMsg = request.getParameter("success");
    String errorMsg   = request.getParameter("error");
    Pompier p = (Pompier) request.getAttribute("lePompier");
    ArrayList<Grade> lesGrades = (ArrayList<Grade>) request.getAttribute("lesGrades");
%>
<main>
    <div class="page-header">
        <div class="page-header-inner">
            <div class="page-title-group">
                <h1><i class="las la-user-circle"></i> Mon profil</h1>
                <p>Informations de votre compte</p>
            </div>
        </div>
    </div>

    <div class="page-content">
        <% if (successMsg != null) { %>
        <div class="alert alert-success" id="alertMsg">
            <i class="las la-check-circle"></i>
            <%= "password".equals(successMsg) ? "Mot de passe modifié avec succès." : "Profil mis à jour avec succès." %>
        </div>
        <% } %>
        <% if (errorMsg != null) { %>
        <div class="alert alert-success" id="alertErr" style="background:rgba(218,0,27,0.08);border-left-color:var(--primary);color:var(--primary);">
            <i class="las la-exclamation-circle"></i>
            <%= "password_mismatch".equals(errorMsg) ? "Les mots de passe ne correspondent pas." : "Mot de passe actuel incorrect." %>
        </div>
        <% } %>

        <!-- Infos du compte -->
        <div class="card" style="max-width:750px;margin:0 auto 20px;">
            <div class="profile-card-hero">
                <div class="profile-card-avatar"><i class="las la-user"></i></div>
                <div>
                    <h2><%= nomPrenom %></h2>
                    <div class="profile-hero-meta">
                        <span class="profile-hero-badge"><i class="las la-medal"></i> <%= grade %></span>
                        <span class="profile-hero-badge"><i class="las la-envelope"></i> <%= email %></span>
                    </div>
                </div>
            </div>
        </div>

        <!-- Modifier les informations personnelles -->
        <div class="card" style="max-width:750px;margin:0 auto 20px;">
            <div class="card-header">
                <h2><i class="las la-user-edit"></i> Modifier mes informations</h2>
            </div>
            <div style="padding:20px;">
                <% if (p != null) { %>
                <form method="POST" action="${pageContext.request.contextPath}/profil">
                    <input type="hidden" name="action" value="profil">
                    <div class="form-grid">
                        <div class="form-group">
                            <label><i class="las la-user"></i> Nom</label>
                            <input type="text" name="nom" value="<%= p.getNom() != null ? p.getNom() : "" %>" required>
                        </div>
                        <div class="form-group">
                            <label><i class="las la-user"></i> Prénom</label>
                            <input type="text" name="prenom" value="<%= p.getPrenom() != null ? p.getPrenom() : "" %>" required>
                        </div>
                        <div class="form-group">
                            <label><i class="las la-medal"></i> Grade</label>
                            <select name="grade_id" required>
                                <% if (lesGrades != null) { for (Grade g : lesGrades) { %>
                                <option value="<%= g.getId() %>" <%= p.getUnGrade() != null && p.getUnGrade().getId() == g.getId() ? "selected" : "" %>><%= g.getLibelle() %></option>
                                <% } } %>
                            </select>
                        </div>
                        <div class="form-group">
                            <label><i class="las la-phone"></i> Téléphone</label>
                            <input type="text" name="telephone" value="<%= p.getTelephone() != null ? p.getTelephone() : "" %>">
                        </div>
                        <div class="form-group full">
                            <label><i class="las la-envelope"></i> Email de connexion</label>
                            <input type="email" name="email" value="<%= email %>" required>
                        </div>
                    </div>
                    <div class="form-actions">
                        <button type="submit" class="btn btn-primary"><i class="las la-save"></i> Enregistrer</button>
                    </div>
                </form>
                <% } else { %>
                <p style="color:var(--text-secondary);">Aucun pompier lié à ce compte.</p>
                <% } %>
            </div>
        </div>

        <!-- Modifier le mot de passe -->
        <div class="card" style="max-width:750px;margin:0 auto 20px;">
            <div class="card-header">
                <h2><i class="las la-lock"></i> Modifier le mot de passe</h2>
            </div>
            <div style="padding:20px;">
                <form method="POST" action="${pageContext.request.contextPath}/profil">
                    <input type="hidden" name="action" value="password">
                    <div class="form-grid">
                        <div class="form-group full">
                            <label><i class="las la-lock"></i> Mot de passe actuel</label>
                            <input type="password" name="current_password" required placeholder="Votre mot de passe actuel">
                        </div>
                        <div class="form-group">
                            <label><i class="las la-key"></i> Nouveau mot de passe</label>
                            <input type="password" name="new_password" required placeholder="Nouveau mot de passe">
                        </div>
                        <div class="form-group">
                            <label><i class="las la-key"></i> Confirmer le nouveau mot de passe</label>
                            <input type="password" name="confirm_password" required placeholder="Confirmer le mot de passe">
                        </div>
                    </div>
                    <div class="form-actions">
                        <button type="submit" class="btn btn-primary"><i class="las la-save"></i> Changer le mot de passe</button>
                    </div>
                </form>
            </div>
        </div>

        <!-- Déconnexion -->
        <div style="max-width:750px;margin:0 auto;display:flex;justify-content:flex-end;">
            <a href="${pageContext.request.contextPath}/logout" class="btn btn-danger">
                <i class="las la-sign-out-alt"></i> Se déconnecter
            </a>
        </div>
    </div>
</main>
<script>
const a = document.getElementById('alertMsg'); if(a) setTimeout(() => a.style.display='none', 4000);
const e = document.getElementById('alertErr'); if(e) setTimeout(() => e.style.display='none', 5000);
</script>
</body></html>
