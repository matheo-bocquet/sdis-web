package servlet;

import database.DaoDashboard;
import jakarta.servlet.ServletContext;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.Connection;
import java.util.Map;

public class ServletDashboard extends HttpServlet {

    Connection cnx;

    @Override
    public void init() {
        cnx = (Connection) getServletContext().getAttribute("connection");
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setAttribute("nbPompiers", DaoDashboard.compterPompiers(cnx));
        request.setAttribute("nbCasernes", DaoDashboard.compterCasernes(cnx));
        request.setAttribute("nbInterventions", DaoDashboard.compterInterventions(cnx));
        request.setAttribute("nbVehicules", DaoDashboard.compterVehicules(cnx));
        request.setAttribute("nbInterventionsMois", DaoDashboard.compterInterventionsDuMois(cnx));
        Map<String, Integer> interventionsParMois = DaoDashboard.interventionsParMois(cnx);
        request.setAttribute("interventionsParMois", interventionsParMois);
        getServletContext().getRequestDispatcher("/vues/dashboard.jsp").forward(request, response);
    }
}
