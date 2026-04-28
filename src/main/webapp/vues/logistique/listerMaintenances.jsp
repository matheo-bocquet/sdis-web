<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="model.Maintenance,java.util.ArrayList"%>
<jsp:include page="/vues/commun.jsp" />
<%
    ArrayList<Maintenance> lesMaintenances = (ArrayList<Maintenance>) request.getAttribute("lesMaintenances");
    int total = lesMaintenances != null ? lesMaintenances.size() : 0;
    long alertes = 0;
    if (lesMaintenances != null) for (Maintenance m : lesMaintenances) {
        if (m.getAlerte() != null) alertes++;
    }
    String success = request.getParameter("success");
%>
<main>
    <div class="page-header">
        <div class="page-header-inner">
            <div class="page-title-group">
                <h1><i class="las la-tools"></i> Maintenance des véhicules</h1>
                <p><%= total %> entrée(s)</p>
            </div>
            <% if ("admin".equals(session.getAttribute("roleUtilisateur"))) { %>
            <a href="${pageContext.request.contextPath}/ServletMaintenance/ajouter" class="btn btn-primary"><i class="las la-plus"></i> Ajouter</a>
            <% } %>
        </div>
    </div>
    <div class="page-content">
        <% if (success != null) { %>
        <div class="alert alert-success" id="alertMsg"><i class="las la-check-circle"></i>
            <%= "added".equals(success) ? "Maintenance enregistrée." : "Maintenance supprimée." %>
        </div>
        <% } %>

        <div class="stats-row" style="grid-template-columns:repeat(2,1fr);margin-bottom:20px;">
            <div class="stat-card"><div class="stat-icon blue"><i class="las la-tools"></i></div>
                <div class="stat-info"><div class="stat-value"><%= total %></div><div class="stat-label">Total maintenances</div></div></div>
            <div class="stat-card"><div class="stat-icon orange"><i class="las la-exclamation-triangle"></i></div>
                <div class="stat-info"><div class="stat-value"><%= alertes %></div><div class="stat-label">Alertes entretien</div></div></div>
        </div>

        <div class="card">
            <div class="card-header">
                <h2><i class="las la-list"></i> Historique des maintenances</h2>
                <div class="search-input"><i class="las la-search"></i>
                    <input type="text" id="searchInput" placeholder="Rechercher..." oninput="filterTable()">
                </div>
            </div>
            <div class="table-wrap">
                <% if (lesMaintenances != null && !lesMaintenances.isEmpty()) { %>
                <table>
                    <thead><tr>
                        <th>Véhicule</th><th>Type</th><th>Date</th><th>Km</th>
                        <th>Garage</th><th>Coût</th><th>Prochain entretien</th><th>Alerte</th>
                        <th style="text-align:center;">Actions</th>
                    </tr></thead>
                    <tbody>
                    <% for (Maintenance m : lesMaintenances) {
                        String alerte = m.getAlerte();
                        String bc = "Dépassé".equals(alerte) ? "badge-red" : "Urgent".equals(alerte) ? "badge-orange" : "Bientôt".equals(alerte) ? "badge-orange" : "badge-green";
                    %>
                    <tr class="row-item" data-search="<%= (m.getUnVehicule().getImmat()+" "+m.getTypeMaintenance()+(m.getGarage()!=null?m.getGarage():"")).toLowerCase() %>">
                        <td>
                            <div style="font-weight:600;"><%= m.getUnVehicule().getImmat() %></div>
                            <div style="font-size:12px;color:var(--text-muted);"><%= m.getUnVehicule().getTypeVehicule() != null ? m.getUnVehicule().getTypeVehicule().getNom() : "" %></div>
                        </td>
                        <td><span class="badge badge-blue"><%= m.getTypeMaintenance() %></span></td>
                        <td><%= m.getDateMaintenance() %></td>
                        <td style="font-size:12px;color:var(--text-secondary);"><%= m.getKilometrage() != null ? m.getKilometrage()+" km" : "—" %></td>
                        <td style="font-size:12px;color:var(--text-secondary);"><%= m.getGarage() != null ? m.getGarage() : "—" %></td>
                        <td style="font-size:12px;"><%= m.getCout() != null ? m.getCout()+" €" : "—" %></td>
                        <td style="font-size:12px;"><%= m.getProchainEntretien() != null ? m.getProchainEntretien().toString() : "—" %></td>
                        <td>
                            <% if (alerte != null) { %>
                            <span class="badge <%= bc %>"><%= alerte %></span>
                            <% } else { %>
                            <span class="badge badge-green">OK</span>
                            <% } %>
                        </td>
                        <td style="text-align:center;">
                            <% if ("admin".equals(session.getAttribute("roleUtilisateur"))) { %>
                            <a href="${pageContext.request.contextPath}/ServletMaintenance/modifier?id=<%= m.getId() %>" class="btn btn-ghost btn-sm"><i class="las la-edit"></i></a>
                            <button class="btn btn-danger btn-sm" onclick="confirmer(<%= m.getId() %>)"><i class="las la-trash"></i></button>
                            <% } %>
                        </td>
                    </tr>
                    <% } %>
                    </tbody>
                </table>
                <% } else { %>
                <div class="empty-state"><i class="las la-tools"></i><h3>Aucune maintenance enregistrée</h3>
                    <a href="${pageContext.request.contextPath}/ServletMaintenance/ajouter" class="btn btn-primary"><i class="las la-plus"></i> Ajouter</a></div>
                <% } %>
            </div>
        </div>
    </div>
</main>

<% if ("admin".equals(session.getAttribute("roleUtilisateur"))) { %>
<div id="modal" style="display:none;position:fixed;inset:0;background:rgba(0,0,0,0.5);z-index:1000;align-items:center;justify-content:center;">
    <div style="background:white;border-radius:var(--radius);padding:28px;max-width:380px;width:90%;">
        <h3 style="margin-bottom:10px;">Confirmer la suppression</h3>
        <p style="font-size:13px;color:var(--text-secondary);margin-bottom:20px;">Voulez-vous supprimer cette entrée de maintenance ?</p>
        <div style="display:flex;gap:8px;justify-content:flex-end;">
            <button class="btn btn-secondary" onclick="document.getElementById('modal').style.display='none'">Annuler</button>
            <a id="modalBtn" href="#" class="btn btn-primary"><i class="las la-trash"></i> Supprimer</a>
        </div>
    </div>
</div>
<% } %>
<script>
const ctx = '${pageContext.request.contextPath}';
function filterTable() {
    const t = document.getElementById('searchInput').value.toLowerCase();
    document.querySelectorAll('.row-item').forEach(r => r.style.display = r.dataset.search.includes(t)?'':'none');
}
function confirmer(id) {
    document.getElementById('modalBtn').href = `${ctx}/ServletMaintenance/supprimer?id=${id}`;
    document.getElementById('modal').style.display = 'flex';
}
document.getElementById('modal').addEventListener('click', e => { if(e.target===e.currentTarget) e.currentTarget.style.display='none'; });
const a = document.getElementById('alertMsg'); if(a) setTimeout(()=>a.style.display='none',4000);
</script>
</body></html>
