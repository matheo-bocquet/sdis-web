<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="model.Garde,java.util.ArrayList"%>
<jsp:include page="/vues/commun.jsp" />
<%
    ArrayList<Garde> lesGardes = (ArrayList<Garde>) request.getAttribute("lesGardes");
    ArrayList<Garde> gardesSemaine = (ArrayList<Garde>) request.getAttribute("gardesSemaine");
    int total = lesGardes != null ? lesGardes.size() : 0;
    int semaine = gardesSemaine != null ? gardesSemaine.size() : 0;
    String success = request.getParameter("success");
%>
<main>
    <div class="page-header">
        <div class="page-header-inner">
            <div class="page-title-group">
                <h1><i class="las la-calendar-alt"></i> Planning des gardes</h1>
                <p><%= total %> garde(s) enregistrée(s)</p>
            </div>
            <% if ("admin".equals(session.getAttribute("roleUtilisateur"))) { %>
            <a href="${pageContext.request.contextPath}/ServletPlanning/ajouter" class="btn btn-primary"><i class="las la-plus"></i> Ajouter</a>
            <% } %>
        </div>
    </div>
    <div class="page-content">
        <% if (success != null) { %>
        <div class="alert alert-success" id="alertMsg"><i class="las la-check-circle"></i>
            <%= "added".equals(success) ? "Garde planifiée." : "Garde supprimée." %>
        </div>
        <% } %>

        <div class="stats-row" style="grid-template-columns:repeat(2,1fr);margin-bottom:20px;">
            <div class="stat-card"><div class="stat-icon"><i class="las la-calendar-alt"></i></div>
                <div class="stat-info"><div class="stat-value"><%= total %></div><div class="stat-label">Total gardes</div></div></div>
            <div class="stat-card"><div class="stat-icon green"><i class="las la-clock"></i></div>
                <div class="stat-info"><div class="stat-value"><%= semaine %></div><div class="stat-label">Cette semaine</div></div></div>
        </div>

        <% if (gardesSemaine != null && !gardesSemaine.isEmpty()) { %>
        <div class="card" style="margin-bottom:20px;">
            <div class="card-header"><h2><i class="las la-clock"></i> Gardes à venir (7 prochains jours)</h2></div>
            <div class="table-wrap">
                <table>
                    <thead><tr><th>Pompier</th><th>Type</th><th>Début</th><th>Fin</th><th>Note</th></tr></thead>
                    <tbody>
                    <% for (Garde g : gardesSemaine) { %>
                    <tr>
                        <td style="font-weight:600;"><%= g.getUnPompier().getNom() %> <%= g.getUnPompier().getPrenom() %></td>
                        <td><span class="badge badge-blue"><%= g.getTypeGarde() %></span></td>
                        <td><%= g.getDateDebut() %></td>
                        <td><%= g.getDateFin() %></td>
                        <td style="color:var(--text-secondary);font-size:12px;"><%= g.getNote() != null ? g.getNote() : "—" %></td>
                    </tr>
                    <% } %>
                    </tbody>
                </table>
            </div>
        </div>
        <% } %>

        <div class="card">
            <div class="card-header">
                <h2><i class="las la-list"></i> Toutes les gardes</h2>
                <div class="search-input"><i class="las la-search"></i>
                    <input type="text" id="searchInput" placeholder="Rechercher..." oninput="filterTable()">
                </div>
            </div>
            <div class="table-wrap">
                <% if (lesGardes != null && !lesGardes.isEmpty()) { %>
                <table>
                    <thead><tr>
                        <th>Pompier</th><th>Type</th><th>Début</th><th>Fin</th><th>Note</th>
                        <th style="text-align:center;">Actions</th>
                    </tr></thead>
                    <tbody>
                    <% for (Garde g : lesGardes) { %>
                    <tr class="row-item" data-search="<%= (g.getUnPompier().getNom()+" "+g.getUnPompier().getPrenom()+" "+g.getTypeGarde()).toLowerCase() %>">
                        <td>
                            <div style="font-weight:600;"><%= g.getUnPompier().getNom() %> <%= g.getUnPompier().getPrenom() %></div>
                            <div style="font-size:12px;color:var(--text-muted);"><%= g.getUnPompier().getUnGrade() != null ? g.getUnPompier().getUnGrade().getLibelle() : "" %></div>
                        </td>
                        <td><span class="badge badge-blue"><%= g.getTypeGarde() %></span></td>
                        <td><%= g.getDateDebut() %></td>
                        <td><%= g.getDateFin() %></td>
                        <td style="color:var(--text-secondary);font-size:12px;max-width:150px;"><%= g.getNote() != null ? g.getNote() : "—" %></td>
                        <td style="text-align:center;">
                            <% if ("admin".equals(session.getAttribute("roleUtilisateur"))) { %>
                            <a href="${pageContext.request.contextPath}/ServletPlanning/modifier?id=<%= g.getId() %>" class="btn btn-ghost btn-sm"><i class="las la-edit"></i></a>
                            <button class="btn btn-danger btn-sm" onclick="confirmer(<%= g.getId() %>)"><i class="las la-trash"></i></button>
                            <% } %>
                        </td>
                    </tr>
                    <% } %>
                    </tbody>
                </table>
                <% } else { %>
                <div class="empty-state"><i class="las la-calendar-alt"></i><h3>Aucune garde planifiée</h3>
                    <a href="${pageContext.request.contextPath}/ServletPlanning/ajouter" class="btn btn-primary"><i class="las la-plus"></i> Ajouter</a></div>
                <% } %>
            </div>
        </div>
    </div>
</main>

<% if ("admin".equals(session.getAttribute("roleUtilisateur"))) { %>
<div id="modal" style="display:none;position:fixed;inset:0;background:rgba(0,0,0,0.5);z-index:1000;align-items:center;justify-content:center;">
    <div style="background:white;border-radius:var(--radius);padding:28px;max-width:380px;width:90%;">
        <h3 style="margin-bottom:10px;">Confirmer la suppression</h3>
        <p style="font-size:13px;color:var(--text-secondary);margin-bottom:20px;">Voulez-vous supprimer cette garde ?</p>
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
    document.getElementById('modalBtn').href = `${ctx}/ServletPlanning/supprimer?id=${id}`;
    document.getElementById('modal').style.display = 'flex';
}
document.getElementById('modal').addEventListener('click', e => { if(e.target===e.currentTarget) e.currentTarget.style.display='none'; });
const a = document.getElementById('alertMsg'); if(a) setTimeout(()=>a.style.display='none',4000);
</script>
</body></html>
