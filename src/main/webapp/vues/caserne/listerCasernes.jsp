<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="model.Caserne,java.util.ArrayList"%>
<jsp:include page="/vues/commun.jsp" />
<%
    ArrayList<Caserne> lesCasernes = (ArrayList<Caserne>) request.getAttribute("pLesCasernes");
    int total = (lesCasernes != null) ? lesCasernes.size() : 0;
    String success = request.getParameter("success");
%>
<main>
    <div class="page-header">
        <div class="page-header-inner">
            <div class="page-title-group">
                <h1><i class="las la-building"></i> Casernes</h1>
                <p><%= total %> caserne(s) enregistrée(s)</p>
            </div>
            <% if ("admin".equals(session.getAttribute("roleUtilisateur"))) { %>
            <a href="${pageContext.request.contextPath}/ServletCaserne/ajouter" class="btn btn-primary">
                <i class="las la-plus"></i> Ajouter une caserne
            </a>
            <% } %>
        </div>
    </div>

    <div class="page-content">
        <% if (success != null) { %>
        <div class="alert alert-success" id="alertMsg">
            <i class="las la-check-circle"></i>
            <%= "added".equals(success) ? "Caserne ajoutée." : "deleted".equals(success) ? "Caserne supprimée." : "Caserne mise à jour." %>
        </div>
        <% } %>

        <div class="card">
            <div class="card-header">
                <h2><i class="las la-list"></i> Liste des casernes</h2>
                <div class="search-input">
                    <i class="las la-search"></i>
                    <input type="text" id="searchInput" placeholder="Rechercher nom, ville..." oninput="filterTable()">
                </div>
            </div>
            <div class="table-wrap">
                <% if (lesCasernes != null && !lesCasernes.isEmpty()) { %>
                <table id="tableauCasernes">
                    <thead><tr>
                        <th>Caserne</th>
                        <th>Adresse</th>
                        <th>Ville</th>
                        <th>Effectif</th>
                        <th style="text-align:center;">Actions</th>
                    </tr></thead>
                    <tbody>
                    <% for (Caserne c : lesCasernes) { %>
                        <tr class="row-item"
                            data-nom="<%= c.getNom().toLowerCase() %>"
                            data-ville="<%= c.getVille() != null ? c.getVille().toLowerCase() : "" %>">
                            <td>
                                <div style="display:flex;align-items:center;gap:10px;">
                                    <div style="width:36px;height:36px;border-radius:50%;background:linear-gradient(135deg,var(--primary),#ff4d63);display:flex;align-items:center;justify-content:center;flex-shrink:0;">
                                        <i class="las la-building" style="color:white;font-size:17px;"></i>
                                    </div>
                                    <span style="font-weight:600;font-size:14px;"><%= c.getNom() %></span>
                                </div>
                            </td>
                            <td style="color:var(--text-secondary);">
                                <i class="las la-map-marker" style="color:var(--primary);margin-right:4px;"></i>
                                <%= c.getRue() != null ? c.getRue() : "—" %>
                            </td>
                            <td>
                                <span class="badge badge-blue"><%= c.getCopos() != null ? c.getCopos() : "" %> <%= c.getVille() != null ? c.getVille() : "—" %></span>
                            </td>
                            <td>
                                <% if (c.getLesPompiers() != null) { %>
                                <span style="display:flex;align-items:center;gap:5px;color:var(--text-secondary);">
                                    <i class="las la-users" style="color:var(--primary);"></i>
                                    <%= c.getLesPompiers().size() %> pompier(s)
                                </span>
                                <% } else { %>
                                <span class="badge badge-gray">—</span>
                                <% } %>
                            </td>
                            <td style="text-align:center;">
                                <div style="display:flex;gap:6px;justify-content:center;">
                                    <a href="${pageContext.request.contextPath}/ServletCaserne/consulter?idCaserne=<%= c.getId() %>" class="btn btn-ghost btn-sm"><i class="las la-eye"></i> Voir</a>
                                    <% if ("admin".equals(session.getAttribute("roleUtilisateur"))) { %>
                                    <a href="${pageContext.request.contextPath}/ServletCaserne/modifier?idCaserne=<%= c.getId() %>" class="btn btn-ghost btn-sm"><i class="las la-edit"></i></a>
                                    <button class="btn btn-danger btn-sm" onclick="confirmer(<%= c.getId() %>, '<%= c.getNom().replace("'", "\\'") %>')"><i class="las la-trash"></i></button>
                                    <% } %>
                                </div>
                            </td>
                        </tr>
                    <% } %>
                    </tbody>
                </table>
                <% } else { %>
                <div class="empty-state">
                    <i class="las la-building"></i>
                    <h3>Aucune caserne enregistrée</h3>
                    <p>Commencez par ajouter une nouvelle caserne.</p>
                    <a href="${pageContext.request.contextPath}/ServletCaserne/ajouter" class="btn btn-primary"><i class="las la-plus"></i> Ajouter</a>
                </div>
                <% } %>
            </div>
        </div>
    </div>
</main>

<% if ("admin".equals(session.getAttribute("roleUtilisateur"))) { %>
<div id="modalOverlay" style="display:none;position:fixed;inset:0;background:rgba(0,0,0,0.5);z-index:1000;align-items:center;justify-content:center;">
    <div style="background:white;border-radius:var(--radius);padding:28px;max-width:420px;width:90%;box-shadow:var(--shadow-lg);">
        <div style="display:flex;align-items:center;gap:14px;margin-bottom:16px;">
            <div style="width:48px;height:48px;border-radius:50%;background:rgba(218,0,27,0.1);display:flex;align-items:center;justify-content:center;flex-shrink:0;">
                <i class="las la-exclamation-triangle" style="color:var(--primary);font-size:24px;"></i>
            </div>
            <div>
                <h3 style="font-size:16px;font-weight:700;margin-bottom:4px;">Confirmer la suppression</h3>
                <p id="modalMsg" style="font-size:13px;color:var(--text-secondary);"></p>
            </div>
        </div>
        <div style="display:flex;gap:8px;justify-content:flex-end;">
            <button class="btn btn-secondary" onclick="fermerModal()">Annuler</button>
            <a id="modalConfirmBtn" href="#" class="btn btn-primary" style="background:var(--primary);">
                <i class="las la-trash"></i> Supprimer
            </a>
        </div>
    </div>
</div>
<% } %>

<script>
const ctx = '${pageContext.request.contextPath}';
function filterTable() {
    const t = document.getElementById('searchInput').value.toLowerCase();
    document.querySelectorAll('.row-item').forEach(r => {
        r.style.display = (r.dataset.nom.includes(t) || r.dataset.ville.includes(t)) ? '' : 'none';
    });
}
function confirmer(id, nom) {
    document.getElementById('modalMsg').textContent = `Voulez-vous vraiment supprimer la caserne ${nom} ?`;
    document.getElementById('modalConfirmBtn').href = `${ctx}/ServletCaserne/supprimer?id=${id}`;
    document.getElementById('modalOverlay').style.display = 'flex';
}
function fermerModal() {
    document.getElementById('modalOverlay').style.display = 'none';
}
document.getElementById('modalOverlay').addEventListener('click', e => { if(e.target===e.currentTarget) fermerModal(); });
const a = document.getElementById('alertMsg'); if(a) setTimeout(() => a.style.display='none', 4000);
</script>
</body></html>
