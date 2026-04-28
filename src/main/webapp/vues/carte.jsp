<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="model.Caserne,java.util.ArrayList,java.util.Map"%>
<jsp:include page="/vues/commun.jsp" />
<%
    ArrayList<Caserne> lesCasernes = (ArrayList<Caserne>) request.getAttribute("lesCasernes");
    @SuppressWarnings("unchecked")
    Map<Integer, double[]> coords = (Map<Integer, double[]>) request.getAttribute("coords");
%>
<link rel="stylesheet" href="https://unpkg.com/leaflet@1.9.4/dist/leaflet.css"/>
<script src="https://unpkg.com/leaflet@1.9.4/dist/leaflet.js"></script>
<style>
    #map { height: calc(100vh - 130px); width: 100%; border-radius: 0 0 var(--radius) var(--radius); }
    .popup-badge { display:inline-flex;align-items:center;gap:4px;padding:2px 8px;border-radius:20px;font-size:11px;font-weight:600;margin-right:4px; }
    .popup-red  { background:rgba(218,0,27,0.12);color:#DA001B; }
    .popup-blue { background:rgba(59,130,246,0.12);color:#3b82f6; }
</style>
<main>
    <div class="page-header">
        <div class="page-header-inner">
            <div class="page-title-group">
                <h1><i class="las la-map-marked-alt"></i> Carte des casernes</h1>
                <p><%= lesCasernes != null ? lesCasernes.size() : 0 %> caserne(s) — Calvados</p>
            </div>
        </div>
    </div>
    <div class="page-content" style="padding:0 28px 28px;">
        <div class="card" style="overflow:hidden;">
            <div id="map"></div>
        </div>
    </div>
</main>
<script>
const casernes = [
<%
if (lesCasernes != null) {
    for (int i = 0; i < lesCasernes.size(); i++) {
        Caserne c = lesCasernes.get(i);
        int nbP = c.getLesPompiers() != null ? c.getLesPompiers().size() : 0;
        int nbV = c.getLesVehicules() != null ? c.getLesVehicules().size() : 0;
        double[] coord = (coords != null && coords.containsKey(c.getId()))
                         ? coords.get(c.getId()) : new double[]{49.18, -0.36};
        String nom  = c.getNom() != null ? c.getNom().replace("\"","\\\"") : "";
        String rue  = c.getRue()  != null ? c.getRue().replace("\"","\\\"")  : "";
        String ville = c.getVille() != null ? c.getVille().replace("\"","\\\"") : "";
        String copos = c.getCopos() != null ? c.getCopos() : "";
%>
{id:<%= c.getId() %>,nom:"<%= nom %>",rue:"<%= rue %>",copos:"<%= copos %>",ville:"<%= ville %>",lat:<%= coord[0] %>,lng:<%= coord[1] %>,nbP:<%= nbP %>,nbV:<%= nbV %>}<%= i < lesCasernes.size()-1 ? "," : "" %>
<% } } %>
];

const ctx = '<%= request.getContextPath() %>';
const map = L.map('map').setView([49.18, -0.40], 9);
L.tileLayer('https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png',{
    attribution:'© <a href="https://www.openstreetmap.org/copyright">OpenStreetMap</a>',maxZoom:19
}).addTo(map);

const icon = L.divIcon({
    className:'',
    html:`<div style="width:38px;height:38px;border-radius:50% 50% 50% 0;background:linear-gradient(135deg,#DA001B,#ff4d63);transform:rotate(-45deg);display:flex;align-items:center;justify-content:center;box-shadow:0 3px 10px rgba(218,0,27,0.4);border:2px solid white;"><i class="las la-building" style="color:white;font-size:18px;transform:rotate(45deg);"></i></div>`,
    iconSize:[38,38],iconAnchor:[19,38],popupAnchor:[0,-42]
});

casernes.forEach(c => {
    L.marker([c.lat, c.lng], {icon}).addTo(map).bindPopup(`
        <div style="min-width:210px;">
            <h3 style="margin:0 0 6px;font-size:14px;font-weight:700;"><i class="las la-building" style="color:#DA001B;"></i> ${c.nom}</h3>
            <p style="margin:3px 0;font-size:12px;color:#555;"><i class="las la-map-pin" style="color:#DA001B;"></i> ${c.rue}, ${c.copos} ${c.ville}</p>
            <div style="margin-top:8px;display:flex;gap:6px;flex-wrap:wrap;">
                <span class="popup-badge popup-red"><i class="las la-users"></i> ${c.nbP} pompier(s)</span>
                <span class="popup-badge popup-blue"><i class="las la-truck"></i> ${c.nbV} véhicule(s)</span>
            </div>
            <div style="margin-top:10px;">
                <a href="${ctx}/ServletCaserne/consulter?idCaserne=${c.id}" style="font-size:12px;color:#DA001B;text-decoration:none;font-weight:600;">Voir la fiche →</a>
            </div>
        </div>`);
});
</script>
</body></html>
