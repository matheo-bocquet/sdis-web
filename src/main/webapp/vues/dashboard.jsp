<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.Map,java.util.LinkedHashMap"%>
<jsp:include page="/vues/commun.jsp" />
<script src="https://cdn.jsdelivr.net/npm/chart.js@4.4.0/dist/chart.umd.min.js"></script>

<main>
    <div class="page-header">
        <div class="page-header-inner">
            <div class="page-title-group">
                <h1><i class="las la-tachometer-alt"></i> Tableau de bord</h1>
                <p>Vue d'ensemble des ressources du SDIS Calvados</p>
            </div>
        </div>
    </div>

    <div class="page-content">
        <%
            int nbP  = request.getAttribute("nbPompiers")          != null ? (Integer)request.getAttribute("nbPompiers")          : 0;
            int nbC  = request.getAttribute("nbCasernes")          != null ? (Integer)request.getAttribute("nbCasernes")          : 0;
            int nbV  = request.getAttribute("nbVehicules")         != null ? (Integer)request.getAttribute("nbVehicules")         : 0;
            int nbI  = request.getAttribute("nbInterventions")     != null ? (Integer)request.getAttribute("nbInterventions")     : 0;
            int nbIM = request.getAttribute("nbInterventionsMois") != null ? (Integer)request.getAttribute("nbInterventionsMois") : 0;
            int pctMois      = nbI > 0 ? Math.min(100, nbIM * 100 / nbI) : 0;
            int pctVehicules = nbP > 0 ? Math.min(100, nbV * 100 / nbP) : 0;

            @SuppressWarnings("unchecked")
            Map<String,Integer> iParMois = (Map<String,Integer>) request.getAttribute("interventionsParMois");
            StringBuilder labelsJson  = new StringBuilder("[");
            StringBuilder datasetsJson = new StringBuilder("[");
            if (iParMois != null) {
                boolean first = true;
                for (Map.Entry<String,Integer> e : iParMois.entrySet()) {
                    if (!first) { labelsJson.append(","); datasetsJson.append(","); }
                    labelsJson.append("\"").append(e.getKey()).append("\"");
                    datasetsJson.append(e.getValue());
                    first = false;
                }
            }
            labelsJson.append("]");
            datasetsJson.append("]");
        %>

        <!-- Stat cards -->
        <div class="stats-row">
            <a href="${pageContext.request.contextPath}/ServletPompier/lister" style="text-decoration:none;">
                <div class="stat-card">
                    <div class="stat-icon"><i class="las la-users"></i></div>
                    <div class="stat-info">
                        <div class="stat-value"><%= nbP %></div>
                        <div class="stat-label">Pompiers</div>
                    </div>
                </div>
            </a>
            <a href="${pageContext.request.contextPath}/ServletCaserne/lister" style="text-decoration:none;">
                <div class="stat-card">
                    <div class="stat-icon blue"><i class="las la-building"></i></div>
                    <div class="stat-info">
                        <div class="stat-value"><%= nbC %></div>
                        <div class="stat-label">Casernes</div>
                    </div>
                </div>
            </a>
            <a href="${pageContext.request.contextPath}/ServletVehicule/lister" style="text-decoration:none;">
                <div class="stat-card">
                    <div class="stat-icon orange"><i class="las la-truck"></i></div>
                    <div class="stat-info">
                        <div class="stat-value"><%= nbV %></div>
                        <div class="stat-label">Véhicules</div>
                    </div>
                </div>
            </a>
            <a href="${pageContext.request.contextPath}/ServletIntervention/lister" style="text-decoration:none;">
                <div class="stat-card">
                    <div class="stat-icon green"><i class="las la-ambulance"></i></div>
                    <div class="stat-info">
                        <div class="stat-value"><%= nbI %></div>
                        <div class="stat-label">Interventions</div>
                    </div>
                </div>
            </a>
        </div>

        <div style="display:grid;grid-template-columns:2fr 1fr;gap:16px;margin-bottom:16px;" class="dash-grid">

            <!-- Graphique interventions par mois -->
            <div class="card">
                <div class="card-header">
                    <h2><i class="las la-chart-bar"></i> Interventions par mois</h2>
                    <span class="badge badge-gray">12 derniers mois</span>
                </div>
                <div class="card-body" style="padding:16px;">
                    <canvas id="chartInterventions" height="120"></canvas>
                </div>
            </div>

            <!-- Ce mois-ci -->
            <div class="card">
                <div class="card-header">
                    <h2><i class="las la-fire"></i> Ce mois-ci</h2>
                </div>
                <div class="card-body" style="text-align:center;padding:30px 20px;">
                    <div style="font-size:64px;font-weight:800;color:var(--primary);line-height:1;"><%= nbIM %></div>
                    <div style="font-size:13px;color:var(--text-secondary);margin-top:8px;">interventions ce mois</div>
                    <div style="margin-top:20px;background:var(--border);border-radius:4px;height:8px;overflow:hidden;">
                        <div style="background:var(--primary);height:100%;border-radius:4px;width:<%= pctMois %>%;transition:width 0.8s ease;"></div>
                    </div>
                    <div style="font-size:11px;color:var(--text-muted);margin-top:6px;"><%= pctMois %>% du total</div>
                </div>
            </div>
        </div>

        <div style="display:grid;grid-template-columns:repeat(auto-fit,minmax(280px,1fr));gap:16px;">

            <!-- Accès rapide -->
            <div class="card">
                <div class="card-header">
                    <h2><i class="las la-link"></i> Accès rapide</h2>
                </div>
                <div class="card-body" style="display:flex;flex-direction:column;gap:8px;">
                    <a href="${pageContext.request.contextPath}/ServletPompier/ajouter" class="btn btn-primary" style="justify-content:flex-start;">
                        <i class="las la-user-plus"></i> Ajouter un pompier
                    </a>
                    <a href="${pageContext.request.contextPath}/ServletVehicule/ajouter" class="btn btn-secondary" style="justify-content:flex-start;">
                        <i class="las la-plus"></i> Ajouter un véhicule
                    </a>
                    <a href="${pageContext.request.contextPath}/carte" class="btn btn-secondary" style="justify-content:flex-start;">
                        <i class="las la-map-marked-alt"></i> Voir la carte
                    </a>
                    <a href="${pageContext.request.contextPath}/ServletIntervention/lister" class="btn btn-secondary" style="justify-content:flex-start;">
                        <i class="las la-ambulance"></i> Voir les interventions
                    </a>
                </div>
            </div>

            <!-- Répartition -->
            <div class="card">
                <div class="card-header">
                    <h2><i class="las la-chart-pie"></i> Répartition</h2>
                </div>
                <div class="card-body">
                    <div style="margin-bottom:18px;">
                        <div style="display:flex;justify-content:space-between;margin-bottom:5px;">
                            <span style="font-size:13px;color:var(--text-secondary);">Interventions ce mois / total</span>
                            <span style="font-size:13px;font-weight:600;"><%= nbIM %> / <%= nbI %></span>
                        </div>
                        <div style="background:var(--border);border-radius:4px;height:8px;overflow:hidden;">
                            <div style="background:var(--primary);height:100%;border-radius:4px;width:<%= pctMois %>%;"></div>
                        </div>
                        <div style="font-size:11px;color:var(--text-muted);margin-top:4px;"><%= pctMois %>% des interventions totales</div>
                    </div>
                    <div>
                        <div style="display:flex;justify-content:space-between;margin-bottom:5px;">
                            <span style="font-size:13px;color:var(--text-secondary);">Véhicules / pompiers</span>
                            <span style="font-size:13px;font-weight:600;"><%= nbV %> / <%= nbP %></span>
                        </div>
                        <div style="background:var(--border);border-radius:4px;height:8px;overflow:hidden;">
                            <div style="background:#3b82f6;height:100%;border-radius:4px;width:<%= pctVehicules %>%;"></div>
                        </div>
                        <div style="font-size:11px;color:var(--text-muted);margin-top:4px;"><%= pctVehicules %> véhicule(s) pour 100 pompiers</div>
                    </div>
                </div>
            </div>

        </div>
    </div>
</main>

<script>
const ctx = document.getElementById('chartInterventions').getContext('2d');
new Chart(ctx, {
    type: 'bar',
    data: {
        labels: <%= labelsJson %>,
        datasets: [{
            label: 'Interventions',
            data: <%= datasetsJson %>,
            backgroundColor: 'rgba(218,0,27,0.15)',
            borderColor: '#DA001B',
            borderWidth: 2,
            borderRadius: 6,
            borderSkipped: false,
        }]
    },
    options: {
        responsive: true,
        plugins: {
            legend: { display: false },
            tooltip: {
                callbacks: {
                    label: ctx => ` ${ctx.parsed.y} intervention(s)`
                }
            }
        },
        scales: {
            y: {
                beginAtZero: true,
                ticks: { stepSize: 1, color: '#9ca3af', font: { size: 11 } },
                grid: { color: '#f0f0f0' }
            },
            x: {
                ticks: { color: '#9ca3af', font: { size: 11 } },
                grid: { display: false }
            }
        }
    }
});
</script>

<style>
@media (max-width: 900px) {
    .dash-grid { grid-template-columns: 1fr !important; }
}
</style>
</body>
</html>
