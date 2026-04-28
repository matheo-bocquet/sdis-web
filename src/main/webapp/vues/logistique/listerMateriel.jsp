<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="model.Materiel,java.util.ArrayList"%>
<jsp:include page="/vues/commun.jsp" />
<%
    ArrayList<Materiel> lesMateriel = (ArrayList<Materiel>) request.getAttribute("lesMateriel");
    int total = lesMateriel != null ? lesMateriel.size() : 0;
    long stockBas = 0, peremption = 0;
    if (lesMateriel != null) for (Materiel m : lesMateriel) {
        if (m.isStockBas()) stockBas++;
        if (m.getAlertePeremption() != null) peremption++;
    }
    String success = request.getParameter("success");
%>
<main>
    <div class="page-header">
        <div class="page-header-inner">
            <div class="page-title-group">
                <h1><i class="las la-boxes"></i> Stock de matériel</h1>
                <p><%= total %> article(s)</p>
            </div>
            <% if ("admin".equals(session.getAttribute("roleUtilisateur"))) { %>
            <a href="${pageContext.request.contextPath}/ServletMateriel/ajouter" class="btn btn-primary"><i class="las la-plus"></i> Ajouter</a>
            <% } %>
        </div>
    </div>
    <div class="page-content">
        <% if (success != null) { %>
        <div class="alert alert-success" id="alertMsg"><i class="las la-check-circle"></i>
            <%= "added".equals(success) ? "Matériel ajouté." : "Matériel supprimé." %>
        </div>
        <% } %>

        <div class="stats-row" style="grid-template-columns:repeat(3,1fr);margin-bottom:20px;">
            <div class="stat-card"><div class="stat-icon green"><i class="las la-boxes"></i></div>
                <div class="stat-info"><div class="stat-value"><%= total %></div><div class="stat-label">Articles</div></div></div>
            <div class="stat-card"><div class="stat-icon orange"><i class="las la-exclamation-circle"></i></div>
                <div class="stat-info"><div class="stat-value"><%= stockBas %></div><div class="stat-label">Stock bas</div></div></div>
            <div class="stat-card"><div class="stat-icon"><i class="las la-calendar-times"></i></div>
                <div class="stat-info"><div class="stat-value"><%= peremption %></div><div class="stat-label">Alertes péremption</div></div></div>
        </div>

        <div class="card">
            <div class="card-header">
                <h2><i class="las la-list"></i> Inventaire</h2>
                <div class="search-input"><i class="las la-search"></i>
                    <input type="text" id="searchInput" placeholder="Rechercher..." oninput="filterTable()">
                </div>
            </div>
            <div class="table-wrap">
                <% if (lesMateriel != null && !lesMateriel.isEmpty()) { %>
                <table>
                    <thead><tr>
                        <th>Article</th><th>Catégorie</th><th>Caserne</th>
                        <th>Quantité</th><th>Min.</th><th>Vérification</th><th>Péremption</th><th>Statut</th>
                        <th style="text-align:center;">Actions</th>
                    </tr></thead>
                    <tbody>
                    <% for (Materiel m : lesMateriel) {
                        boolean bas = m.isStockBas();
                        String alerteP = m.getAlertePeremption();
                    %>
                    <tr class="row-item" data-search="<%= (m.getLibelle()+" "+m.getCategorie()+(m.getUneCaserne()!=null?m.getUneCaserne().getNom():"")).toLowerCase() %>">
                        <td style="font-weight:600;"><%= m.getLibelle() %></td>
                        <td><span class="badge badge-blue"><%= m.getCategorie() != null ? m.getCategorie() : "—" %></span></td>
                        <td style="font-size:12px;color:var(--text-secondary);"><%= m.getUneCaserne() != null ? m.getUneCaserne().getNom() : "—" %></td>
                        <td>
                            <span class="badge <%= bas ? "badge-red" : "badge-green" %>"><%= m.getQuantite() %></span>
                        </td>
                        <td style="font-size:12px;color:var(--text-muted);"><%= m.getQuantiteMin() %></td>
                        <td style="font-size:12px;"><%= m.getDateVerification() != null ? m.getDateVerification().toString() : "—" %></td>
                        <td style="font-size:12px;"><%= m.getDatePeremption() != null ? m.getDatePeremption().toString() : "—" %></td>
                        <td>
                            <% if (bas) { %><span class="badge badge-red">Stock bas</span>
                            <% } else if (alerteP != null) { %><span class="badge badge-orange"><%= alerteP %></span>
                            <% } else { %><span class="badge badge-green">OK</span><% } %>
                        </td>
                        <td style="text-align:center;">
                            <% if ("admin".equals(session.getAttribute("roleUtilisateur"))) { %>
                            <a href="${pageContext.request.contextPath}/ServletMateriel/modifier?id=<%= m.getId() %>" class="btn btn-ghost btn-sm"><i class="las la-edit"></i></a>
                            <button class="btn btn-danger btn-sm" onclick="confirmer(<%= m.getId() %>,'<%= m.getLibelle().replace("'","\\'") %>')"><i class="las la-trash"></i></button>
                            <% } %>
                        </td>
                    </tr>
                    <% } %>
                    </tbody>
                </table>
                <% } else { %>
                <div class="empty-state"><i class="las la-boxes"></i><h3>Aucun matériel enregistré</h3>
                    <a href="${pageContext.request.contextPath}/ServletMateriel/ajouter" class="btn btn-primary"><i class="las la-plus"></i> Ajouter</a></div>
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
    document.querySelectorAll('.row-item').forEach(r => r.style.display = r.dataset.search.includes(t)?'':'none');
}
function confirmer(id, nom) {
    document.getElementById('modalMsg').textContent = `Supprimer "${nom}" ?`;
    document.getElementById('modalBtn').href = `${ctx}/ServletMateriel/supprimer?id=${id}`;
    document.getElementById('modal').style.display = 'flex';
}
document.getElementById('modal').addEventListener('click', e => { if(e.target===e.currentTarget) e.currentTarget.style.display='none'; });
const a = document.getElementById('alertMsg'); if(a) setTimeout(()=>a.style.display='none',4000);
</script>
</body></html>
