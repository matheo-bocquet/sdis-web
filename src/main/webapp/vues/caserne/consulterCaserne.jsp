<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="model.Pompier"%>
<%@page import="model.Caserne"%>
<%@page import="model.Vehicule"%>
<%@page import="java.util.ArrayList"%>
<jsp:include page="/vues/commun.jsp" />
<%
    Caserne c = (Caserne)request.getAttribute("cCaserne");
%>
<main>
    <div class="page-header">
        <div class="page-header-inner">
            <div class="page-title-group">
                <h1><i class="las la-fire-extinguisher"></i> <%= c != null ? c.getNom() : "Caserne" %></h1>
                <% if (c != null) { %><p><i class="las la-map-marker"></i> <%= c.getRue() %>, <%= c.getCopos() %> <%= c.getVille() %></p><% } %>
            </div>
            <div style="display:flex;gap:8px;">
                <% if (c != null) { %>
                <a href="${pageContext.request.contextPath}/ServletCaserne/modifier?idCaserne=<%= c.getId() %>" class="btn btn-secondary"><i class="las la-edit"></i> Modifier</a>
                <% } %>
                <a href="${pageContext.request.contextPath}/ServletCaserne/lister" class="btn btn-secondary"><i class="las la-arrow-left"></i> Retour</a>
            </div>
        </div>
    </div>

    <% if (c == null) { %>
    <div class="page-content">
        <div class="alert alert-danger"><i class="las la-exclamation-triangle"></i> Caserne introuvable.</div>
    </div>
    <% } else { %>
    <div class="page-content">

        <div class="stats-row" style="margin-bottom:20px;">
            <div class="stat-card">
                <div class="stat-icon"><i class="las la-users"></i></div>
                <div class="stat-info">
                    <div class="stat-value"><%= c.getLesPompiers() != null ? c.getLesPompiers().size() : 0 %></div>
                    <div class="stat-label">Pompiers affectés</div>
                </div>
            </div>
            <div class="stat-card">
                <div class="stat-icon"><i class="las la-truck"></i></div>
                <div class="stat-info">
                    <div class="stat-value"><%= c.getLesVehicules() != null ? c.getLesVehicules().size() : 0 %></div>
                    <div class="stat-label">Véhicules disponibles</div>
                </div>
            </div>
        </div>

        <div class="card" style="margin-bottom:20px;">
            <div class="card-header">
                <h2><i class="las la-users"></i> Pompiers</h2>
                <a href="${pageContext.request.contextPath}/ServletPompier/ajouter" class="btn btn-primary btn-sm"><i class="las la-plus"></i> Ajouter</a>
            </div>
            <% if (c.getLesPompiers() == null || c.getLesPompiers().isEmpty()) { %>
            <div class="empty-state"><i class="las la-users"></i><h3>Aucun pompier affecté</h3></div>
            <% } else { %>
            <div class="table-wrap">
                <table>
                    <thead><tr><th>Nom</th><th>Grade</th><th style="text-align:center;">Actions</th></tr></thead>
                    <tbody>
                    <% for (Pompier p : c.getLesPompiers()) { %>
                    <tr>
                        <td style="font-weight:600;"><%= p.getNom() %> <%= p.getPrenom() %></td>
                        <td><% if (p.getUnGrade() != null) { %><span class="badge badge-red"><%= p.getUnGrade().getLibelle() %></span><% } %></td>
                        <td style="text-align:center;">
                            <a href="${pageContext.request.contextPath}/ServletPompier/consulter?idPompier=<%= p.getId() %>" class="btn btn-ghost btn-sm"><i class="las la-eye"></i> Voir</a>
                        </td>
                    </tr>
                    <% } %>
                    </tbody>
                </table>
            </div>
            <% } %>
        </div>

        <div class="card">
            <div class="card-header">
                <h2><i class="las la-truck"></i> Véhicules</h2>
                <a href="${pageContext.request.contextPath}/ServletVehicule/ajouter" class="btn btn-primary btn-sm"><i class="las la-plus"></i> Ajouter</a>
            </div>
            <% if (c.getLesVehicules() == null || c.getLesVehicules().isEmpty()) { %>
            <div class="empty-state"><i class="las la-truck"></i><h3>Aucun véhicule disponible</h3></div>
            <% } else { %>
            <div class="table-wrap">
                <table>
                    <thead><tr><th>Immatriculation</th><th>Type</th><th style="text-align:center;">Actions</th></tr></thead>
                    <tbody>
                    <% for (Vehicule v : c.getLesVehicules()) { %>
                    <tr>
                        <td style="font-weight:600;"><%= v.getImmat() %></td>
                        <td><% if (v.getTypeVehicule() != null) { %><span class="badge badge-blue"><%= v.getTypeVehicule().getNom() %></span><% } %></td>
                        <td style="text-align:center;">
                            <a href="${pageContext.request.contextPath}/ServletVehicule/consulter?idVehicule=<%= v.getId() %>" class="btn btn-ghost btn-sm"><i class="las la-eye"></i> Voir</a>
                        </td>
                    </tr>
                    <% } %>
                    </tbody>
                </table>
            </div>
            <% } %>
        </div>

    </div>
    <% } %>
</main>
</body></html>
