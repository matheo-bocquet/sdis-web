<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="model.TypeVehicule,java.util.ArrayList"%>
<jsp:include page="/vues/commun.jsp" />
<%
    ArrayList<TypeVehicule> lesTypeVehicules = (ArrayList<TypeVehicule>) request.getAttribute("tLesTypeVehicules");
    int total = (lesTypeVehicules != null) ? lesTypeVehicules.size() : 0;
%>
<main>
    <div class="page-header">
        <div class="page-header-inner">
            <div class="page-title-group">
                <h1><i class="las la-tags"></i> Types de véhicule</h1>
                <p><%= total %> type(s) enregistré(s)</p>
            </div>
            <% if ("admin".equals(session.getAttribute("roleUtilisateur"))) { %>
            <a href="${pageContext.request.contextPath}/ServletTypeVehicule/ajouter" class="btn btn-primary"><i class="las la-plus"></i> Ajouter</a>
            <% } %>
        </div>
    </div>
    <div class="page-content">
        <div class="card">
            <div class="card-header">
                <h2><i class="las la-list"></i> Liste des types de véhicule</h2>
                <div class="search-input">
                    <i class="las la-search"></i>
                    <input type="text" id="searchInput" placeholder="Rechercher..." oninput="filterTable()">
                </div>
            </div>
            <div class="table-wrap">
                <% if (lesTypeVehicules != null && !lesTypeVehicules.isEmpty()) { %>
                <table>
                    <thead><tr>
                        <th>Nom</th>
                        <th>Caractéristique</th>
                        <th style="text-align:center;">Actions</th>
                    </tr></thead>
                    <tbody>
                    <% for (TypeVehicule t : lesTypeVehicules) { %>
                        <tr class="row-item"
                            data-nom="<%= t.getNom().toLowerCase() %>"
                            data-carac="<%= t.getCaracteristique() != null ? t.getCaracteristique().toLowerCase() : "" %>">
                            <td>
                                <div style="display:flex;align-items:center;gap:10px;">
                                    <div style="width:36px;height:36px;border-radius:50%;background:linear-gradient(135deg,var(--primary),#ff4d63);display:flex;align-items:center;justify-content:center;flex-shrink:0;">
                                        <i class="las la-tags" style="color:white;font-size:17px;"></i>
                                    </div>
                                    <span style="font-weight:600;font-size:14px;"><%= t.getNom() %></span>
                                </div>
                            </td>
                            <td style="color:var(--text-secondary);"><%= t.getCaracteristique() != null ? t.getCaracteristique() : "—" %></td>
                            <td style="text-align:center;">
                                <a href="${pageContext.request.contextPath}/ServletTypeVehicule/consulter?idTypeVehicule=<%= t.getId() %>" class="btn btn-ghost btn-sm">
                                    <i class="las la-eye"></i> Consulter
                                </a>
                                <% if ("admin".equals(session.getAttribute("roleUtilisateur"))) { %>
                                <a href="${pageContext.request.contextPath}/ServletTypeVehicule/modifier?idTypeVehicule=<%= t.getId() %>" class="btn btn-ghost btn-sm"><i class="las la-edit"></i></a>
                                <% } %>
                            </td>
                        </tr>
                    <% } %>
                    </tbody>
                </table>
                <% } else { %>
                <div class="empty-state">
                    <i class="las la-tags"></i>
                    <h3>Aucun type de véhicule enregistré</h3>
                    <p>Aucun type de véhicule n'a été trouvé.</p>
                </div>
                <% } %>
            </div>
        </div>
    </div>
</main>
<script>
function filterTable() {
    const t = document.getElementById('searchInput').value.toLowerCase();
    document.querySelectorAll('.row-item').forEach(r => {
        r.style.display = (r.dataset.nom.includes(t) || r.dataset.carac.includes(t)) ? '' : 'none';
    });
}
</script>
</body></html>
