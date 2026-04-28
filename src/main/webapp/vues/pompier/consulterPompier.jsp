<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="model.Pompier"%>
<%@page import="model.Fonction"%>
<%@page import="model.Intervention"%>
<%@page import="java.util.ArrayList"%>
<jsp:include page="/vues/commun.jsp" />

<% Pompier p = (Pompier)request.getAttribute("pPompier"); %>

<main>
    <div class="page-header">
        <div class="page-header-inner">
            <div class="page-title-group">
                <h1><i class="las la-user"></i> Fiche pompier</h1>
                <p><%= p.getNom() %> <%= p.getPrenom() %> — <%= p.getUneCaserne().getNom() %></p>
            </div>
            <div style="display:flex;gap:8px;">
                <a href="${pageContext.request.contextPath}/ServletPompier/modifier?idPompier=<%= p.getId() %>" class="btn btn-secondary"><i class="las la-edit"></i> Modifier</a>
                <a href="${pageContext.request.contextPath}/ServletPompier/lister" class="btn btn-secondary"><i class="las la-arrow-left"></i> Retour</a>
            </div>
        </div>
    </div>

    <div class="page-content">

        <div class="card" style="margin-bottom:20px;">
            <div class="profile-card-hero">
                <div class="profile-card-avatar">
                    <i class="las la-user"></i>
                </div>
                <div>
                    <h2><%= p.getNom() %> <%= p.getPrenom() %></h2>
                    <div class="profile-hero-meta">
                        <span class="profile-hero-badge"><i class="las la-medal"></i> <%= p.getUnGrade().getLibelle() %></span>
                        <span class="profile-hero-badge"><i class="las la-building"></i> <%= p.getUneCaserne().getNom() %></span>
                        <% if("H".equals(p.getSexe())) { %>
                            <span class="profile-hero-badge"><i class="las la-mars"></i> Homme</span>
                        <% } else if("F".equals(p.getSexe())) { %>
                            <span class="profile-hero-badge"><i class="las la-venus"></i> Femme</span>
                        <% } %>
                    </div>
                </div>
            </div>

            <div class="info-grid">
                <div class="info-row">
                    <div class="info-row-label"><i class="las la-id-card"></i> Nom</div>
                    <div class="info-row-value"><%= p.getNom() %></div>
                </div>
                <div class="info-row">
                    <div class="info-row-label"><i class="las la-user"></i> Prénom</div>
                    <div class="info-row-value"><%= p.getPrenom() %></div>
                </div>
                <div class="info-row">
                    <div class="info-row-label"><i class="las la-birthday-cake"></i> Date de naissance</div>
                    <div class="info-row-value"><%= p.getDateNaissance() %></div>
                </div>
                <div class="info-row">
                    <div class="info-row-label"><i class="las la-phone"></i> Téléphone</div>
                    <div class="info-row-value"><%= p.getTelephone() %></div>
                </div>
                <div class="info-row">
                    <div class="info-row-label"><i class="las la-broadcast-tower"></i> Numéro de bip</div>
                    <div class="info-row-value"><%= p.getBip() %></div>
                </div>
                <div class="info-row">
                    <div class="info-row-label"><i class="las la-medal"></i> Grade</div>
                    <div class="info-row-value"><%= p.getUnGrade().getLibelle() %></div>
                </div>
                <div class="info-row" style="grid-column: 1 / -1; border-right: none;">
                    <div class="info-row-label"><i class="las la-tasks"></i> Fonctions</div>
                    <div class="info-row-value" style="padding-top:6px;">
                        <% if(p.getLesFonctions().isEmpty()) { %>
                            <span class="badge badge-gray">Aucune fonction assignée</span>
                        <% } else { %>
                            <% for(Fonction f : p.getLesFonctions()) { %>
                                <span class="badge badge-blue" style="margin-right:6px;margin-bottom:4px;"><%= f.getLibelle() %></span>
                            <% } %>
                        <% } %>
                    </div>
                </div>
            </div>
        </div>

        <div class="card">
            <div class="card-header">
                <h2><i class="las la-fire-extinguisher"></i> Interventions</h2>
                <span class="badge badge-gray"><%= p.getLesInterventions().size() %> au total</span>
            </div>
            <% if(p.getLesInterventions().isEmpty()) { %>
                <div class="empty-state">
                    <i class="las la-info-circle"></i>
                    <h3>Aucune intervention enregistrée</h3>
                    <p>Ce pompier n'a pas encore participé à une intervention.</p>
                </div>
            <% } else { %>
                <div class="table-wrap">
                    <table>
                        <thead>
                            <tr>
                                <th>Lieu</th>
                                <th>Date</th>
                                <th>Heure d'appel</th>
                                <th>Heure d'arrivée</th>
                                <th>Durée</th>
                                <th style="text-align:center;">Actions</th>
                            </tr>
                        </thead>
                        <tbody>
                            <% for(Intervention intervention : p.getLesInterventions()) { %>
                                <tr>
                                    <td><%= intervention.getLieu() %></td>
                                    <td><%= intervention.getDate() %></td>
                                    <td><%= intervention.getHeureAppel() %></td>
                                    <td><%= intervention.getHeureArrivee() %></td>
                                    <td><%= intervention.getDuree() %></td>
                                    <td style="text-align:center;">
                                        <a href="${pageContext.request.contextPath}/ServletIntervention/consulter?idIntervention=<%= intervention.getId() %>" class="btn btn-ghost btn-sm">
                                            <i class="las la-eye"></i> Voir
                                        </a>
                                    </td>
                                </tr>
                            <% } %>
                        </tbody>
                    </table>
                </div>
            <% } %>
        </div>

    </div>
</main>
</body>
</html>
