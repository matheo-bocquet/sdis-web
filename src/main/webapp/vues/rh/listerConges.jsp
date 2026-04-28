<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="model.Conge,java.util.ArrayList"%>
<jsp:include page="/vues/commun.jsp" />
<%
    ArrayList<Conge> lesConges = (ArrayList<Conge>) request.getAttribute("lesConges");
    int total = lesConges != null ? lesConges.size() : 0;
    String success = request.getParameter("success");
%>
<main>
    <div class="page-header">
        <div class="page-header-inner">
            <div class="page-title-group">
                <h1><i class="las la-calendar-minus"></i> Congés & Absences</h1>
                <p><%= total %> demande(s)</p>
            </div>
            <% if ("admin".equals(session.getAttribute("roleUtilisateur"))) { %>
            <a href="${pageContext.request.contextPath}/ServletConge/ajouter" class="btn btn-primary"><i class="las la-plus"></i> Nouvelle demande</a>
            <% } %>
        </div>
    </div>
    <div class="page-content">
        <% if (success != null) { %>
        <div class="alert alert-success" id="alertMsg"><i class="las la-check-circle"></i>
            <%= "added".equals(success) ? "Demande enregistrée." : "Demande supprimée." %>
        </div>
        <% } %>
        <div class="card">
            <div class="card-header">
                <h2><i class="las la-list"></i> Liste des congés</h2>
                <div class="search-input"><i class="las la-search"></i>
                    <input type="text" id="searchInput" placeholder="Rechercher..." oninput="filterTable()">
                </div>
            </div>
            <div class="table-wrap">
                <% if (lesConges != null && !lesConges.isEmpty()) { %>
                <table>
                    <thead><tr>
                        <th>Pompier</th><th>Type</th><th>Du</th><th>Au</th>
                        <th>Durée</th><th>Motif</th><th>Statut</th><th style="text-align:center;">Actions</th>
                    </tr></thead>
                    <tbody>
                    <% for (Conge cg : lesConges) {
                        String statut = cg.getStatut();
                        String bc = "Approuvé".equals(statut) ? "badge-green" : "En attente".equals(statut) ? "badge-orange" : "badge-red";
                    %>
                    <tr class="row-item" data-search="<%= (cg.getUnPompier().getNom()+" "+cg.getUnPompier().getPrenom()+" "+statut).toLowerCase() %>">
                        <td>
                            <div style="font-weight:600;"><%= cg.getUnPompier().getNom() %> <%= cg.getUnPompier().getPrenom() %></div>
                            <div style="font-size:12px;color:var(--text-muted);"><%= cg.getUnPompier().getUneCaserne() != null ? cg.getUnPompier().getUneCaserne().getNom() : "" %></div>
                        </td>
                        <td><span class="badge badge-blue"><%= cg.getTypeConge() %></span></td>
                        <td><%= cg.getDateDebut() %></td>
                        <td><%= cg.getDateFin() %></td>
                        <td><span class="badge badge-gray"><%= cg.getDureeJours() %>j</span></td>
                        <td style="color:var(--text-secondary);font-size:12px;max-width:150px;"><%= cg.getMotif() != null ? cg.getMotif() : "—" %></td>
                        <td>
                            <% if ("admin".equals(session.getAttribute("roleUtilisateur"))) { %>
                            <select class="statut-select" onchange="changerStatut(<%= cg.getId() %>,this.value)"
                                style="border:1px solid var(--border);border-radius:var(--radius-sm);padding:3px 8px;font-size:12px;background:var(--bg);">
                                <option <%= "En attente".equals(statut) ? "selected" : "" %>>En attente</option>
                                <option <%= "Approuvé".equals(statut) ? "selected" : "" %>>Approuvé</option>
                                <option <%= "Refusé".equals(statut) ? "selected" : "" %>>Refusé</option>
                            </select>
                            <% } else { %>
                            <span class="badge <%= bc %>"><%= statut %></span>
                            <% } %>
                        </td>
                        <td style="text-align:center;">
                            <% if ("admin".equals(session.getAttribute("roleUtilisateur"))) { %>
                            <a href="${pageContext.request.contextPath}/ServletConge/modifier?id=<%= cg.getId() %>" class="btn btn-ghost btn-sm"><i class="las la-edit"></i></a>
                            <button class="btn btn-danger btn-sm" onclick="confirmer(<%= cg.getId() %>)"><i class="las la-trash"></i></button>
                            <% } %>
                        </td>
                    </tr>
                    <% } %>
                    </tbody>
                </table>
                <% } else { %>
                <div class="empty-state"><i class="las la-calendar-minus"></i><h3>Aucun congé</h3>
                    <a href="${pageContext.request.contextPath}/ServletConge/ajouter" class="btn btn-primary"><i class="las la-plus"></i> Nouvelle demande</a></div>
                <% } %>
            </div>
        </div>
    </div>
</main>
<% if ("admin".equals(session.getAttribute("roleUtilisateur"))) { %>
<div id="modal" style="display:none;position:fixed;inset:0;background:rgba(0,0,0,0.5);z-index:1000;align-items:center;justify-content:center;">
    <div style="background:white;border-radius:var(--radius);padding:28px;max-width:380px;width:90%;">
        <h3 style="margin-bottom:10px;">Confirmer la suppression</h3>
        <p style="font-size:13px;color:var(--text-secondary);margin-bottom:20px;">Voulez-vous supprimer cette demande ?</p>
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
    document.getElementById('modalBtn').href = `${ctx}/ServletConge/supprimer?id=${id}`;
    document.getElementById('modal').style.display = 'flex';
}
function changerStatut(id, statut) {
    window.location.href = `${ctx}/ServletConge/statut?id=${id}&statut=${encodeURIComponent(statut)}`;
}
document.getElementById('modal').addEventListener('click', e => { if(e.target===e.currentTarget) e.currentTarget.style.display='none'; });
const a = document.getElementById('alertMsg'); if(a) setTimeout(()=>a.style.display='none',4000);
</script>
</body></html>
