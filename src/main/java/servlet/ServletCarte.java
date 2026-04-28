package servlet;

import database.DaoCaserne;
import jakarta.servlet.ServletContext;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.BufferedReader;
import java.io.IOException;
import java.io.InputStreamReader;
import java.net.HttpURLConnection;
import java.net.URL;
import java.net.URLEncoder;
import java.sql.Connection;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Map;
import model.Caserne;

public class ServletCarte extends HttpServlet {

    Connection cnx;
    private static Map<Integer, double[]> coordsCache = null;

    @Override
    public void init() {
        cnx = (Connection) getServletContext().getAttribute("connection");
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        ArrayList<Caserne> lesCasernes = DaoCaserne.getLesCasernes(cnx);
        for (Caserne c : lesCasernes) {
            c.setLesPompiers(DaoCaserne.getPompiersByCaserneId(cnx, c.getId()));
            c.setLesVehicules(DaoCaserne.getVehiculeByCaserneId(cnx, c.getId()));
        }
        if (coordsCache == null) {
            coordsCache = geocodeAll(lesCasernes);
        }
        request.setAttribute("lesCasernes", lesCasernes);
        request.setAttribute("coords", coordsCache);
        getServletContext().getRequestDispatcher("/vues/carte.jsp").forward(request, response);
    }

    private Map<Integer, double[]> geocodeAll(ArrayList<Caserne> casernes) {
        Map<Integer, double[]> coords = new HashMap<>();
        for (Caserne c : casernes) {
            try {
                // Geocode by city + postal code (more reliable than fictional street addresses)
                String query = c.getVille() + ", " + c.getCopos() + ", Calvados, France";
                String urlStr = "https://nominatim.openstreetmap.org/search?format=json&q="
                        + URLEncoder.encode(query, "UTF-8") + "&limit=1&countrycodes=fr";
                URL url = new URL(urlStr);
                HttpURLConnection con = (HttpURLConnection) url.openConnection();
                con.setRequestProperty("User-Agent", "SDIS-Calvados-WebApp/1.0 (educational-project)");
                con.setConnectTimeout(5000);
                con.setReadTimeout(5000);
                StringBuilder sb = new StringBuilder();
                try (BufferedReader br = new BufferedReader(new InputStreamReader(con.getInputStream()))) {
                    String line;
                    while ((line = br.readLine()) != null) sb.append(line);
                }
                con.disconnect();
                String json = sb.toString();
                if (json.length() > 10 && json.startsWith("[{")) {
                    int latStart = json.indexOf("\"lat\":\"") + 7;
                    int latEnd   = json.indexOf('"', latStart);
                    int lonStart = json.indexOf("\"lon\":\"") + 7;
                    int lonEnd   = json.indexOf('"', lonStart);
                    double lat = Double.parseDouble(json.substring(latStart, latEnd));
                    double lon = Double.parseDouble(json.substring(lonStart, lonEnd));
                    coords.put(c.getId(), new double[]{lat, lon});
                    System.out.println("Geocoded " + c.getVille() + " -> " + lat + ", " + lon);
                }
                Thread.sleep(1200); // Nominatim: max 1 req/sec
            } catch (Exception e) {
                System.err.println("Geocoding failed for " + c.getVille() + ": " + e.getMessage());
            }
            // Fallback if not geocoded
            if (!coords.containsKey(c.getId())) {
                coords.put(c.getId(), new double[]{49.18 + coords.size() * 0.04, -0.36 + coords.size() * 0.08});
            }
        }
        return coords;
    }
}
