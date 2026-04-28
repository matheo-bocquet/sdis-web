<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="model.Situation,model.Intervention,java.util.ArrayList"%>
<jsp:include page="/vues/commun.jsp" />
<%
    Situation situation = (Situation) request.getAttribute("sNom");
    ArrayList<Intervention> lesInterventions = (ArrayList<Intervention>) request.getAttribute("iLesInterventions");
    if (lesInterventions == null) lesInterventions = (ArrayList<Intervention>) request.getAttribute("lesInterventions");
%>
<main>
    <div class="page-header">
        <div class="page-header-inner">
            <div class="page-title-group">
                <h1><i class="las la-fire"></i> Fiche situation</h1>
                <% if (situation != null) { %>
                <p><%= situation.getLibelle() %></p>
                <% } %>
            </div>
            <a href="${pageContext.request.contextPath}/ServletSituation/lister" class="btn btn-secondary">
                <i class="las la-arrow-left"></i> Retour à la liste
            </a>
        </div>
    </div>

    <div class="page-content">
        <% if (situation != null) { %>

        <div class="card" style="margin-bottom:20px;">
            <div class="profile-card-hero">
                <div class="profile-card-avatar">
                    <i class="las la-fire"></i>
                </div>
                <div>
                    <h2><%= situation.getLibelle() %></h2>
                    <div class="profile-hero-meta" style="margin-top:10px;">
                        <span style="font-size:13px;opacity:0.85;"><%= situation.getDescription() != null ? situation.getDescription() : "" %></span>
                    </div>
                </div>
            </div>
            <div class="info-grid" style="grid-template-columns:1fr;">
                <div class="info-row" style="border-right:none;">
                    <div class="info-row-label"><i class="las la-tag"></i> Libellé</div>
                    <div class="info-row-value"><%= situation.getLibelle() %></div>
                </div>
                <div class="info-row" style="border-right:none;">
                    <div class="info-row-label"><i class="las la-align-left"></i> Description</div>
                    <div class="info-row-value"><em><%= situation.getDescription() != null ? situation.getDescription() : "—" %></em></div>
                </div>
            </div>
        </div>

        <div class="card">
            <div class="card-header">
                <h2><i class="las la-ambulance"></i> Interventions liées</h2>
                <span class="badge badge-gray"><%= lesInterventions != null ? lesInterventions.size() : 0 %> au total</span>
            </div>
            <% if (lesInterventions == null || lesInterventions.isEmpty()) { %>
                <div class="empty-state">
                    <i class="las la-info-circle"></i>
                    <h3>Aucune intervention</h3>
                    <p>Aucune intervention n'est liée à cette situation.</p>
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
                <h3>Situation introuvable</h3>
                <p>Cette situation n'existe pas ou a été supprimée.</p>
                <a href="${pageContext.request.contextPath}/ServletSituation/lister" class="btn btn-primary"><i class="las la-list"></i> Retour à la liste</a>
            </div>
        </div>
        <% } %>
    </div>
</main>
</body></html>
