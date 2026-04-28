<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="model.Situation,java.util.ArrayList"%>
<jsp:include page="/vues/commun.jsp" />
<%
    ArrayList<Situation> lesSituations = (ArrayList<Situation>) request.getAttribute("pLesSituations");
    int total = (lesSituations != null) ? lesSituations.size() : 0;
%>
<main>
    <div class="page-header">
        <div class="page-header-inner">
            <div class="page-title-group">
                <h1><i class="las la-fire"></i> Situations</h1>
                <p><%= total %> situation(s) enregistrée(s)</p>
            </div>
            <% if ("admin".equals(session.getAttribute("roleUtilisateur"))) { %>
            <a href="${pageContext.request.contextPath}/ServletSituation/ajouter" class="btn btn-primary"><i class="las la-plus"></i> Ajouter</a>
            <% } %>
        </div>
    </div>
    <div class="page-content">
        <div class="card">
            <div class="card-header">
                <h2><i class="las la-list"></i> Liste des situations</h2>
                <div class="search-input">
                    <i class="las la-search"></i>
                    <input type="text" id="searchInput" placeholder="Rechercher..." oninput="filterTable()">
                </div>
            </div>
            <div class="table-wrap">
                <% if (lesSituations != null && !lesSituations.isEmpty()) { %>
                <table>
                    <thead><tr>
                        <th>Libellé</th>
                        <th>Description</th>
                        <th style="text-align:center;">Actions</th>
                    </tr></thead>
                    <tbody>
                    <% for (Situation s : lesSituations) { %>
                        <tr class="row-item"
                            data-libelle="<%= s.getLibelle() != null ? s.getLibelle().toLowerCase() : "" %>"
                            data-desc="<%= s.getDescription() != null ? s.getDescription().toLowerCase() : "" %>">
                            <td>
                                <div style="display:flex;align-items:center;gap:10px;">
                                    <div style="width:36px;height:36px;border-radius:50%;background:linear-gradient(135deg,var(--primary),#ff4d63);display:flex;align-items:center;justify-content:center;flex-shrink:0;">
                                        <i class="las la-fire" style="color:white;font-size:17px;"></i>
                                    </div>
                                    <span style="font-weight:600;font-size:14px;"><%= s.getLibelle() %></span>
                                </div>
                            </td>
                            <td style="color:var(--text-secondary);max-width:400px;">
                                <em><%= s.getDescription() != null ? s.getDescription() : "—" %></em>
                            </td>
                            <td style="text-align:center;">
                                <div style="display:flex;gap:6px;justify-content:center;">
                                    <a href="${pageContext.request.contextPath}/ServletSituation/consulter?idSituation=<%= s.getId() %>" class="btn btn-ghost btn-sm"><i class="las la-eye"></i> Voir</a>
                                    <% if ("admin".equals(session.getAttribute("roleUtilisateur"))) { %>
                                    <a href="${pageContext.request.contextPath}/ServletSituation/modifier?idSituation=<%= s.getId() %>" class="btn btn-ghost btn-sm"><i class="las la-edit"></i></a>
                                    <button class="btn btn-danger btn-sm" onclick="confirmer(<%= s.getId() %>)"><i class="las la-trash"></i></button>
                                    <% } %>
                                </div>
                            </td>
                        </tr>
                    <% } %>
                    </tbody>
                </table>
                <% } else { %>
                <div class="empty-state">
                    <i class="las la-fire-alt"></i>
                    <h3>Aucune situation enregistrée</h3>
                    <p>Aucune situation n'a été trouvée.</p>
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
        <p style="font-size:13px;color:var(--text-secondary);margin-bottom:20px;">Supprimer cette situation ?</p>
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
        r.style.display = (r.dataset.libelle.includes(t) || r.dataset.desc.includes(t)) ? '' : 'none';
    });
}
function confirmer(id) {
    document.getElementById('modalBtn').href = `${ctx}/ServletSituation/supprimer?id=${id}`;
    document.getElementById('modal').style.display = 'flex';
}
document.getElementById('modal').addEventListener('click', e => { if(e.target===e.currentTarget) e.currentTarget.style.display='none'; });
</script>
</body></html>
