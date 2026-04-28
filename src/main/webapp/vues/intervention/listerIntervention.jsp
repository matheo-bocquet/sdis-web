<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="model.Intervention,java.util.ArrayList"%>
<jsp:include page="/vues/commun.jsp" />
<%
    ArrayList<Intervention> lesInterventions = (ArrayList<Intervention>) request.getAttribute("iLesInterventions");
    int total = (lesInterventions != null) ? lesInterventions.size() : 0;
%>
<main>
    <div class="page-header">
        <div class="page-header-inner">
            <div class="page-title-group">
                <h1><i class="las la-ambulance"></i> Interventions</h1>
                <p><%= total %> intervention(s) enregistrée(s)</p>
            </div>
            <% if ("admin".equals(session.getAttribute("roleUtilisateur"))) { %>
            <a href="${pageContext.request.contextPath}/ServletIntervention/ajouter" class="btn btn-primary"><i class="las la-plus"></i> Ajouter</a>
            <% } %>
        </div>
    </div>
    <div class="page-content">
        <div class="card">
            <div class="card-header">
                <h2><i class="las la-list"></i> Liste des interventions</h2>
                <div class="search-input">
                    <i class="las la-search"></i>
                    <input type="text" id="searchInput" placeholder="Rechercher lieu, date..." oninput="filterTable()">
                </div>
            </div>
            <div class="table-wrap">
                <% if (lesInterventions != null && !lesInterventions.isEmpty()) { %>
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
                        <tr class="row-item"
                            data-lieu="<%= i.getLieu() != null ? i.getLieu().toLowerCase() : "" %>"
                            data-date="<%= i.getDate() != null ? i.getDate().toString().toLowerCase() : "" %>">
                            <td>
                                <div style="display:flex;align-items:center;gap:10px;">
                                    <div style="width:36px;height:36px;border-radius:50%;background:linear-gradient(135deg,var(--primary),#ff4d63);display:flex;align-items:center;justify-content:center;flex-shrink:0;">
                                        <i class="las la-fire" style="color:white;font-size:17px;"></i>
                                    </div>
                                    <span style="font-weight:600;font-size:14px;"><%= i.getLieu() %></span>
                                </div>
                            </td>
                            <td><span class="badge badge-gray"><%= i.getDate() %></span></td>
                            <td style="color:var(--text-secondary);"><%= i.getHeureAppel() %></td>
                            <td style="color:var(--text-secondary);"><%= i.getHeureArrivee() %></td>
                            <td><span class="badge badge-orange"><%= i.getDuree() %></span></td>
                            <td style="text-align:center;">
                                <div style="display:flex;gap:6px;justify-content:center;">
                                    <a href="${pageContext.request.contextPath}/ServletIntervention/consulter?idIntervention=<%= i.getId() %>" class="btn btn-ghost btn-sm"><i class="las la-eye"></i> Voir</a>
                                    <% if ("admin".equals(session.getAttribute("roleUtilisateur"))) { %>
                                    <a href="${pageContext.request.contextPath}/ServletIntervention/modifier?idIntervention=<%= i.getId() %>" class="btn btn-ghost btn-sm"><i class="las la-edit"></i></a>
                                    <button class="btn btn-danger btn-sm" onclick="confirmer(<%= i.getId() %>)"><i class="las la-trash"></i></button>
                                    <% } %>
                                </div>
                            </td>
                        </tr>
                    <% } %>
                    </tbody>
                </table>
                <% } else { %>
                <div class="empty-state">
                    <i class="las la-ambulance"></i>
                    <h3>Aucune intervention enregistrée</h3>
                    <p>Aucune intervention n'a été trouvée.</p>
                </div>
                <% } %>
            </div>
        </div>
    </div>
</main>
<% if ("admin".equals(session.getAttribute("roleUtilisateur"))) { %>
<div id="modal" style="display:none;position:fixed;inset:0;background:rgba(0,0,0,0.5);z-index:1000;align-items:center;justify-content:center;">
    <div style="background:white;border-radius:var(--radius);padding:28px;max-width:380px;width:90%;">
        <h3 style="margin-bottom:10px;">Confirmer la suppression</h3>
        <p style="font-size:13px;color:var(--text-secondary);margin-bottom:20px;">Supprimer cette intervention ?</p>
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
    document.querySelectorAll('.row-item').forEach(r => {
        r.style.display = (r.dataset.lieu.includes(t) || r.dataset.date.includes(t)) ? '' : 'none';
    });
}
function confirmer(id) {
    document.getElementById('modalBtn').href = `${ctx}/ServletIntervention/supprimer?id=${id}`;
    document.getElementById('modal').style.display = 'flex';
}
document.getElementById('modal').addEventListener('click', e => { if(e.target===e.currentTarget) e.currentTarget.style.display='none'; });
</script>
</body></html>
