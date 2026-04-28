<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ page session="true" %>
<%
    // Vérification de la session
    String email = (String) session.getAttribute("utilisateurConnecte");
    if (email == null) {
        response.sendRedirect(request.getContextPath() + "/");
        return;
    }
    // Nom et grade stockés en session lors de la connexion
    String nomPrenom = (String) session.getAttribute("nomPrenomPompier");
    String grade = (String) session.getAttribute("gradePompier");
    String roleUtilisateur = (String) session.getAttribute("roleUtilisateur");
    if (nomPrenom == null) nomPrenom = "Utilisateur";
    if (grade == null) grade = "";
    if (roleUtilisateur == null) roleUtilisateur = "user";
    boolean isAdmin = "admin".equals(roleUtilisateur);

    String uri = request.getRequestURI();
%>
<jsp:include page="/vues/style.jsp" />
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1, maximum-scale=1">
    <title>SDIS Web - Calvados</title>
    <link rel="shortcut icon" href="${pageContext.request.contextPath}/favicon.ico" type="image/x-icon">
</head>
<body>
<input type="checkbox" id="menu-toggle">

<div class="sidebar">
    <div class="side-header">
        <div class="logo-icon"><i class="las la-fire-extinguisher"></i></div>
        <h3>SDIS <span>Web</span></h3>
    </div>

    <div class="side-content">
        <div class="profile">
            <div class="profile-avatar"><i class="las la-user"></i></div>
            <div class="profile-info">
                <h4><%= nomPrenom %></h4>
                <small><%= grade %></small>
                <% if (isAdmin) { %>
                <span style="display:inline-block;margin-top:3px;font-size:10px;background:rgba(218,0,27,0.8);color:white;padding:1px 7px;border-radius:10px;font-weight:600;letter-spacing:.5px;">ADMIN</span>
                <% } %>
            </div>
        </div>

        <div class="side-menu">
            <ul>
                <li>
                    <a href="${pageContext.request.contextPath}/dashboard"
                       class="<%= uri.contains("dashboard") ? "active" : "" %>">
                        <i class="las la-tachometer-alt"></i>
                        <span>Tableau de bord</span>
                    </a>
                </li>
            </ul>

            <span class="nav-label" style="padding-left:18px;padding-top:12px;">Ressources humaines</span>
            <ul>
                <li>
                    <a href="${pageContext.request.contextPath}/ServletPompier/lister"
                       class="<%= uri.contains("ServletPompier") ? "active" : "" %>">
                        <i class="las la-users"></i><span>Pompiers</span>
                    </a>
                </li>
                <li>
                    <a href="${pageContext.request.contextPath}/ServletGrade/lister"
                       class="<%= uri.contains("ServletGrade") ? "active" : "" %>">
                        <i class="las la-medal"></i><span>Grades</span>
                    </a>
                </li>
                <li>
                    <a href="${pageContext.request.contextPath}/ServletFonction/lister"
                       class="<%= uri.contains("ServletFonction") ? "active" : "" %>">
                        <i class="las la-tasks"></i><span>Fonctions</span>
                    </a>
                </li>
                <li>
                    <a href="${pageContext.request.contextPath}/ServletPlanning/lister"
                       class="<%= uri.contains("ServletPlanning") ? "active" : "" %>">
                        <i class="las la-calendar-alt"></i><span>Planning / Gardes</span>
                    </a>
                </li>
                <li>
                    <a href="${pageContext.request.contextPath}/ServletFormation/lister"
                       class="<%= uri.contains("ServletFormation") ? "active" : "" %>">
                        <i class="las la-graduation-cap"></i><span>Formations</span>
                    </a>
                </li>
                <li>
                    <a href="${pageContext.request.contextPath}/ServletConge/lister"
                       class="<%= uri.contains("ServletConge") ? "active" : "" %>">
                        <i class="las la-calendar-minus"></i><span>Congés</span>
                    </a>
                </li>
            </ul>

            <ul>
                <li>
                    <a href="${pageContext.request.contextPath}/carte"
                       class="<%= uri.contains("/carte") ? "active" : "" %>">
                        <i class="las la-map-marked-alt"></i><span>Carte</span>
                    </a>
                </li>
            </ul>

            <span class="nav-label" style="padding-left:18px;padding-top:4px;">Logistique</span>
            <ul>
                <li>
                    <a href="${pageContext.request.contextPath}/ServletCaserne/lister"
                       class="<%= uri.contains("ServletCaserne") ? "active" : "" %>">
                        <i class="las la-building"></i><span>Casernes</span>
                    </a>
                </li>
                <li>
                    <a href="${pageContext.request.contextPath}/ServletVehicule/lister"
                       class="<%= uri.contains("ServletVehicule") ? "active" : "" %>">
                        <i class="las la-truck"></i><span>Véhicules</span>
                    </a>
                </li>
                <li>
                    <a href="${pageContext.request.contextPath}/ServletTypeVehicule/lister"
                       class="<%= uri.contains("ServletTypeVehicule") ? "active" : "" %>">
                        <i class="las la-tags"></i><span>Types de véhicule</span>
                    </a>
                </li>
                <li>
                    <a href="${pageContext.request.contextPath}/ServletMaintenance/lister"
                       class="<%= uri.contains("ServletMaintenance") ? "active" : "" %>">
                        <i class="las la-tools"></i><span>Maintenance</span>
                    </a>
                </li>
                <li>
                    <a href="${pageContext.request.contextPath}/ServletMateriel/lister"
                       class="<%= uri.contains("ServletMateriel") ? "active" : "" %>">
                        <i class="las la-boxes"></i><span>Matériel / Stock</span>
                    </a>
                </li>
            </ul>

            <span class="nav-label" style="padding-left:18px;padding-top:4px;">Opérations</span>
            <ul>
                <li>
                    <a href="${pageContext.request.contextPath}/ServletIntervention/lister"
                       class="<%= uri.contains("ServletIntervention") ? "active" : "" %>">
                        <i class="las la-ambulance"></i><span>Interventions</span>
                    </a>
                </li>
                <li>
                    <a href="${pageContext.request.contextPath}/ServletSituation/lister"
                       class="<%= uri.contains("ServletSituation") ? "active" : "" %>">
                        <i class="las la-fire"></i><span>Situations</span>
                    </a>
                </li>
            </ul>

            <div class="sidebar-divider" style="margin-top:12px;"></div>
            <ul>
                <li>
                    <a href="${pageContext.request.contextPath}/profil"
                       class="<%= uri.contains("/profil") ? "active" : "" %>">
                        <i class="las la-user-circle"></i><span>Mon profil</span>
                    </a>
                </li>
                <li>
                    <a href="${pageContext.request.contextPath}/logout" style="color:rgba(255,255,255,0.5);">
                        <i class="las la-sign-out-alt"></i><span>Déconnexion</span>
                    </a>
                </li>
            </ul>
        </div>
    </div>
