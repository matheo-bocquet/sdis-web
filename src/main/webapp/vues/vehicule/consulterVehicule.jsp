<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="model.Vehicule,model.Intervention,java.util.ArrayList"%>
<jsp:include page="/vues/commun.jsp" />
<%
    Vehicule vehicule = (Vehicule) request.getAttribute("vVehicule");
    ArrayList<Intervention> lesInterventions = (ArrayList<Intervention>) request.getAttribute("lesInterventions");
%>
<main>
    <div class="page-header">
        <div class="page-header-inner">
            <div class="page-title-group">
                <h1><i class="las la-truck"></i> Fiche véhicule</h1>
                <% if (vehicule != null) { %>
                <p><%= vehicule.getImmat() %> — <%= vehicule.getTypeVehicule() != null ? vehicule.getTypeVehicule().getNom() : "" %></p>
                <% } %>
            </div>
            <div style="display:flex;gap:8px;">
                <% if (vehicule != null) { %><a href="${pageContext.request.contextPath}/ServletVehicule/modifier?idVehicule=<%= vehicule.getId() %>" class="btn btn-secondary"><i class="las la-edit"></i> Modifier</a><% } %>
                <a href="${pageContext.request.contextPath}/ServletVehicule/lister" class="btn btn-secondary"><i class="las la-arrow-left"></i> Retour</a>
            </div>
        </div>
    </div>

    <div class="page-content">
        <% if (vehicule != null) { %>

        <div class="card" style="margin-bottom:20px;">
            <div class="profile-card-hero" style="background:linear-gradient(135deg,#3b82f6,#1d4ed8);">
                <div class="profile-card-avatar">
                    <i class="las la-truck"></i>
                </div>
                <div>
                    <h2><%= vehicule.getImmat() %></h2>
                    <div class="profile-hero-meta">
                        <% if (vehicule.getTypeVehicule() != null) { %>
                        <span class="profile-hero-badge"><i class="las la-tags"></i> <%= vehicule.getTypeVehicule().getNom() %></span>
                        <% } %>
                        <% if (vehicule.getDateOrigine() != null) { %>
                        <span class="profile-hero-badge"><i class="las la-calendar"></i> Mise en service : <%= vehicule.getDateOrigine() %></span>
                        <% } %>
                    </div>
                </div>
            </div>

            <div class="info-grid">
                <div class="info-row">
                    <div class="info-row-label"><i class="las la-id-card"></i> Immatriculation</div>
                    <div class="info-row-value"><%= vehicule.getImmat() %></div>
                </div>
                <div class="info-row">
                    <div class="info-row-label"><i class="las la-tags"></i> Type</div>
                    <div class="info-row-value"><%= vehicule.getTypeVehicule() != null ? vehicule.getTypeVehicule().getNom() : "—" %></div>
                </div>
                <div class="info-row">
                    <div class="info-row-label"><i class="las la-calendar-plus"></i> Date d'origine</div>
                    <div class="info-row-value"><%= vehicule.getDateOrigine() != null ? vehicule.getDateOrigine() : "—" %></div>
                </div>
                <div class="info-row">
                    <div class="info-row-label"><i class="las la-tools"></i> Date de révision</div>
                    <div class="info-row-value"><%= vehicule.getDateRevision() != null ? vehicule.getDateRevision() : "—" %></div>
                </div>
            </div>
        </div>

        <div class="card">
            <div class="card-header">
                <h2><i class="las la-fire-extinguisher"></i> Interventions</h2>
                <span class="badge badge-gray"><%= lesInterventions != null ? lesInterventions.size() : 0 %> au total</span>
            </div>
            <% if (lesInterventions == null || lesInterventions.isEmpty()) { %>
                <div class="empty-state">
                    <i class="las la-info-circle"></i>
                    <h3>Aucune intervention enregistrée</h3>
                    <p>Ce véhicule n'a pas encore participé à une intervention.</p>
                </div>
            <% } else { %>
                <div class="table-wrap">
                    <table>
                        <thead><tr>
                            <th>Lieu</th>
                            <th>Date</th>
                            <th>Heure d'appel</th>
                            <th>Heure d'arrivée</th>
                            <th>Durée</th>
                            <th style="text-align:center;">Actions</th>
                        </tr></thead>
                        <tbody>
                        <% for (Intervention i : lesInterventions) { %>
                            <tr>
                                <td><%= i.getLieu() %></td>
                                <td><%= i.getDate() %></td>
                                <td><%= i.getHeureAppel() %></td>
                                <td><%= i.getHeureArrivee() %></td>
                                <td><%= i.getDuree() %></td>
                                <td style="text-align:center;">
                                    <a href="${pageContext.request.contextPath}/ServletIntervention/consulter?idIntervention=<%= i.getId() %>" class="btn btn-ghost btn-sm">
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

        <% } else { %>
        <div class="card">
            <div class="empty-state">
                <i class="las la-exclamation-triangle"></i>
                <h3>Véhicule introuvable</h3>
                <p>Ce véhicule n'existe pas ou a été supprimé.</p>
                <a href="${pageContext.request.contextPath}/ServletVehicule/lister" class="btn btn-primary"><i class="las la-list"></i> Retour à la liste</a>
            </div>
        </div>
        <% } %>
    </div>
</main>
</body></html>
