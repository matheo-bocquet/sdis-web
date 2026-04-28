package servlet;

import database.DaoMaintenance;
import database.DaoVehicule;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.Connection;
import java.util.ArrayList;
import model.Maintenance;
import model.Vehicule;

public class ServletMaintenance extends HttpServlet {

    Connection cnx;

    @Override
    public void init() {
        cnx = (Connection) getServletContext().getAttribute("connection");
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String[] args = request.getRequestURI().toLowerCase().split("/");
        String action = args.length > 2 ? args[2] : "lister";

        if ("ajouter".equals(action)) {
            request.setAttribute("lesVehicules", DaoVehicule.getLesVehicules(cnx));
            getServletContext().getRequestDispatcher("/vues/logistique/ajouterMaintenance.jsp").forward(request, response);
        } else if ("supprimer".equals(action)) {
            DaoMaintenance.supprimerMaintenance(cnx, Integer.parseInt(request.getParameter("id")));
            response.sendRedirect(request.getContextPath() + "/ServletMaintenance/lister?success=deleted");
        } else if ("modifier".equals(action)) {
            int id = Integer.parseInt(request.getParameter("id"));
            Maintenance m = DaoMaintenance.getMaintenanceById(cnx, id);
            request.setAttribute("laMaintenance", m);
            request.setAttribute("lesVehicules", DaoVehicule.getLesVehicules(cnx));
            getServletContext().getRequestDispatcher("/vues/logistique/modifierMaintenance.jsp").forward(request, response);
        } else {
            ArrayList<Maintenance> list = DaoMaintenance.getLesMaintenances(cnx);
            request.setAttribute("lesMaintenances", list);
            getServletContext().getRequestDispatcher("/vues/logistique/listerMaintenances.jsp").forward(request, response);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String idMaintenanceParam = request.getParameter("idMaintenance");
        if (idMaintenanceParam != null && !idMaintenanceParam.isEmpty()) {
            DaoMaintenance.modifierMaintenance(cnx, Integer.parseInt(idMaintenanceParam),
                Integer.parseInt(request.getParameter("vehicule_id")),
                request.getParameter("date_maintenance"),
                request.getParameter("type_maintenance"),
                request.getParameter("description"),
                request.getParameter("kilometrage"),
                request.getParameter("cout"),
                request.getParameter("garage"),
                request.getParameter("prochain_entretien"));
            response.sendRedirect(request.getContextPath() + "/ServletMaintenance/lister?success=updated");
            return;
        }
        DaoMaintenance.ajouterMaintenance(cnx,
            Integer.parseInt(request.getParameter("vehicule_id")),
            request.getParameter("date_maintenance"),
            request.getParameter("type_maintenance"),
            request.getParameter("description"),
            request.getParameter("kilometrage"),
            request.getParameter("cout"),
            request.getParameter("garage"),
            request.getParameter("prochain_entretien"));
        response.sendRedirect(request.getContextPath() + "/ServletMaintenance/lister?success=added");
    }
}