</div>

<div class="main-content">
    <header>
        <div class="header-content">
            <div class="header-left">
                <label for="menu-toggle" class="menu-btn">
                    <i class="las la-bars"></i>
                </label>
                <div class="header-date" id="currentDate"></div>
            </div>
            <div class="header-right">
                <a href="${pageContext.request.contextPath}/profil" style="text-decoration:none;color:inherit;">
                <div class="header-user" style="cursor:pointer;" title="Mon profil">
                    <div class="header-user-avatar"><i class="las la-user"></i></div>
                    <span><%= nomPrenom %></span>
                </div>
                </a>
            </div>
        </div>
    </header>

    <script>
        const now = new Date();
        document.getElementById('currentDate').textContent =
            now.toLocaleDateString('fr-FR', { weekday: 'long', day: 'numeric', month: 'long', year: 'numeric' });

        // Persist sidebar state across page refreshes
        const toggle = document.getElementById('menu-toggle');
        const saved = localStorage.getItem('sidebarOpen');
        // Default open if screen > 768px and no saved preference
        if (saved === '1' || (saved === null && window.innerWidth > 768)) toggle.checked = true;
        toggle.addEventListener('change', () => {
            localStorage.setItem('sidebarOpen', toggle.checked ? '1' : '0');
        });
    </script>
