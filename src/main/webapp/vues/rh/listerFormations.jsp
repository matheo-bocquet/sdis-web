<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="model.Formation,java.util.ArrayList"%>
<jsp:include page="/vues/commun.jsp" />
<%
    ArrayList<Formation> lesFormations = (ArrayList<Formation>) request.getAttribute("lesFormations");
    int total = lesFormations != null ? lesFormations.size() : 0;
    long expires = 0, expires_bientot = 0;
    if (lesFormations != null) for (Formation f : lesFormations) {
        if ("Expiré".equals(f.getStatut())) expires++;
        else if ("Expire bientôt".equals(f.getStatut())) expires_bientot++;
    }
    String success = request.getParameter("success");
%>
<main>
    <div class="page-header">
        <div class="page-header-inner">
            <div class="page-title-group">
                <h1><i class="las la-graduation-cap"></i> Formations & Habilitations</h1>
                <p><%= total %> formation(s) enregistrée(s)</p>
            </div>
            <% if ("admin".equals(session.getAttribute("roleUtilisateur"))) { %>
            <a href="${pageContext.request.contextPath}/ServletFormation/ajouter" class="btn btn-primary"><i class="las la-plus"></i> Ajouter</a>
            <% } %>
        </div>
    </div>
    <div class="page-content">
        <% if (success != null) { %>
        <div class="alert alert-success" id="alertMsg"><i class="las la-check-circle"></i>
            <%= "added".equals(success) ? "Formation ajoutée." : "Formation supprimée." %>
        </div>
        <% } %>

        <div class="stats-row" style="grid-template-columns:repeat(3,1fr);margin-bottom:20px;">
            <div class="stat-card"><div class="stat-icon green"><i class="las la-graduation-cap"></i></div>
                <div class="stat-info"><div class="stat-value"><%= total %></div><div class="stat-label">Total</div></div></div>
            <div class="stat-card"><div class="stat-icon orange"><i class="las la-exclamation-circle"></i></div>
                <div class="stat-info"><div class="stat-value"><%= expires_bientot %></div><div class="stat-label">Expire bientôt</div></div></div>
            <div class="stat-card"><div class="stat-icon"><i class="las la-times-circle"></i></div>
                <div class="stat-info"><div class="stat-value"><%= expires %></div><div class="stat-label">Expirées</div></div></div>
        </div>

        <div class="card">
            <div class="card-header">
                <h2><i class="las la-list"></i> Liste des formations</h2>
                <div class="search-input"><i class="las la-search"></i>
                    <input type="text" id="searchInput" placeholder="Rechercher..." oninput="filterTable()">
                </div>
            </div>
            <div class="table-wrap">
                <% if (lesFormations != null && !lesFormations.isEmpty()) { %>
                <table>
                    <thead><tr>
                        <th>Pompier</th><th>Formation</th><th>Organisme</th>
                        <th>Obtention</th><th>Expiration</th><th>Statut</th>
                        <th style="text-align:center;">Actions</th>
                    </tr></thead>
                    <tbody>
                    <% for (Formation f : lesFormations) {
                        String statut = f.getStatut();
                        String badgeClass = "Valide".equals(statut) || "Permanent".equals(statut) ? "badge-green"
                                         : "Expiré".equals(statut) ? "badge-red" : "badge-orange";
                    %>
                    <tr class="row-item" data-search="<%= (f.getUnPompier().getNom()+" "+f.getUnPompier().getPrenom()+" "+f.getLibelle()).toLowerCase() %>">
                        <td>
                            <div style="font-weight:600;"><%= f.getUnPompier().getNom() %> <%= f.getUnPompier().getPrenom() %></div>
                            <div style="font-size:12px;color:var(--text-muted);"><%= f.getUnPompier().getUnGrade() != null ? f.getUnPompier().getUnGrade().getLibelle() : "" %></div>
                        </td>
                        <td style="font-weight:500;"><%= f.getLibelle() %></td>
                        <td style="color:var(--text-secondary);"><%= f.getOrganisme() != null ? f.getOrganisme() : "—" %></td>
                        <td><%= f.getDateObtention() %></td>
                        <td><%= f.getDateExpiration() != null ? f.getDateExpiration() : "<span style='color:var(--text-muted);'>Permanent</span>" %></td>
                        <td><span class="badge <%= badgeClass %>"><%= statut %></span></td>
                        <td style="text-align:center;">
                            <% if ("admin".equals(session.getAttribute("roleUtilisateur"))) { %>
                            <a href="${pageContext.request.contextPath}/ServletFormation/modifier?id=<%= f.getId() %>" class="btn btn-ghost btn-sm"><i class="las la-edit"></i></a>
                            <button class="btn btn-danger btn-sm" onclick="confirmer(<%= f.getId() %>,'<%= f.getLibelle().replace("'","\\'") %>')">
                                <i class="las la-trash"></i>
                            </button>
                            <% } %>
                        </td>
                    </tr>
                    <% } %>
                    </tbody>
                </table>
                <% } else { %>
                <div class="empty-state"><i class="las la-graduation-cap"></i><h3>Aucune formation</h3>
                    <a href="${pageContext.request.contextPath}/ServletFormation/ajouter" class="btn btn-primary"><i class="las la-plus"></i> Ajouter</a></div>
                <% } %>
            </div>
        </div>
    </div>
</main>

<% if ("admin".equals(session.getAttribute("roleUtilisateur"))) { %>
<div id="modal" style="display:none;position:fixed;inset:0;background:rgba(0,0,0,0.5);z-index:1000;align-items:center;justify-content:center;">
    <div style="background:white;border-radius:var(--radius);padding:28px;max-width:400px;width:90%;box-shadow:var(--shadow-lg);">
        <h3 style="margin-bottom:10px;">Confirmer la suppression</h3>
        <p id="modalMsg" style="font-size:13px;color:var(--text-secondary);margin-bottom:20px;"></p>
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
    document.querySelectorAll('.row-item').forEach(r => r.style.display = r.dataset.search.includes(t) ? '' : 'none');
}
function confirmer(id, nom) {
    document.getElementById('modalMsg').textContent = `Supprimer la formation "${nom}" ?`;
    document.getElementById('modalBtn').href = `${ctx}/ServletFormation/supprimer?id=${id}`;
    document.getElementById('modal').style.display = 'flex';
}
document.getElementById('modal').addEventListener('click', e => { if (e.target===e.currentTarget) e.currentTarget.style.display='none'; });
const a = document.getElementById('alertMsg'); if(a) setTimeout(()=>a.style.display='none',4000);
</script>
</body></html>
