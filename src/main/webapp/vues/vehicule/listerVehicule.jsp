<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="model.Vehicule,java.util.ArrayList"%>
<jsp:include page="/vues/commun.jsp" />
<%
    ArrayList<Vehicule> lesVehicules = (ArrayList<Vehicule>) request.getAttribute("vLesVehicules");
    int total = (lesVehicules != null) ? lesVehicules.size() : 0;
    String success = request.getParameter("success");
%>
<main>
    <div class="page-header">
        <div class="page-header-inner">
            <div class="page-title-group">
                <h1><i class="las la-truck"></i> Véhicules</h1>
                <p><%= total %> véhicule(s) enregistré(s)</p>
            </div>
            <div style="display:flex;gap:8px;flex-wrap:wrap;">
                <button onclick="window.print()" class="btn btn-secondary">
                    <i class="las la-file-pdf"></i> Exporter PDF
                </button>
                <% if ("admin".equals(session.getAttribute("roleUtilisateur"))) { %>
                <a href="${pageContext.request.contextPath}/ServletVehicule/ajouter" class="btn btn-primary">
                    <i class="las la-plus"></i> Ajouter un véhicule
                </a>
                <% } %>
            </div>
        </div>
    </div>
    <div class="page-content">
        <% if ("deleted".equals(success)) { %>
        <div class="alert alert-success" id="alertSuccess">
            <i class="las la-check-circle"></i> Véhicule supprimé avec succès.
        </div>
        <% } %>

        <div class="card">
            <div class="card-header">
                <h2><i class="las la-list"></i> Liste des véhicules</h2>
                <div class="search-input">
                    <i class="las la-search"></i>
                    <input type="text" id="searchInput" placeholder="Rechercher immat., type..." oninput="filterTable()">
                </div>
            </div>
            <div class="table-wrap">
                <% if (lesVehicules != null && !lesVehicules.isEmpty()) { %>
                <table id="tableauVehicules">
                    <thead><tr>
                        <th onclick="sortTable(0)" style="cursor:pointer;">Immatriculation <i class="las la-sort"></i></th>
                        <th onclick="sortTable(1)" style="cursor:pointer;">Type <i class="las la-sort"></i></th>
                        <th onclick="sortTable(2)" style="cursor:pointer;">Date d'origine <i class="las la-sort"></i></th>
                        <th onclick="sortTable(3)" style="cursor:pointer;">Date de révision <i class="las la-sort"></i></th>
                        <th style="text-align:center;">Actions</th>
                    </tr></thead>
                    <tbody>
                    <% for (Vehicule v : lesVehicules) { %>
                        <tr class="row-item"
                            data-immat="<%= v.getImmat().toLowerCase() %>"
                            data-type="<%= v.getTypeVehicule() != null ? v.getTypeVehicule().getNom().toLowerCase() : "" %>">
                            <td>
                                <div style="display:flex;align-items:center;gap:10px;">
                                    <div style="width:36px;height:36px;border-radius:50%;background:linear-gradient(135deg,#3b82f6,#60a5fa);display:flex;align-items:center;justify-content:center;flex-shrink:0;">
                                        <i class="las la-truck" style="color:white;font-size:17px;"></i>
                                    </div>
                                    <span style="font-weight:600;font-size:14px;"><%= v.getImmat() %></span>
                                </div>
                            </td>
                            <td>
                                <% if (v.getTypeVehicule() != null) { %>
                                    <span class="badge badge-blue"><%= v.getTypeVehicule().getNom() %></span>
                                <% } else { %>
                                    <span class="badge badge-gray">—</span>
                                <% } %>
                            </td>
                            <td style="color:var(--text-secondary);"><%= v.getDateOrigine() != null ? v.getDateOrigine() : "—" %></td>
                            <td style="color:var(--text-secondary);"><%= v.getDateRevision() != null ? v.getDateRevision() : "—" %></td>
                            <td style="text-align:center;">
                                <div style="display:flex;gap:6px;justify-content:center;">
                                    <a href="${pageContext.request.contextPath}/ServletVehicule/consulter?idVehicule=<%= v.getId() %>" class="btn btn-ghost btn-sm"><i class="las la-eye"></i> Voir</a>
                                    <% if ("admin".equals(session.getAttribute("roleUtilisateur"))) { %>
                                    <a href="${pageContext.request.contextPath}/ServletVehicule/modifier?idVehicule=<%= v.getId() %>" class="btn btn-ghost btn-sm"><i class="las la-edit"></i></a>
                                    <button class="btn btn-danger btn-sm" onclick="confirmerSuppression(<%= v.getId() %>, '<%= v.getImmat() %>')"><i class="las la-trash"></i></button>
                                    <% } %>
                                </div>
                            </td>
                        </tr>
                    <% } %>
                    </tbody>
                </table>
                <% } else { %>
                <div class="empty-state">
                    <i class="las la-truck-slash"></i>
                    <h3>Aucun véhicule enregistré</h3>
                    <p>Commencez par ajouter un nouveau véhicule.</p>
                    <a href="${pageContext.request.contextPath}/ServletVehicule/ajouter" class="btn btn-primary"><i class="las la-plus"></i> Ajouter</a>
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
        r.style.display = (r.dataset.immat.includes(t) || r.dataset.type.includes(t)) ? '' : 'none';
    });
}

function confirmerSuppression(id, immat) {
    document.getElementById('modalMsg').textContent = `Voulez-vous vraiment supprimer le véhicule ${immat} ?`;
    document.getElementById('modalConfirmBtn').href = `${pageContext.request.contextPath}/ServletVehicule/supprimer?idVehicule=${id}`;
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
    const tbody = document.querySelector('#tableauVehicules tbody');
    const rows  = Array.from(tbody.querySelectorAll('tr'));
    sortDir[col] = !sortDir[col];
    rows.sort((a, b) => {
        const va = a.cells[col].innerText.trim().toLowerCase();
        const vb = b.cells[col].innerText.trim().toLowerCase();
        return sortDir[col] ? va.localeCompare(vb) : vb.localeCompare(va);
    });
    rows.forEach(r => tbody.appendChild(r));
}

const alert = document.getElementById('alertSuccess');
if (alert) setTimeout(() => alert.style.display = 'none', 4000);
</script>

<style>
@media print {
    .sidebar, header, .page-header .btn, button, .search-input, td:last-child { display: none !important; }
    .main-content { margin-left: 0 !important; }
    .card { box-shadow: none !important; border: 1px solid #ddd !important; }
    body { background: white !important; }
}
</style>
</body></html>
