<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="model.Pompier,java.util.ArrayList"%>
<jsp:include page="/vues/commun.jsp" />
<%
    ArrayList<Pompier> lesPompiers = (ArrayList<Pompier>) request.getAttribute("pLesPompiers");
    int total = (lesPompiers != null) ? lesPompiers.size() : 0;
    String success = request.getParameter("success");
%>
<main>
    <div class="page-header">
        <div class="page-header-inner">
            <div class="page-title-group">
                <h1><i class="las la-users"></i> Pompiers</h1>
                <p><%= total %> sapeur(s)-pompier(s) enregistré(s)</p>
            </div>
            <div style="display:flex;gap:8px;flex-wrap:wrap;">
                <button onclick="exportPDF()" class="btn btn-secondary">
                    <i class="las la-file-pdf"></i> Exporter PDF
                </button>
                <% if ("admin".equals(session.getAttribute("roleUtilisateur"))) { %>
                <a href="${pageContext.request.contextPath}/ServletPompier/ajouter" class="btn btn-primary">
                    <i class="las la-user-plus"></i> Ajouter un pompier
                </a>
                <% } %>
            </div>
        </div>
    </div>

    <div class="page-content">
        <% if ("deleted".equals(success)) { %>
        <div class="alert alert-success" id="alertSuccess">
            <i class="las la-check-circle"></i> Pompier supprimé avec succès.
        </div>
        <% } %>

        <div class="card" id="printArea">
            <div class="card-header">
                <h2><i class="las la-list"></i> Liste du personnel</h2>
                <div class="search-input">
                    <i class="las la-search"></i>
                    <input type="text" id="searchInput" placeholder="Rechercher nom, caserne..." oninput="filterTable()">
                </div>
            </div>
            <div class="table-wrap">
                <% if (lesPompiers != null && !lesPompiers.isEmpty()) { %>
                <table id="tableauPompiers">
                    <thead><tr>
                        <th onclick="sortTable(0)" style="cursor:pointer;">Nom &amp; Prénom <i class="las la-sort"></i></th>
                        <th onclick="sortTable(1)" style="cursor:pointer;">Grade <i class="las la-sort"></i></th>
                        <th onclick="sortTable(2)" style="cursor:pointer;">Caserne <i class="las la-sort"></i></th>
                        <th style="text-align:center;">Actions</th>
                    </tr></thead>
                    <tbody>
                    <% for (Pompier p : lesPompiers) { %>
                        <tr class="row-item"
                            data-name="<%= (p.getNom() + " " + p.getPrenom()).toLowerCase() %>"
                            data-caserne="<%= p.getUneCaserne() != null ? p.getUneCaserne().getNom().toLowerCase() : "" %>">
                            <td>
                                <div style="display:flex;align-items:center;gap:10px;">
                                    <div style="width:36px;height:36px;border-radius:50%;background:linear-gradient(135deg,var(--primary),#ff4d63);display:flex;align-items:center;justify-content:center;flex-shrink:0;">
                                        <i class="las la-user" style="color:white;font-size:17px;"></i>
                                    </div>
                                    <div style="font-weight:600;font-size:14px;"><%= p.getNom() %> <%= p.getPrenom() %></div>
                                </div>
                            </td>
                            <td>
                                <% if (p.getUnGrade() != null) { %>
                                    <span class="badge badge-red"><%= p.getUnGrade().getLibelle() %></span>
                                <% } else { %><span class="badge badge-gray">—</span><% } %>
                            </td>
                            <td>
                                <% if (p.getUneCaserne() != null) { %>
                                <span style="display:flex;align-items:center;gap:5px;color:var(--text-secondary);">
                                    <i class="las la-building" style="color:var(--primary);"></i>
                                    <%= p.getUneCaserne().getNom() %>
                                </span>
                                <% } %>
                            </td>
                            <td style="text-align:center;">
                                <div style="display:flex;gap:6px;justify-content:center;">
                                    <a href="${pageContext.request.contextPath}/ServletPompier/consulter?idPompier=<%= p.getId() %>" class="btn btn-ghost btn-sm"><i class="las la-eye"></i> Voir</a>
                                    <% if ("admin".equals(session.getAttribute("roleUtilisateur"))) { %>
                                    <a href="${pageContext.request.contextPath}/ServletPompier/modifier?idPompier=<%= p.getId() %>" class="btn btn-ghost btn-sm"><i class="las la-edit"></i></a>
                                    <button class="btn btn-danger btn-sm" onclick="confirmerSuppression(<%= p.getId() %>, '<%= p.getNom() %> <%= p.getPrenom() %>')"><i class="las la-trash"></i></button>
                                    <% } %>
                                </div>
                            </td>
                        </tr>
                    <% } %>
                    </tbody>
                </table>
                <% } else { %>
                <div class="empty-state">
                    <i class="las la-user-slash"></i>
                    <h3>Aucun pompier enregistré</h3>
                    <p>Commencez par ajouter un nouveau pompier.</p>
                    <a href="${pageContext.request.contextPath}/ServletPompier/ajouter" class="btn btn-primary"><i class="las la-user-plus"></i> Ajouter</a>
                </div>
                <% } %>
            </div>
        </div>
    </div>
</main>

<!-- Modal confirmation suppression -->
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
function filterTable() {
    const t = document.getElementById('searchInput').value.toLowerCase();
    document.querySelectorAll('.row-item').forEach(r => {
        r.style.display = (r.dataset.name.includes(t) || r.dataset.caserne.includes(t)) ? '' : 'none';
    });
}

function confirmerSuppression(id, nom) {
    document.getElementById('modalMsg').textContent = `Voulez-vous vraiment supprimer ${nom} ?`;
    document.getElementById('modalConfirmBtn').href = `${pageContext.request.contextPath}/ServletPompier/supprimer?idPompier=${id}`;
    const overlay = document.getElementById('modalOverlay');
    overlay.style.display = 'flex';
}

function fermerModal() {
    document.getElementById('modalOverlay').style.display = 'none';
}

document.getElementById('modalOverlay').addEventListener('click', function(e) {
    if (e.target === this) fermerModal();
});

let sortDir = {};
function sortTable(col) {
    const tbody = document.querySelector('#tableauPompiers tbody');
    const rows  = Array.from(tbody.querySelectorAll('tr'));
    sortDir[col] = !sortDir[col];
    rows.sort((a, b) => {
        const va = a.cells[col].innerText.trim().toLowerCase();
        const vb = b.cells[col].innerText.trim().toLowerCase();
        return sortDir[col] ? va.localeCompare(vb) : vb.localeCompare(va);
    });
    rows.forEach(r => tbody.appendChild(r));
}

function exportPDF() {
    window.print();
}

// Auto-hide success alert
const alert = document.getElementById('alertSuccess');
if (alert) setTimeout(() => alert.style.display = 'none', 4000);
</script>

<style>
@media print {
    .sidebar, header, .page-header .btn, .search-input, td:last-child, .btn { display: none !important; }
    .main-content { margin-left: 0 !important; }
    .card { box-shadow: none !important; border: 1px solid #ddd !important; }
    body { background: white !important; }
}
</style>
</body></html>
